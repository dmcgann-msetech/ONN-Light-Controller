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
            # ignore failures on non-ONN ports
        }
        finally {
            if ($sp -and $sp.IsOpen) { $sp.Close() }
        }
    }
}

[byte[]]$frame = 0xFF,0x01,0x01,0x01,0xAA   # OFF
Send-OnnFrame -Frame $frame
