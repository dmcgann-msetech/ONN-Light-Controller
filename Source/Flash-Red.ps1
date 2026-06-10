function Send-OnnFrame {
    param([byte[]]$Frame)

    $ports = [System.IO.Ports.SerialPort]::GetPortNames()
    if (-not $ports -or $ports.Count -eq 0) {
        Write-Host "No COM ports detected. Skipping (no ONN light connected)."
        return
    }

    foreach ($port in $ports) {
        $sp = $null
        try {
            $sp = [System.IO.Ports.SerialPort]::new($port,9600,'None',8,'One')
            $sp.Open()
            $sp.Write($Frame, 0, $Frame.Length)
        }
        catch {
        }
        finally {
            if ($sp -and $sp.IsOpen) { $sp.Close() }
        }
    }
}

[byte[]]$frame = 0xFF,0x04,0x01,0x02,0xAA   # FLASH RED
Send-OnnFrame -Frame $frame
