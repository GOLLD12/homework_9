#!/bin/bash
# homework_9: разрешение конфликта удаления и изменения
# В REPO_URL ниже подставьте адрес своего репозитория БЕЗ угловых скобок.

mkdir homework_9 && cd homework_9
git init -b main

# --- Шаги 2-3: исходные файлы и первый коммит ---
cat > announcement.txt <<'EOF'
Консультация: понедельник, 18:00

Формат: онлайн
EOF
cat > README.md <<'EOF'
Учебный проект: расписание консультаций
EOF
git add announcement.txt README.md
git commit -m "initial: add consultation schedule"

# --- Шаг 4: ветка с обновлением ---
git switch -c feature/update-schedule
cat > announcement.txt <<'EOF'
Консультация: среда, 19:00

Тема: Ветки и конфликты Git
Формат: онлайн
EOF
git add announcement.txt
git commit -m "feat: update consultation schedule"

# --- Шаг 5: удаление файла в main ---
git switch main
git rm announcement.txt
cat > README.md <<'EOF'
Актуальное расписание консультаций хранится в schedule.md
EOF
git add README.md
git commit -m "chore: remove old schedule file"

# --- Шаг 6: слияние и конфликт ---
git merge feature/update-schedule
# ЗДЕСЬ СДЕЛАТЬ СКРИНШОТ №1: git status (виден deleted by us)
git status

# --- Шаг 7: разрешение конфликта ---
cat > schedule.md <<'EOF'
Консультация: среда, 19:00

Тема: Ветки и конфликты Git
Формат: онлайн
EOF

# --- Шаг 8: завершение слияния ---
git add schedule.md
git rm announcement.txt
git diff --name-only --diff-filter=U   # вывод должен быть пустым
git commit -m "merge: preserve updated schedule in new file"

# --- Шаг 9: GitHub и финальные скриншоты ---
REPO_URL="https://github.com/ВАШ_ЛОГИН/homework_9.git"
git remote add origin "$REPO_URL"
git push -u origin main
git push -u origin feature/update-schedule

# СКРИНШОТ №2: история с ветками и merge
git log --all --oneline --graph --decorate
# СКРИНШОТ №3: чистое рабочее дерево
git status
