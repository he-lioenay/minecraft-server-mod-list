@echo off
setlocal enabledelayedexpansion

:: Trabajar siempre en la carpeta donde esta guardado este .bat
cd /d "%~dp0"

:: Comprobaciones previas
where packwiz >nul 2>&1
if errorlevel 1 (
    echo [ERROR] No se encuentra packwiz en el PATH ni en esta carpeta.
    pause
    exit /b 1
)

if not exist "pack.toml" (
    echo [ERROR] No se encuentra pack.toml en esta carpeta.
    echo Guarda este .bat dentro de la carpeta de tu modpack e intentalo de nuevo.
    pause
    exit /b 1
)

set "FAILED="

echo ==========================================
echo  Instalando mods desde Modrinth...
echo ==========================================

:: --- MAPAS, TELETRANSPORTE Y EXPLORACION ---
call :add_mr xaeros-minimap
call :add_mr xaeros-world-map
call :add_mr waystones
call :add_mr biomes-o-plenty
call :add_mr when-dungeons-arise
call :add_mr moogs-voyager-structures
call :add_mr towns-and-towers
call :add_mr yungs-better-strongholds

:: --- ANIMALES Y COCINA/MUEBLES ---
call :add_mr alexs-mobs-continued
call :add_mr critters-and-companions
call :add_mr farmers-delight
call :add_mr slice-and-dice
call :add_mr create-central-kitchen
call :add_mr paladins-furniture

:: --- TECNOLOGIA, ENERGIA Y COMBATE ---
call :add_mr energized-power
call :add_mr create
call :add_mr createaddition
call :add_mr timeless-and-classics-zero

:: --- UTILIDAD, ALMACENAMIENTO Y MOVIMIENTO ---
call :add_mr jei
call :add_mr jade
call :add_mr gravestone-mod
call :add_mr toms-storage
call :add_mr travelersbackpack
call :add_mr carry-on
call :add_mr trashslot
call :add_mr elevatormod
call :add_mr do-a-barrel-roll
call :add_mr pw_splinecart
call :add_mr enchantment-descriptions
call :add_mr continuity-neoforged

:: --- RENDIMIENTO Y OPTIMIZACION ---
call :add_mr clumps
call :add_mr ferrite-core
call :add_mr modernfix
call :add_mr sodium
call :add_mr distanthorizons
call :add_mr lithium
call :add_mr immediatelyfast
call :add_mr entityculling
call :add_mr skinrestorer
call :add_mr iris
call :add_mr colorwheel

echo.
echo ==========================================
echo  Instalando mods desde CurseForge...
echo ==========================================
call :add_cf the-twilight-forest
call :add_cf inventory-sorter

echo.
echo ==========================================
echo  Regenerando indice (packwiz refresh)...
echo ==========================================
packwiz refresh

echo.
if defined FAILED (
    echo [AVISO] Algunos mods dieron error:%FAILED%
) else (
    echo [OK] Todos los mods se procesaron sin errores.
)

pause
exit /b 0

:add_mr
echo.
echo [Modrinth] %~1
packwiz -y mr add "%~1"
if errorlevel 1 set "FAILED=!FAILED! mr:%~1"
exit /b 0

:add_cf
echo.
echo [CurseForge] %~1
packwiz -y cf add "%~1"
if errorlevel 1 set "FAILED=!FAILED! cf:%~1"
exit /b 0