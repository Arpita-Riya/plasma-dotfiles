-- Dolphin-style details: size + modified date on the right
function Linemode:size_and_mtime()
	local time = math.floor(self._file.cha.mtime or 0)
	local mtime = time == 0 and "" or os.date("%d %b %Y %H:%M", time)
	local size = self._file:size()
	return string.format("%s  %s", size and ya.readable_size(size) or "-", mtime)
end
