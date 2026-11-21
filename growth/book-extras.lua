-- Boxes appended to the end of every HTML page of the book, before the "Use this book
-- with your AI assistant" box of growth/ai-box.lua (see
-- research-methods-mcp/docs/BOOK-EXPERIMENTS.md):
--
--   - "Related in other books" (growth experiment E9): the chapters listed in
--     growth/related-books.lua, at most three links each, plain URLs (no UTM tags).
--   - "Cite this section" (growth experiment E7): APA and BibTeX for the book, with the
--     chapter title and URL. Every page except the references page; the home page cites
--     the book itself.
--
-- Written into the static HTML at render time, so readers without JavaScript and
-- crawlers see it. PDF and EPUB are untouched. Styles live in growth/book-extras.css.
-- Listed before growth/ai-box.lua in _quarto.yml, so the order at the end of a page is:
-- chapter text, references, these boxes, the AI assistant box.

-- Citation of the book, from sources.yml in research-methods-mcp (key
-- Nguyen2026Advanced): publisher Zenodo, concept DOI (always resolves to the newest
-- version). The APA book title is in sentence case, as the server's `cite` tool gives it.
local SITE_URL = "https://advanced-data-analysis.netlify.app/"
local BOOK_TITLE = "Advanced Data Analysis"
local BOOK_TITLE_APA = "Advanced data analysis"
local AUTHOR_APA = "Nguyen, M."
local AUTHOR_BIB = "Nguyen, Mike"
local YEAR = "2026"
local PUBLISHER = "Zenodo"
local DOI = "10.5281/zenodo.20764814"
local DOI_URL = "https://doi.org/" .. DOI
local BIB_KEY = "Nguyen2026Advanced"
local REFERENCES_PAGE = "127-references.qmd"

local function html_escape(s)
  return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"))
end

local function bib_escape(s)
  return (s:gsub("([&%%#_])", "\\%1"))
end

local function link(url)
  return '<a href="' .. url .. '">' .. url .. "</a>"
end

-- Path of the page relative to the project, with forward slashes, e.g. "005-spline.qmd".
local function page_path()
  local input = (quarto.doc.input_file or ""):gsub("\\", "/")
  local root = ((quarto.project and quarto.project.directory) or ""):gsub("\\", "/")
  if root ~= "" and input:sub(1, #root):lower() == root:lower() then
    input = input:sub(#root + 2)
  end
  return input
end

-- The page's own URL, as in its <link rel="canonical"> (home page: the site root).
local function page_url(path)
  if path == "index.qmd" then
    return SITE_URL
  end
  return SITE_URL .. path:gsub("%.qmd$", ".html")
end

-- Chapter title without its number: Quarto books may wrap it in a .chapter-title span.
local function chapter_title(doc)
  local title = doc.meta.title
  if title == nil then
    return nil
  end
  local found = nil
  pandoc.walk_inline(pandoc.Span(title), {
    Span = function(s)
      if found == nil and s.classes:includes("chapter-title") then
        found = pandoc.utils.stringify(s)
      end
    end,
  })
  return found or pandoc.utils.stringify(title)
end

local function cite_box(path, title)
  local url = page_url(path)
  local apa, bib
  if path == "index.qmd" then
    apa = AUTHOR_APA .. " (" .. YEAR .. "). <em>" .. BOOK_TITLE_APA .. "</em>. "
      .. PUBLISHER .. ". " .. link(DOI_URL)
    bib = table.concat({
      "@book{" .. BIB_KEY .. ",",
      "  author    = {" .. AUTHOR_BIB .. "},",
      "  title     = {" .. BOOK_TITLE .. "},",
      "  year      = {" .. YEAR .. "},",
      "  publisher = {" .. PUBLISHER .. "},",
      "  doi       = {" .. DOI .. "},",
      "  url       = {" .. url .. "}",
      "}",
    }, "\n")
  else
    local stem = path:match("([^/]+)%.qmd$") or path
    local key = BIB_KEY .. "-" .. (stem:match("^([%w]+)%-") or stem)
    apa = AUTHOR_APA .. " (" .. YEAR .. "). " .. html_escape(title) .. ". In <em>"
      .. BOOK_TITLE_APA .. "</em>. " .. PUBLISHER .. ". " .. link(DOI_URL) .. ". " .. link(url)
    bib = table.concat({
      "@inbook{" .. key .. ",",
      "  author    = {" .. AUTHOR_BIB .. "},",
      "  title     = {" .. BOOK_TITLE .. "},",
      "  chapter   = {" .. bib_escape(title) .. "},",
      "  year      = {" .. YEAR .. "},",
      "  publisher = {" .. PUBLISHER .. "},",
      "  doi       = {" .. DOI .. "},",
      "  url       = {" .. url .. "}",
      "}",
    }, "\n")
  end
  return table.concat({
    '<div class="ada-extras-box ada-cite-box" role="note" aria-label="Cite this section">',
    '<p class="ada-extras-title">Cite this section</p>',
    '<p class="ada-cite-apa">' .. apa .. '</p>',
    '<details><summary>BibTeX</summary>',
    '<pre class="ada-cite-bibtex">' .. html_escape(bib) .. '</pre>',
    '<button type="button" class="ada-cite-copy" aria-label="Copy the BibTeX entry">Copy</button>',
    '</details>',
    '<script>document.currentScript.parentNode.querySelector(".ada-cite-copy").addEventListener("click",function(e){',
    'var b=e.currentTarget,p=b.parentNode.querySelector("pre");if(!navigator.clipboard||!p)return;',
    'navigator.clipboard.writeText(p.textContent).then(function(){',
    'b.textContent="Copied";setTimeout(function(){b.textContent="Copy"},1500)})});</script>',
    '</div>',
  }, "\n")
end

local RELATED = dofile(pandoc.path.join({
  pandoc.path.directory(PANDOC_SCRIPT_FILE), "related-books.lua",
}))

local function related_box(path)
  local links = RELATED[path]
  if links == nil or #links == 0 then
    return nil
  end
  local items = {}
  for i = 1, math.min(#links, 3) do
    local l = links[i]
    table.insert(items, '<li><a href="' .. html_escape(l.url) .. '">' .. html_escape(l.title)
      .. '</a> <span class="ada-related-book">(' .. html_escape(l.book) .. ')</span></li>')
  end
  return table.concat({
    '<div class="ada-extras-box ada-related-box" role="note" aria-label="Related in other books">',
    '<p class="ada-extras-title">Related in other books</p>',
    '<ul>' .. table.concat(items) .. '</ul>',
    '</div>',
  }, "\n")
end

-- citeproc appends a chapter's reference list after the last block unless the page
-- already holds a #refs div; give it one first, so the boxes come after the references
-- (growth/ai-box.lua then finds it and adds no second one).
local function has_refs(blocks)
  local found = false
  pandoc.walk_block(pandoc.Div(blocks), {
    Div = function(d) if d.identifier == "refs" then found = true end end,
  })
  return found
end

function Pandoc(doc)
  if not quarto.doc.is_format("html") then return nil end
  local path = page_path()
  local parts = {}
  local related = related_box(path)
  if related then
    table.insert(parts, related)
  end
  if path ~= REFERENCES_PAGE then
    table.insert(parts, cite_box(path, chapter_title(doc) or BOOK_TITLE))
  end
  if #parts == 0 then return nil end
  if not has_refs(doc.blocks) then
    doc.blocks:insert(pandoc.Div({}, pandoc.Attr("refs")))
  end
  doc.blocks:insert(pandoc.RawBlock("html", table.concat(parts, "\n")))
  return doc
end
