@echo off
chcp 65001
cls
echo ================================================
echo    狐狸魔界 - 一键安装 ^& 部署
echo ================================================
echo.

set "NODE_DIR=C:\nodejs\node-v20.18.3-win-x64"
set "PATH=%NODE_DIR%;%PATH%"

echo [1/5] 检查 Node.js...
"%NODE_DIR%\node.exe" --version
if errorlevel 1 (
    echo Node.js 未找到，请确认 C:\nodejs\node-v20.18.3-win-x64\node.exe 存在
    pause
    exit /b 1
)
echo Node.js 正常
echo.

echo [2/5] 安装依赖（约 1 分钟）...
cd /d "C:\Users\13441\WorkBuddy\20260429195019\hulimoujie"
call "%NODE_DIR%\npm.cmd" install
if errorlevel 1 (
    echo npm install 失败
    pause
    exit /b 1
)
echo 依赖安装完成
echo.

echo [3/5] 配置 Git 并推送到 GitHub...
cd /d "C:\Users\13441\WorkBuddy\20260429195019\hulimoujie"

git --version >nul 2>&1
if errorlevel 1 (
    echo Git 未安装或未在 PATH 中
    echo 请手动执行以下命令：
    echo   cd C:\Users\13441\WorkBuddy\20260429195019\hulimoujie
    echo   git init
    echo   git add .
    echo   git commit -m "feat: 初始化狐狸魔界"
    echo   git branch -M main
    echo   git remote add origin https://github.com/Tamamonomael/hulimoujie.git
    echo   git push -u origin main
    pause
    exit /b 1
)

git init
git add .
git commit -m "feat: 初始化狐狸魔界知识库"
git branch -M main
git remote remove origin 2>nul
git remote add origin https://github.com/Tamamonomael/hulimoujie.git
git push -u origin main
if errorlevel 1 (
    echo.
    echo 推送失败，可能原因：
    echo   1. GitHub 上还没创建 hulimoujie 仓库
    echo   2. 需要登录 GitHub（浏览器会弹窗）
    echo.
    echo 依赖已安装好，你可以稍后在 GitHub 创建仓库后再推送
    pause
    exit /b 1
)

echo.
echo ================================================
echo 全部完成！
echo.
echo 请继续以下步骤：
echo   1. 打开 https://github.com/Tamamonomael/hulimoujie/settings/pages
echo   2. Source 选择 GitHub Actions
echo   3. 保存后等待 1~2 分钟
echo   4. 访问：https://tamamonomael.github.io/hulimoujie/
echo ================================================
pause
