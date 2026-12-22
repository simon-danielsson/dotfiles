-- Loop through all selected tracks
local num_selected_tracks = reaper.CountSelectedTracks(0)

for i = 0, num_selected_tracks - 1 do
    -- Get the selected track
    local track = reaper.GetSelectedTrack(0, i)
    if track then
        -- Get the first item on the track
        local item = reaper.GetTrackMediaItem(track, 0)
        if item then
            -- Get the take from the item
            local take = reaper.GetActiveTake(item)
            if take and not reaper.TakeIsMIDI(take) then
                -- Get the source media
                local source = reaper.GetMediaItemTake_Source(take)
                if source then
                    -- Get the source's file name
                    local source_path = reaper.GetMediaSourceFileName(source, "")
                    -- Extract just the file name (not the full path)
                    local file_name = source_path:match("^.+/(.+)$") or source_path:match("^.+\\(.+)$") or source_path
                    -- Set the track name
                    reaper.GetSetMediaTrackInfo_String(track, "P_NAME", file_name, true)
                end
            end
        end
    end
end

