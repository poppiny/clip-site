# 1024x1024 のアプリアイコンPNGを生成 (System.Drawing使用、追加インストール不要)
Add-Type -AssemblyName System.Drawing

$size = 1024
$bmp = New-Object System.Drawing.Bitmap($size, $size)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAlias

# 背景: ダークネイビー
$g.Clear([System.Drawing.Color]::FromArgb(255, 18, 18, 34))

# アクセント: 再生ボタン風の三角形 (マゼンタ)
$tri = [System.Drawing.Drawing2D.GraphicsPath]::new()
$tri.AddPolygon(@(
    [System.Drawing.Point]::new(360, 260),
    [System.Drawing.Point]::new(760, 460),
    [System.Drawing.Point]::new(360, 660)
))
$magenta = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 254, 44, 85))
$g.FillPath($magenta, $tri)

# シアンの残像 (TikTok風の色ずれ)
$tri2 = [System.Drawing.Drawing2D.GraphicsPath]::new()
$tri2.AddPolygon(@(
    [System.Drawing.Point]::new(330, 240),
    [System.Drawing.Point]::new(730, 440),
    [System.Drawing.Point]::new(330, 640)
))
$cyan = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(140, 37, 244, 238))
$g.FillPath($cyan, $tri2)
$g.FillPath($magenta, $tri)  # 前面をマゼンタで再描画

# テキスト "clip"
$font = New-Object System.Drawing.Font("Segoe UI", 180, [System.Drawing.FontStyle]::Bold)
$white = [System.Drawing.Brushes]::White
$fmt = New-Object System.Drawing.StringFormat
$fmt.Alignment = [System.Drawing.StringAlignment]::Center
$rect = [System.Drawing.RectangleF]::new(0, 660, $size, 300)
$g.DrawString("clip", $font, $white, $rect, $fmt)

$out = Join-Path $PSScriptRoot "app_icon.png"
$bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $bmp.Dispose()
Write-Host "saved: $out"
