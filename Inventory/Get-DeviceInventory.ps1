# Get device information

$ComputerSys = Get-CimInstance -ClassName Win32_ComputerSystem
$OperatingSys = Get-CimInstance -ClassName Win32_OperatingSystem
$Bios = Get-CimInstance -ClassName Win32_BIOS

# Computer information

$ComputerName = $ComputerSys.Name
$Manufacturer = $ComputerSys.Manufacturer
$Model = $ComputerSys.Model
$RAM = [math]::Round($ComputerSys.TotalPhysicalMemory / 1GB, 2)
$LogicalProcessors = $ComputerSys.NumberOfLogicalProcessors

# Operating system information

$OS = $OperatingSys.Caption
$OSVersion = $OperatingSys.Version
$BuildNumber = $OperatingSys.BuildNumber
$Architecture = $OperatingSys.OSArchitecture
$LastBoot = $OperatingSys.LastBootUpTime

# BIOS information

$SerialNumber = $Bios.SerialNumber
$BiosVersion = $Bios.SMBIOSBIOSVersion
$BiosManufacturer = $Bios.Manufacturer

# Display device inventory

Write-Output "========== DEVICE INVENTORY =========="
Write-Output "Computer Name: $ComputerName"
Write-Output "Manufacturer: $Manufacturer"
Write-Output "Model: $Model"
Write-Output "RAM: $RAM GB"
Write-Output "Logical Processors: $LogicalProcessors"

Write-Output "========== OPERATING SYSTEM =========="
Write-Output "Operating System: $OS"
Write-Output "OS Version: $OSVersion"
Write-Output "Build Number: $BuildNumber"
Write-Output "Architecture: $Architecture"
Write-Output "Last Boot: $LastBoot"

Write-Output "========== BIOS INFORMATION =========="
Write-Output "Serial Number: $SerialNumber"
Write-Output "BIOS Version: $BiosVersion"
Write-Output "BIOS Manufacturer: $BiosManufacturer"