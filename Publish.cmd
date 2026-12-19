@echo off
cd /d "%~dp0"
if not exist .git (git init -b main || goto failed)
git add -- index.html opencv.js OpenCV-LICENSE.txt .vscode/tasks.json Start.cmd || goto failed
git diff --cached --quiet -- index.html opencv.js OpenCV-LICENSE.txt .vscode/tasks.json Start.cmd || git commit -m "Publish MatchCut Studio" -- index.html opencv.js OpenCV-LICENSE.txt .vscode/tasks.json Start.cmd || goto failed
git push https://github.com/cloudly28-arch/website_catch_cut.git HEAD:main || goto failed
start "" "https://github.com/cloudly28-arch/website_catch_cut/settings/pages"
exit /b 0
:failed
pause
