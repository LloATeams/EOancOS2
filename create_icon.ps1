Add-Type -AssemblyName System.Drawing

$size = 256
$bitmap = New-Object System.Drawing.Bitmap $size, $size
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)

# 填充渐变背景
$brush1 = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    (New-Object System.Drawing.Point 0, 0),
    (New-Object System.Drawing.Point $size, $size),
    [System.Drawing.Color]::FromArgb(102, 126, 234),
    [System.Drawing.Color]::FromArgb(118, 75, 162)
)
$graphics.FillRectangle($brush1, 0, 0, $size, $size)

# 绘制字母 E
$font = New-Object System.Drawing.Font("Arial", 140, [System.Drawing.FontStyle]::Bold)
$brush2 = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$sf = New-Object System.Drawing.StringFormat
$sf.Alignment = [System.Drawing.StringAlignment]::Center
$sf.LineAlignment = [System.Drawing.StringAlignment]::Center
$rect = New-Object System.Drawing.RectangleF 0, 0, $size, $size
$graphics.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAlias
$graphics.DrawString("E", $font, $brush2, $rect, $sf)

$graphics.Dispose()
$brush1.Dispose()
$brush2.Dispose()

# 保存为PNG
$pngPath = "c:\Users\Administrator\CodeBuddy\20260425183330\pc\icon.png"
$bitmap.Save($pngPath, [System.Drawing.Imaging.ImageFormat]::Png)

# 创建ICO文件
$ms = New-Object System.IO.MemoryStream
$bitmap.Save($ms, [System.Drawing.Imaging.ImageFormat]::Png)
$bytes = $ms.ToArray()
$ms.Dispose()

# ICO header
$icoPath = "c:\Users\Administrator\CodeBuddy\20260425183330\pc\icon.ico"
$fs = [System.IO.File]::Create($icoPath)
$writer = New-Object System.IO.BinaryWriter $fs

# ICO header: reserved, type (1=ICO), count
$writer.Write([Int16]0)
$writer.Write([Int16]1)
$writer.Write([Int16]1)

# Image entry: width, height, colors, reserved, planes, bpp, size, offset
$writer.Write([Byte]0)  # 0 = 256
$writer.Write([Byte]0)
$writer.Write([Byte]0)
$writer.Write([Byte]0)
$writer.Write([Int16]1)  # planes
$writer.Write([Int16]32) # bpp
$writer.Write([Int32]$bytes.Length)
$writer.Write([Int32]22) # offset to data

# PNG data
$writer.Write($bytes)

$writer.Close()
$fs.Close()
$bitmap.Dispose()

Write-Host "Icon created at $icoPath"
