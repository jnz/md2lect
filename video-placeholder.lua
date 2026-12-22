-- Beamer/LaTeX: <video>-Bloecke aus den Markdown-Folien werden im PDF durch
-- ein Standbild ersetzt: Zu img/name.mp4 wird img/name.png verwendet, falls
-- vorhanden, sonst der Platzhalter img/novideo.png mit Dateiname. In HTML
-- bleibt das Video unveraendert.
-- Ausnahme: Das Deko-Video der Titelfolie (moorevoronoi) entfaellt im PDF.

local function tex_escape(s)
  return (s:gsub('([_#%%&%$%^{}~\\])', function(c)
    if c == '\\' then return '\\textbackslash{}' end
    if c == '~' then return '\\textasciitilde{}' end
    if c == '^' then return '\\textasciicircum{}' end
    return '\\' .. c
  end))
end

local function exists(path)
  local f = io.open(path, 'rb')
  if f then f:close() return true end
  return false
end

local function placeholder(src)
  local still = src and src:gsub('%.%w+$', '.png')
  if still and exists(still) then
    return pandoc.RawBlock('latex',
      '\\begin{figure}\n\\centering\n' ..
      '\\includegraphics[width=0.85\\textwidth,height=0.62\\textheight,keepaspectratio]{' .. still .. '}\n' ..
      '\\caption*{Standbild, Animation in der Vorlesung}\n' ..
      '\\end{figure}')
  end
  local name = src and src:match('([^/]+)$') or 'video'
  return pandoc.RawBlock('latex',
    '\\begin{figure}\n\\centering\n' ..
    '\\includegraphics[width=0.25\\textwidth]{img/novideo.png}\n' ..
    '\\caption*{Video im PDF nicht enthalten: \\texttt{' .. tex_escape(name) .. '}}\n' ..
    '\\end{figure}')
end

-- pandoc zerlegt <video>...</video> in mehrere RawBlocks (<video>, <source>,
-- </video>); sie werden hier zusammengefasst.
function Blocks(blocks)
  if not (FORMAT:match('latex') or FORMAT:match('beamer')) then return nil end
  local out, i, n = pandoc.List(), 1, #blocks
  while i <= n do
    local b = blocks[i]
    if b.t == 'RawBlock' and b.format == 'html' and b.text:match('^%s*<video') then
      local text, j = b.text, i
      while not text:match('</video>') and j < n do
        j = j + 1
        local nb = blocks[j]
        if nb.t == 'RawBlock' and nb.format == 'html' then
          text = text .. '\n' .. nb.text
        else
          j = j - 1
          break
        end
      end
      local src = text:match('<source[^>]-src="([^"]+)"')
      if not (src and src:match('moorevoronoi')) then
        out:insert(placeholder(src))
      end
      i = j + 1
    else
      out:insert(b)
      i = i + 1
    end
  end
  return out
end
