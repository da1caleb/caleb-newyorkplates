Config = {}

-- New York plate format: AAA-1234
Config.IncludeDash = true
Config.Letters = 3
Config.Numbers = 4

-- GTA plate index (0-5 depending on plate design in your vehshare.ytd)
-- Default 3 is yellow (Empire Gold)
Config.PlateIndex = 3

-- Plate text length limit in GTA (max 8)
Config.MaxLength = 8

-- Pattern to check if already NY style
Config.Pattern = '^[A-Z]{3}%-[0-9]{4}$'