-- Auto Clicker Bongo Cat pour Logitech G HUB
-- Active/Désactive avec la touche F1
-- Clique gauche automatiquement

local enabled = false       -- État de l'auto click
local delay = 20            -- Vitesse en millisecondes (20 ms = ~50 CPS)

function OnEvent(event, arg)
    if (event == "PROFILE_ACTIVATED") then
        EnablePrimaryMouseButtonEvents(true)
    end

    -- Toggle ON/OFF avec F1 (G_PRESSED = touche spéciale G HUB, arg=1 = F1)
    if (event == "G_PRESSED" and arg == 1) then
        enabled = not enabled
        if enabled then
            OutputLogMessage("AutoClick ON\n")
        else
            OutputLogMessage("AutoClick OFF\n")
        end
    end

    -- Boucle de l’auto click
    while enabled do
        PressAndReleaseMouseButton(1) -- Clique gauche
        Sleep(delay)
    end
end
