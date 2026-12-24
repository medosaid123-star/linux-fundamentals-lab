## Navigation
```bash
pwd         # Display the current directory
cd /        # Navigate to the root directory
ls          # List files and directories
ls -lah     # List all files with details and readable sizes
```

## Directory Management
```bash
mkdir lab         # Create a directory
rmdir empty_dir   # Remove an empty directory
rm -r lab         # Remove a directory and its contents
```

## File Management
```bash
cat file.txt         # Display file contents
nano file.txt        # Create or edit a text file
mv old.txt new.txt   # Rename or move a file
rm file.txt          # Remove a file
```

## Disk Information
```bash
df -h    # Display disk space usage
```
## Copying and Creating Files
```bash
touch notes.txt            # Create an empty file
cp notes.txt backup.txt    # Copy a file
cp -r lab lab_backup       # Copy a directory and its contents
```

## File Information and Viewing
```bash
file notes.txt    # Identify the file type
stat notes.txt    # Show size, permissions and timestamps
less notes.txt    # View a file page by page (q to quit)
```

## Searching and Structure
```bash
find . -name "*.txt"    # Find .txt files under the current directory
tree                    # Show directories as a tree
```

## Storage and Mounts
```bash
du -sh lab    # Show the total size of a directory
lsblk         # List disks and partitions
findmnt       # Show mounted file systems
```