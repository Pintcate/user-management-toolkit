# User Management Toolkit

## Project Overview

The User Management Toolkit is a Bash-based Linux system administration tool designed to automate common user management operations.

It provides administrators with an interactive menu for managing Linux user accounts while enforcing administrative privileges and basic security checks.

## Features

- Create Linux user accounts.
- Delete Linux user accounts.
- Reset user passwords.
- List system user accounts.
- Identify accounts with no login records or old login records.
- Record administrative activities in a log file.
- Validate usernames and reject invalid input.
- Require root privileges.
- Protect the root account from deletion.
- Request confirmation before deleting accounts.

## Technologies Used

- Linux Ubuntu
- Bash scripting
- `useradd`
- `userdel`
- `passwd`
- `awk`
- `grep`
- `lastlog2`
- `/etc/passwd`
- `sudo`

## Project Structure

```text
user-management-toolkit/
├── usermar.sh
├── README.md
└── logs/
    └── usermgr.log
```

## Installation

Clone the repository:
  
```bash
git clone https://github.com/Pintcate/user-management-toolkit.git
```

Enter the project directory:

```bash
cd User-Management-Toolkit
```

Make the script executable:

```bash
chmod +x usermar.sh
```

## Usage

Run the toolkit:

```bash
sudo bash ./usermar.sh
```

The interactive menu provides six options:

1. Create User
2. Delete User
3. Reset User Password
4. List Users
5. List Inactive Users
6. Exit

## Logging

Administrative activities are recorded in:

```text
logs/usermgr.log
```

View recent activity:

```bash
tail -n 20 logs/usermgr.log
```

## Security Features

- Requires root privileges for administrative operations.
- Prevents deletion of the root account.
- Validates usernames before processing.
- Requests confirmation before account deletion.
- Does not store plaintext passwords in the activity log.

## Testing

The toolkit should be tested for:

- Successful user creation.
- Duplicate username detection.
- Empty and invalid username rejection.
- Successful password reset.
- Successful user deletion.
- Root account deletion protection.
- Invalid menu selection.
- Activity logging.
- Root privilege enforcement.

## Learning Outcomes

This project demonstrates practical knowledge of:

- Bash scripting and automation.
- Linux user administration.
- Linux file permissions.
- Input validation.
- Error handling.
- Administrative logging.
- Basic Linux security practices.

## Author

Linux System Administration and DevOps Portfolio Project.
