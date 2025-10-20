@echo off
REM === Настройка и инициализация ===
mkdir my-project
cd my-project

git init -b develop

REM Настройки имени и почты (поменяй при необходимости)
git config user.name "my name"
git config user.email "my@email.com"
git config branch.main.mergeoptions "--no-ff"
git config branch.develop.mergeoptions "--no-ff"

REM === Задание 2: README.md и CHANGELOG.md ===
echo # My Project > README.md
echo. >> README.md
echo Краткое описание назначения кода. >> README.md
echo. >> README.md
echo Настройка разработки: использовать git, ветки и коммиты. >> README.md
echo. >> README.md
echo Дополнительный руководящий документ. >> README.md

echo. > CHANGELOG.md

git add README.md CHANGELOG.md
git commit -m "chore: initial commit

созданы README.md и CHANGELOG.md, подготовка проекта"

REM === Задание 3: .gitignore ===
git checkout -b feature/gitignore
mkdir logs
mkdir build
echo logs/ > .gitignore
echo build/ >> .gitignore
git add .gitignore
git commit -m "feat: add .gitignore

добавлены каталоги logs и build в список игнорируемых файлов"
git checkout develop
git merge feature/gitignore

REM === Задание 4: index.html и style.css ===
git checkout -b feature/styles
echo ^<html^>^<head^>^<link rel='stylesheet' href='assets/css/style.css'^>^</head^>^<body^>Hello^</body^>^</html^> > index.html
mkdir assets
mkdir assets\css
echo :root {>> assets\css\style.css
echo.    box-sizing: border-box;>> assets\css\style.css
echo.    font-size: 16px;>> assets\css\style.css
echo }>> assets\css\style.css
echo * {>> assets\css\style.css
echo.    padding: 0;>> assets\css\style.css
echo.    margin: 0;>> assets\css\style.css
echo.    box-sizing: inherit;>> assets\css\style.css
echo }>> assets\css\style.css
git add index.html assets\css\style.css
git commit -m "feat: add index.html and style.css

создана базовая html-разметка и стили, подключен css"
git checkout develop
git merge feature/styles
git tag -a v1.0 -m "релиз версии 1.0: базовая структура html и css"

REM === Задание 5: main.js ===
git checkout -b feature/js
mkdir assets\js
echo alert('Привет, пользователь!'); > assets\js\main.js
echo ^<script src='assets/js/main.js'^>^</script^> >> index.html
git add index.html assets\js\main.js
git commit -m "feat: add main.js

подключен js-скрипт для приветствия пользователя"
git checkout develop
git merge feature/js

REM === Задание 6: подключение шрифта ===
git checkout -b feature/font
echo ^<link href='https://fonts.googleapis.com/css2?family=Sixtyfour+Convergence&display=swap' rel='stylesheet'^> >> index.html
git add index.html
git commit -m "feat: add font Sixtyfour Convergence

подключен внешний шрифт из Google Fonts"
git checkout develop
git merge feature/font

REM === Задание 7: шапка сайта ===
git checkout -b feature/header
echo ^<header^>Моя шапка сайта^</header^> >> index.html
echo header {background: lightblue; padding: 10px;} >> assets\css\style.css
git add index.html assets\css\style.css
git commit -m "feat: add site header

добавлена разметка шапки сайта и базовое оформление"
git checkout develop
git merge feature/header

REM === Задание 8: основная часть ===
git checkout -b feature/main
echo ^<main^>Основной контент сайта^</main^> >> index.html
echo main {padding: 20px;} >> assets\css\style.css
git add index.html assets\css\style.css
git commit -m "feat: add main section

добавлена основная часть сайта и базовое оформление"
git checkout develop
git merge feature/main

REM === Задание 9: футер ===
git checkout -b feature/footer
echo ^<footer^>Подвал сайта^</footer^> >> index.html
echo footer {background: gray; color: white; padding: 10px;} >> assets\css\style.css
git add index.html assets\css\style.css
git commit -m "feat: add site footer

добавлен футер и оформление стилей"
git checkout develop
git merge feature/footer
git tag -a v2.0 -m "релиз версии 2.0: добавлен js, шапка, основная часть и футер"
