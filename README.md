# PowerShell User Management — Windows Server & Active Directory

PowerShell scripts by Faith Mbuya for IT Support tasks: creating users, checking system health, and managing Active Directory.

## Files
- **create-users.ps1** — Creates multiple users in Active Directory from a CSV file
- **system-check.ps1** — Checks disk, CPU, memory, updates, services, and uptime
- **new-users.csv** — Sample CSV file with new user details

### 1. create-users.ps1
- Imports users from CSV
- Checks if user already exists (avoids duplicates)
- Creates user in Active Directory with department, secure password
- Forces user to change password on first login
- Logs success for each user

### 2. system-check.ps1
- Checks disk space
- Checks CPU and memory
- Shows last 5 Windows updates
- Checks important services (Print Spooler, Windows Update, Defender, DHCP, DNS)
- Shows computer uptime

## How to Run
1. Open PowerShell as Administrator
2. Go to folder:
 cd Desktop\powershell-user-management
3. Allow scripts (one time only):
   Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
4. Run:
   .\create-users.ps1
   .\system-check.ps1

## What I Learned
- How to automate user creation instead of creating users one by one
- How to use Active Directory with PowerShell
- How to check system health quickly for support tickets
- How to document fixes to prevent repeat tickets

## Author
Faith Mbuya — Computer Science Professional
LinkedIn: linkedin.com/in/faith-mbuya | GitHub: github.com/mbuyafaith
   
