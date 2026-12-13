module = "ecnuthesis"

sourcefiledir = "source"
sourcefiles = {"*.dtx", "*.ins"}
installfiles = {"*.cls", "*.sty", "*.def"}

typesetfiles = {"ecnuthesis.dtx"}
typesetexe = "xelatex"
typesetsuppfiles = {"ecnudoc.cls"}

unpackfiles = {"ecnuthesis.ins"}
unpackexe = "xetex"

checksuppfiles = {"vi/ecnu-vi-*.pdf"}

checkengines = {"xetex"}
stdengine = "xetex"
checkopts = "-interaction=batchmode"

tagfiles = {"*.dtx", "*.ins", "README.md", "testfiles/*.lvt"}

function update_tag(file, content, tagname, tagdate)
  if not tagname then
    print("Error: missing version number, usage: l3build tag X.Y[.Z]")
    os.exit(1)
  end
  local version = tagname:gsub("^v", "")
  local year = tagdate:sub(1, 4)
  -- Update copyright year
  content = content:gsub(
    "(Copyright %(C%) 2021%-%-)%d%d%d%d",
    "%1" .. year
  )
  -- Update \GetIdInfo
  if file:match("%.dtx$") then
    content = content:gsub(
      "(\\GetIdInfo %$Id: [%w%-]+%.dtx )%S+ %d%d%d%d%-%d%d%-%d%d",
      "%1" .. version .. " " .. tagdate
    )
  end
  -- Update documentation date
  if file == "ecnuthesis.dtx" then
    content = content:gsub(
      "\\date{v[^}]+\\quad%(%d%d%d%d%-%d%d%-%d%d%)}",
      "\\date{v" .. version .. "\\quad(" .. tagdate .. ")}"
    )
  end
  return content
end