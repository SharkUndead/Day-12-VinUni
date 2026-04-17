# 1. Đăng nhập để lấy Token (JWT)
Write-Host "Đang đăng nhập giả làm 'student'..." -ForegroundColor Cyan

$loginBody = @{
    username = "student"
    password = "demo123"
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri "http://localhost:8002/auth/token" -Method Post -Body $loginBody -ContentType "application/json"
$token = $response.access_token

Write-Host "Lấy Token thành công! Bắt đầu tấn công Spam..." -ForegroundColor Green

# 2. Tấn công spam 15 câu hỏi liên tiếp
for ($i=1; $i -le 15; $i++) {
    Write-Host "Gửi request $i..."
    
    $askBody = @{
        question = "spam $i"
    } | ConvertTo-Json
    
    try {
        $askResponse = Invoke-RestMethod -Uri "http://localhost:8002/ask" -Method Post -Headers @{ Authorization = "Bearer $token" } -Body $askBody -ContentType "application/json"
        
        # Nếu thành công
        $outStr = $askResponse | ConvertTo-Json -Compress
        Write-Host "Thành công: $outStr"
    }
    catch {
        # Nếu bị chặn (Lỗi HTTP 429 hoặc 402)
        Write-Host "BỊ CHẶN: $($_.Exception.Message)" -ForegroundColor Red
        
        if ($_.ErrorDetails -and $_.ErrorDetails.Message) {
            Write-Host "Lý do: $($_.ErrorDetails.Message)" -ForegroundColor Red
        }
    }
    Write-Host "-------------------------------------"
}
