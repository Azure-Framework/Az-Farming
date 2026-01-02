Config = Config or {}

Config.FrameworkResource = Config.FrameworkResource or 'Az-Framework'
Config.DebugJobChecks = Config.DebugJobChecks ~= false
Config.JobName = 'farmer'

-- Job Center DB mapping (used for /quitjob if no framework setter is available)
Config.DB = Config.DB or {
  table            = 'user_characters',
  identifierColumn = 'charid',
  jobColumn        = 'active_department'
}
Config.UseAzFrameworkCharacter = (Config.UseAzFrameworkCharacter ~= false)

-- Uses Az-Framework export you provided:
-- exports['Az-Framework']:getPlayerJob(source)
Config.GetPlayerJob = Config.GetPlayerJob or function(source)
    local ok, job = pcall(function()
        return exports[Config.FrameworkResource]:getPlayerJob(source)
    end)
    if ok then
        if type(job) == 'table' then
            job = job.name or job.job or job.label or job.id
        end
        if job ~= nil then
            local s = tostring(job):gsub("^%s+",""):gsub("%s+$","")
            if s ~= "" then return string.lower(s) end
        end
    end
    return 'civ'
end

Config.InteractKey = Config.InteractKey or 38 -- E
Config.ActionKey   = Config.ActionKey or 47 -- G



Config.HarvestCooldownMs = 1600
Config.HarvestTimeMs = 2200
Config.Fields = {
  vector3(2442.8, 4994.2, 46.8),
  vector3(2449.9, 4987.6, 46.6),
  vector3(2456.6, 4979.3, 46.6),
}
Config.SellPoint = vector3(2567.4, 4680.2, 34.1)

Config.Produce = {
  { id="grapes", label="Grapes", min=1, max=3, sellMin=22, sellMax=38 },
  { id="corn",   label="Corn",   min=1, max=2, sellMin=30, sellMax=55 },
  { id="apples", label="Apples", min=1, max=2, sellMin=28, sellMax=52 },
}
