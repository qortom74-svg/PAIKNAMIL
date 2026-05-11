@echo off
:: Windows 보안에서 "DsellCore.exe" 프로세스를 제외하는 배치 파일

:: 관리자 권한 확인
echo "관리자 권한을 확인하는 중..."
whoami /groups | find "S-1-5-32-544" > nul
if not %errorlevel% == 0 (
    echo "이 스크립트는 관리자로 실행되어야 합니다."
    pause
    exit /b 1
)

:: "DsellCore.exe"를 Windows 보안 예외로 추가
powershell -Command "Add-MpPreference -ExclusionProcess 'DsellCore.exe'"

:: 결과 출력
if %errorlevel% == 0 (
    echo "DsellCore.exe가 윈도우즈 보안 제외 목록에 성공적으로 추가되었습니다."
) else (
    echo "제외 목록에 DsellCore.exe를 추가하지 못했습니다."
)

pause
exit /b

