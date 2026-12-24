# Bash & Shell Scripting

## Shell & Bash
```bash
echo $SHELL          # your default shell
cat /etc/shells      # available shells
bash --version       # Bash version
```

## Variables
```bash
name="Medo"          # shell variable (no spaces around =)
echo "$name"
export LAB="linux"   # environment variable
printenv             # list environment variables
echo "$PATH"
export PATH="$PATH:$HOME/scripts"   # add to PATH (this session)
```

## Input & Output
```bash
read -p "Your name: " user
echo "Hello $user"
```

## Conditions
```bash
read -p "Number: " n
if [ "$n" -gt 0 ]; then
  echo "Positive"
elif [ "$n" -lt 0 ]; then
  echo "Negative"
else
  echo "Zero"
fi
```

## Loops
```bash
for i in 1 2 3; do
  echo "$i"
done

count=1
while [ "$count" -le 3 ]; do
  echo "$count"
  ((count++))
done
```

## Functions
```bash
greet() {
  echo "Hello $1"
}
greet "Medo"
```

## Script Arguments
Save as `args.sh`, then run: `bash args.sh one two`
```bash
#!/bin/bash
echo "First: $1"
echo "Second: $2"
echo "All: $@"
echo "Count: $#"
```

## Exit Status
```bash
ls /etc
echo $?     # 0 means success
ls /nothing
echo $?     # non-zero means error
```

## Practical Automation
Save as `backup.sh`, then run: `bash backup.sh notes.txt`
```bash
#!/bin/bash
if [ -f "$1" ]; then
  cp "$1" "$1.bak" && echo "Backup created"
else
  echo "File not found"
  exit 1
fi
```