@echo off

:: ---------------------------------------------------------------------------
:: In case if you have your game files modified for your preferences and etc.
:: This .cmd just appends required lines into required files.
:: ---------------------------------------------------------------------------

(
    echo.
    echo include DUKEDC.CON
) >> GAME.CON

(
    echo.
    echo.
    echo #DukeDC	"DUKE IT OUT IN D.C."
    echo.
    echo #DCL1	"HELL TO THE CHIEF"
    echo #DCL2	"MEMORIAL SERVICE"
    echo #DCL3	"NUKED FILES"
    echo #DCL4	"SMITHSONIAN TERROR"
    echo #DCL5	"CAPITOL PUNISHMENT"
    echo #DCL6	"METRO MAYHEM"
    echo #DCL7	"BROWN WATER"
    echo #DCL8	"DREAD OCTOBER"
    echo #DCL9	"NUKE PROOF"
    echo #DCL10	"TOP SECRET"
) >> locale\english\strings.txt