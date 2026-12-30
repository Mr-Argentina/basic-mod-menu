-- Basic Mod Menu for BB+ ModLoader

local isMenuOpen = false
local infiniteStamina = false
local freezeBaldi = false
local playerSpeed = 16.0
local noClip = false

function onInit()
    bbp.log("Basic Mod Menu initialized!")

    -- Floating button to toggle the menu
    ui.addFloatingButton("MOD MENU", function()
        isMenuOpen = not isMenuOpen
        ui.setWindowVisible("basic_menu_win", isMenuOpen)
    end)

    -- Main Mod Menu window
    ui.createWindow("basic_menu_win", "Basic Mod Menu v1.0", false)

    -- Toggles
    ui.addToggle("basic_menu_win", "Infinite Stamina", false, function(state)
        infiniteStamina = state
    end)

    ui.addToggle("basic_menu_win", "Freeze Baldi", false, function(state)
        freezeBaldi = state
    end)

    ui.addToggle("basic_menu_win", "NoClip (Walk Through Walls)", false, function(state)
        noClip = state
        bbp.setPlayerNoClip(noClip)
    end)

    -- Sliders
    ui.addSlider("basic_menu_win", "Walk Speed", 10.0, 60.0, 16.0, function(val)
        playerSpeed = val
    end)

    -- Action buttons
    ui.addButton("basic_menu_win", "Give Random Item", function()
        bbp.giveRandomItem()
        bbp.log("Gave random item to player.")
    end)

    ui.addButton("basic_menu_win", "Reset Defaults", function()
        infiniteStamina = false
        freezeBaldi = false
        noClip = false
        playerSpeed = 16.0
        bbp.setPlayerNoClip(false)
        bbp.setPlayerWalkSpeed(16.0)
        bbp.log("Settings reset to default.")
    end)
end

function onLevelStart()
    if noClip then
        bbp.setPlayerNoClip(true)
    end
end

function onUpdate()
    if infiniteStamina then
        bbp.setPlayerStamina(100.0)
    end

    if freezeBaldi then
        bbp.setBaldiSpeed(0.0)
    end

    bbp.setPlayerWalkSpeed(playerSpeed)
end
