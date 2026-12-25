# Text Processing & Regular Expressions

## Lab Setup
```bash
mkdir -p ~/text_processing_lab && cd ~/text_processing_lab
cat > auth.log << 'EOF'
Accepted password for admin from 192.168.1.10
Failed password for root from 192.168.1.20
Failed password for admin from 192.168.1.30
Accepted password for user from 192.168.1.40
Failed password for test from 192.168.1.20
EOF
cat auth.log
```

## grep
```bash
grep "Failed" auth.log       # search for a word
grep -i "failed" auth.log    # ignore case
grep -n "Failed" auth.log    # line numbers
grep -c "Failed" auth.log    # count matching lines
grep -v "Failed" auth.log    # non-matching lines
```

## Regular Expressions
```bash
grep "^Failed" auth.log             # start of line
grep "20$" auth.log                 # end of line
grep "r..t" auth.log                # any character
grep "Fail*" auth.log               # zero or more "l"
grep "192\.168" auth.log            # literal dot
grep "[0-9]" auth.log               # digits
grep "[A-Z]" auth.log               # uppercase
grep "[a-z]" auth.log               # lowercase
grep -E "Failed|Accepted" auth.log  # OR
grep -oE "[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+" auth.log   # extract IPs
```

## sed
```bash
sed 's/Failed/Blocked/' auth.log     # first match per line
sed 's/Failed/Blocked/g' auth.log    # all matches
sed '/Failed/d' auth.log             # hide matching lines
sed -n '2p' auth.log                 # line 2
sed -n '1,3p' auth.log               # lines 1 to 3
sed -n '/^Accepted/p' auth.log       # lines matching a regex
```

## Word Count
```bash
wc auth.log       # lines, words, bytes
wc -l auth.log    # lines
wc -w auth.log    # words
```

## Pipes
```bash
cat auth.log | wc -l
grep "Failed" auth.log | wc -l
```

## Redirection
```bash
grep "Failed" auth.log > failed.log       # overwrite
grep "Accepted" auth.log >> results.log   # append
ls /nonexistent 2> errors.log             # errors only
```

## Practical Log Analysis
```bash
grep "Failed" auth.log | grep -oE "[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+" | sort | uniq -c
```