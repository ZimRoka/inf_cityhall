Config = {}
Config.Debug = false
Config.AdminAce = 'inf.cityhall.admin' -- add_ace group.admin inf.cityhall.admin allow
-- Move any interaction point using vec4(x, y, z, heading).
-- inf_cityhall replaces qbx_cityhall; no matching original location is needed.
-- Original Qbox checks its OWN City Hall location when issuing documents.
Config.CityHall = { coords = vec4(-545.1512, -203.9147, 38.2151, 215.6856), radius = 2.5, pedModel = "s_m_m_highsec_01", blip = true }
Config.DrivingSchool = { coords = vec4(240.3, -1379.89, 33.74, 180.0), radius = 2.5, pedModel = "s_m_m_autoshop_01", blip = true }
Config.VehicleSpawn = vec4(249.1, -1375.1, 33.0, 90.0)
Config.VehicleReturn = vec4(249.1, -1375.1, 33.0, 90.0)
Config.Jobs = { -- Allowed civilian jobs
    { key = 'trucker', label = 'Trucker' }, { key = 'taxi', label = 'Taxi Driver' },
    { key = 'tow', label = 'Tow Truck' }, { key = 'garbage', label = 'Sanitation' },
    { key = 'bus', label = 'Bus Driver' }, { key = 'reporter', label = 'Reporter' }
}
-- Default routes and written/practical speed profiles. Admin tablet overrides are stored in MySQL.
-- Checkpoint road type defaults to city; the admin editor can set each section.
-- Motorcycle and commercial licenses are stored independently by inf_cityhall.
Config.Classes = {
    car = { label = 'Standard Driver', model = 'blista', qboxKey = 'driver', speed = { residential=25, city=35, highway=65 },
        route = { vec4(250.0,-1360.0,33.0,0.0), vec4(280.0,-1310.0,30.0,0.0), vec4(320.0,-1250.0,29.0,0.0) } },
    motorcycle = { label = 'Motorcycle', model = 'bati', speed = { residential=25, city=35, highway=65 },
        route = { vec4(250.0,-1360.0,33.0,0.0), vec4(280.0,-1310.0,30.0,0.0), vec4(320.0,-1250.0,29.0,0.0) } },
    commercial = { label = 'Commercial Driver', model = 'mule', speed = { residential=20, city=30, highway=55 },
        route = { vec4(250.0,-1360.0,33.0,0.0), vec4(280.0,-1310.0,30.0,0.0), vec4(320.0,-1250.0,29.0,0.0) } }
}
Config.WrittenQuestions = 5
Config.PassingAnswers = 4
Config.BAC = { standard = '0.08%', commercial = '0.04%' }
Config.Driving = { checkpointRadius = 9.0, maxPenalties = 3, collisionPenalty = true, speedingGraceMph = 5, speedCheckSeconds = 4, penaltyCooldownSeconds = 8 }
Config.DocumentCosts = { id = 50, car = 100, motorcycle = 150, commercial = 350 }
Config.DocumentItems = { id = "id_card", car = "driver_license" } -- Extra class cards optional; status is stored in database
