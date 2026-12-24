# Linux Users, Groups & Permissions

## User Management
```bash
whoami                               # show current username
id                                   # show user and group IDs
who                                  # show logged-in users
sudo useradd -m labuser              # create a user
sudo passwd labuser                  # set the user's password
sudo usermod -s /bin/bash labuser    # change the user's shell
```

## Group Management
```bash
sudo groupadd labgroup               # create a group
sudo usermod -aG labgroup labuser    # add the user to the group
groups                               # show your groups
groups labuser                       # show a user's groups
```

## File Permissions
```bash
ls -l                      # show permissions and ownership
chmod 755 script.sh        # owner: rwx, group/others: r-x
chmod 644 notes.txt        # owner: rw, group/others: r
chmod 700 private.txt      # owner only: rwx
chmod u+x script.sh        # add execute for owner
chmod g-w notes.txt        # remove write from group
chmod o+r notes.txt        # add read for others
sudo chown labuser notes.txt             # change owner
sudo chown labuser:labgroup notes.txt    # change owner and group
sudo chgrp labgroup notes.txt            # change group
```

## Security Files
```bash
cat /etc/passwd         # user account information
sudo less /etc/shadow   # password hashes (press q to quit)
cat /etc/group          # group information
sudo visudo             # safely edit sudo rules
```

## Cleanup
```bash
sudo userdel -r labuser               # delete user and home directory
sudo groupmod -n newgroup labgroup    # rename group
sudo groupdel newgroup                # delete group
```
## Important Files and Directories
- `/etc/passwd` : user account information
- `/etc/group` : group information
- `/etc/shadow` : password hashes
- `/home/username` : user's home directory
- `/etc/skel` : default files copied to new home directories
- `/etc/login.defs` : default account settings
- `/etc/sudoers` : sudo rules (edit with `visudo`)

## More User Commands
```bash
sudo useradd -m -s /bin/bash -G sudo labuser   # create a user with sudo access
sudo usermod -d /home/newdir -m labuser        # move home directory
sudo usermod -l newname labuser                # rename user
sudo usermod -g labgroup labuser               # change primary group
sudo passwd -l labuser                         # lock password
sudo passwd -u labuser                         # unlock password
```

## More Group Commands
```bash
sudo groupadd -g 1500 devgroup        # create group with a specific GID
sudo groupmod -g 1600 devgroup        # change GID
sudo gpasswd devgroup                 # set group password
sudo gpasswd -d labuser devgroup      # remove user from group
getent group                          # list all groups
newgrp devgroup                       # switch current group
```