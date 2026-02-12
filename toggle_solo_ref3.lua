local info = debug.getinfo(1, "S")
local script_path = info.source:match("@(.+)[/\\]")

package.path = script_path ..
    "/reaper_objects_wrappers/?.lua;"  ..
    "/reaper_objects_wrappers/track_utils/?.lua;" ..
    "/reaper_objects_wrappers/env_utils/?.lua;" ..
    package.path

local Track = require("track")

local REF_TRACK_NAME = "Cut3"


local function begin_edit()
  reaper.Undo_BeginBlock()
  reaper.PreventUIRefresh(1)
end

local function end_edit(desc)
  reaper.PreventUIRefresh(-1)
  reaper.Undo_EndBlock(desc, -1)
  reaper.TrackList_AdjustWindows(true)
  reaper.UpdateArrange()
end

begin_edit()

local track = Track.new(0, REF_TRACK_NAME)
if track == nil then 
    reaper.ShowMessageBox("Ref Track not found", "Error", 0)
else
    Track.toggle_solo(track)
end

end_edit("Toggle reference 3")
