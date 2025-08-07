# PowerShell Script Collection for System Administration

This collection of PowerShell scripts is designed to automate various system administration tasks. Each script is documented with its purpose, functionality, and usage instructions.

## Scripts

### 1. setcomputername.ps1
- **Purpose:** Renames the computer to a specified name.
- **Parameters:** `$NewComputerName` - The desired name for the computer.
- **Usage Instructions:** Modify the value of `$NewComputerName` with the desired name and run the script with administrative privileges.

### 2. joindomain.ps1
- **Purpose:** Joins the computer to a specified domain using provided credentials.
- **Parameters:** `$DomainName`, `$DomainUser`, `$Password`.
- **Usage Instructions:** Modify the values of `$DomainName`, `$DomainUser`, and `$Password` with the appropriate domain credentials and run the script with administrative privileges.

### 3. Sset-timezone.ps1
- **Purpose:** Sets the computer's time zone to a specified value.
- **Parameters:** `$TimeZone` - The desired time zone.
- **Usage Instructions:** Modify the value of `$TimeZone` with the desired time zone and run the script.

### 4. Coset-regionalsettings.ps1
- **Purpose:** Configures the computer's regional settings.
- **Parameters:** `"en-NZ"` - The desired regional settings (e.g., New Zealand English).
- **Usage Instructions:** Run the script to apply the regional settings.

### 5. install-windowsupdates.ps1
- **Purpose:** Installs all available Windows updates.
- **Parameters:** None.
- **Usage Instructions:** Run the script to install updates and reboot the computer if necessary.

### 6. set-networkconfig.ps1
- **Purpose:** Configures the IP address, subnet mask, and default gateway on a specified network adapter.
- **Parameters:** `$IPAddress`, `$SubnetMask`, `$DefaultGateway`, `$InterfaceAlias`.
- **Usage Instructions:** Modify the values of the network settings and run the script with administrative privileges.

### 7. set-dnsconfig.ps1
- **Purpose:** Configures the DNS server addresses on a specified network adapter.
- **Parameters:** `$DNS1`, `$DNS2`, `$InterfaceAlias`.
- **Usage Instructions:** Modify the values of the DNS server addresses and run the script.

## Reflection
These scripts enhance systems administration capabilities by automating repetitive tasks, reducing errors, and ensuring consistency across systems. They improve efficiency and allow administrators to focus on more complex tasks. Potential improvements include adding more robust error handling and implementing logging to track script execution.