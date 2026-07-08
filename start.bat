@echo off
echo Starting TuniCarbo Backend...
cd /d "%~dp0backend"
start "TuniCarbo Backend" cmd /c "node src/index.js"

echo Starting TuniCarbo Frontend...
cd /d "%~dp0tunicarbo-frontend"
start "TuniCarbo Frontend" cmd /c "npm run dev"

echo.
echo Backend: http://localhost:3000
echo Frontend: http://localhost:5173
echo.
echo Login credentials:
echo   Admin: admin / admin
echo   User:  user / user
echo.
