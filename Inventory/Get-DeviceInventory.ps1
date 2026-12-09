# Get device information

$ComputerSys = Get-CimInstance -ClassName Win32_ComputerSystem
$OperatingSys = Get-CimInstance -ClassName Win32_OperatingSystem
$Bios = Get-CimInstance -ClassName Win32_BIOS

$Inventory = [PSCustomObject]@{

    # Computer information

    ComputerName      = $ComputerSys.Name
    Manufacturer      = $ComputerSys.Manufacturer
    Model             = $ComputerSys.Model
    RAM               = [math]::Round($ComputerSys.TotalPhysicalMemory / 1GB, 2)
    LogicalProcessors = $ComputerSys.NumberOfLogicalProcessors

    # Operating system information

    OS                = $OperatingSys.Caption
    OSVersion         = $OperatingSys.Version
    BuildNumber       = $OperatingSys.BuildNumber
    Architecture      = $OperatingSys.OSArchitecture
    LastBoot          = $OperatingSys.LastBootUpTime

    # BIOS information

    SerialNumber      = $Bios.SerialNumber
    BiosVersion       = $Bios.SMBIOSBIOSVersion
    BiosManufacturer  = $Bios.Manufacturer
}

Write-Output $Inventory