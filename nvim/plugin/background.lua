-- Draw assets/background.png behind the whole editor with the kitty graphics
-- protocol, cropped (not stretched) to the terminal's shape like CSS "cover".
local ffi = require "ffi"
pcall(ffi.cdef, [[
  typedef struct { unsigned short row, col, xpixel, ypixel; } winsize;
  int ioctl(int, unsigned long, ...);
]])

local path = vim.fn.stdpath("config") .. "/assets/background.png"
local file = assert(io.open(path, "rb"))
local header = file:read(24)
file:close()

-- A PNG stores its width and height as 4-byte big-endian numbers at bytes 17 and 21.
local function u32(i)
  local a, b, c, d = header:byte(i, i + 3)
  return ((a * 256 + b) * 256 + c) * 256 + d
end
local image_w, image_h = u32(17), u32(21)

local function draw()
  local size = ffi.new "winsize"
  if ffi.C.ioctl(1, 0x40087468, size) ~= 0 or size.xpixel == 0 then return end -- macOS TIOCGWINSZ

  -- Largest centered region of the image with the screen's aspect ratio.
  local scale = math.max(size.xpixel / image_w, size.ypixel / image_h)
  local crop_w, crop_h = math.floor(size.xpixel / scale), math.floor(size.ypixel / scale)

  local place = ("a=T,t=f,f=100,i=4242,q=2,C=1,z=-1,c=%d,r=%d,x=%d,y=%d,w=%d,h=%d"):format(
    vim.o.columns, vim.o.lines,
    math.floor((image_w - crop_w) / 2), math.floor((image_h - crop_h) / 2), crop_w, crop_h
  )

  -- Save cursor, move home, place the image under the text, restore cursor.
  vim.api.nvim_ui_send("\0277\027[H\027_G" .. place .. ";" .. vim.base64.encode(path) .. "\027\\\0278")
end

-- Neovim clears and repaints the screen after a resize, which wipes the image.
-- So only mark it here, and draw once Neovim is idle again (SafeState).
local pending = false
vim.api.nvim_create_autocmd({ "UIEnter", "VimResized", "VimResume" }, {
  callback = function() pending = true end,
})
vim.api.nvim_create_autocmd("SafeState", {
  callback = function()
    if pending then
      pending = false
      draw()
    end
  end,
})
