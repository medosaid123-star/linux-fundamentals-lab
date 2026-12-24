#!/bin/bash

# =================================
# Linux Cybersecurity Bash Lab
# =================================

# 1. Variables
name="Guest"
course="Cybersecurity"

echo "===== Bash Scripting Lab ====="
echo "Course: $course"

# 2. Environment Variable
export LAB_NAME="Linux Bash Lab"
echo "Environment: $LAB_NAME"

# 3. Script Arguments
echo "Script name: $0"
echo "Arguments count: $#"
echo "All arguments: $@"

# 4. User Input
if [ -n "$1" ]; then
    name="$1"
else
    read -rp "Enter your name: " name
fi

if [ -n "$2" ]; then
    age="$2"
else
    read -rp "Enter your age: " age
fi

# 5. Input Validation
if [[ ! "$age" =~ ^[0-9]+$ ]]; then
    echo "Error: Age must be a number."
    exit 2
fi

if [ -z "$name" ]; then
    echo "Error: Name cannot be empty."
    exit 2
fi

# 6. Function
greet() {
    echo "Welcome, $1!"
}

greet "$name"

# 7. Conditional Statements
if (( age >= 18 )); then
    echo "You are an adult."
elif (( age >= 13 )); then
    echo "You are a teenager."
else
    echo "You are a child."
fi

# 8. For Loop
echo "===== For Loop ====="

for i in {1..5}; do
    echo "Number: $i"
done

# 9. While Loop
echo "===== While Loop ====="

count=1

while (( count <= 3 )); do
    echo "Count: $count"
    ((count++))
done

# 10. Continue and Break
echo "===== Continue and Break ====="

for i in {1..5}; do
    if (( i == 2 )); then
        continue
    fi

    if (( i == 5 )); then
        break
    fi

    echo "Value: $i"
done

# 11. PATH and Command Check
echo "===== Command Check ====="

if command -v bash >/dev/null 2>&1; then
    echo "Bash is available."
else
    echo "Bash was not found."
fi

echo "Current PATH: $PATH"

# 12. Exit Status
echo "===== Exit Status ====="

if command -v bash >/dev/null 2>&1; then
    status=$?
    echo "Command status: $status"
fi

echo "===== Lab Completed ====="

exit 0