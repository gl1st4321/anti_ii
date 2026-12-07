![anti_ii — мастерская текста и интерфейсов](banner.svg)

**Тексты без канцелярита. Интерфейсы, в которых понятно, что делать.**

Личный набор gl1st4321 для Codex и Google Antigravity. Здесь собраны правила из практики, шесть навыков и два инструмента для работы с визуальными референсами.

[Правила](RULES.md) · [30 признаков из TikTok](tiktok-7714362597159488776.md) · [Исходники](upstream)

## Установка на Windows

Нужны Git и PowerShell. В папке, где будут храниться исходники, выполни:

```powershell
git clone --recurse-submodules https://github.com/gl1st4321/anti_ii.git
cd anti_ii
.\install.ps1
```

Скрипт регистрирует навыки для текущего пользователя в Codex и Antigravity, добавляет ссылку на общие правила в глобальные инструкции и сохраняет прежние настройки. Оставь клон на месте: агенты читают правила из него. После установки открой новый чат. Если уже скачал репозиторий обычным клоном, выполни `git submodule update --init --recursive`.

## Что внутри

| Инструмент | Когда пригодится |
|---|---|
| [ZeroSlop](https://github.com/manavmishra/ZeroSlop) | Проверить готовый текст на штампы и сверить факты после редактуры |
| [Human Writing](https://github.com/codemistake/human-writing) | Писать по-русски, с поправкой на жанр и адресата |
| [Humanizer](https://github.com/Winkey86/humanizer-agent-skill) | Точечно править русский или английский текст, сохраняя голос автора |
| [Taste Skill](https://github.com/Leonxlnx/taste-skill) | Выбрать композицию страницы и проверить результат в браузере |
| [UI/UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | Подобрать типографику и цвета, проверить доступность и навигацию |
| [Design Motion Principles](https://github.com/kylezantos/design-motion-principles) | Спроектировать переход или разобрать существующую анимацию |
| [Awesome Design MD](https://github.com/VoltAgent/awesome-design-md) | Посмотреть 84 разбора дизайн-систем в закреплённой версии |
| [DESIGN.md Style Extractor](https://github.com/bergside/design-md-chrome) | Извлечь стили открытой страницы в DESIGN.md или SKILL.md |

Для поиска по базе UI/UX Pro Max нужен Python 3, для скриптов Taste Skill — Node.js. Каталог референсов лежит в `upstream/awesome-design-md/design-md`. Расширение подключается отдельно через [Chrome Web Store](https://chromewebstore.google.com/detail/designmd-style-extractor/ogpdnchdjiibhobphelbbkemnnemkfma).

## Как пополнять подборку

Сохраняй ссылку на ролик или репозиторий, конкретный пример и свой вывод. В общие правила переноси то, что можно проверить на следующем тексте или экране. Например: если карточка подсвечивается при наведении, проверь, какое действие она предлагает.

Восемь исходных проектов подключены как Git submodules с фиксированными ревизиями. Авторство и условия использования смотри в каждом исходном репозитории.

