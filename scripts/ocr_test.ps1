Add-Type -AssemblyName System.Drawing
[Windows.Media.Ocr.OcrEngine, Windows.Foundation, ContentType = WindowsRuntime] | Out-Null
[Windows.Security.Cryptography.CryptographicBuffer, Windows.Security.Cryptography, ContentType = WindowsRuntime] | Out-Null
[Windows.Graphics.Imaging.BitmapDecoder, Windows.Graphics.Imaging, ContentType = WindowsRuntime] | Out-Null

function Run-Ocr($imagePath) {
    $file = [System.IO.File]::ReadAllBytes($imagePath)
    $ibuffer = [Windows.Security.Cryptography.CryptographicBuffer]::CreateFromByteArray($file)
    $stream = New-Object Windows.Storage.Streams.InMemoryRandomAccessStream
    $stream.WriteAsync($ibuffer).AsTask().Wait()
    $stream.Seek(0)
    
    $decoder = [Windows.Graphics.Imaging.BitmapDecoder]::CreateAsync($stream).AsTask().Result
    $bitmap = $decoder.GetSoftwareBitmapAsync().AsTask().Result
    
    $engine = [Windows.Media.Ocr.OcrEngine]::TryCreateFromUserProfileLanguages()
    if (-not $engine) {
        $engine = [Windows.Media.Ocr.OcrEngine]::TryCreateFromLanguage([Windows.Globalization.Language]::new("en-US"))
    }
    $ocrResult = $engine.RecognizeAsync($bitmap).AsTask().Result
    return $ocrResult.Text
}

foreach ($p in 2..8) {
    $img = "scratch/pb_page_$p.png"
    if (Test-Path $img) {
        Write-Host "=== OCR FOR $img ==="
        $txt = Run-Ocr (Resolve-Path $img).Path
        Write-Host $txt
    }
}
