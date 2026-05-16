@echo off
chcp 65001 >nul
echo.
echo ========================================
echo  자격증 추천 서버 시작
echo ========================================
echo.

REM Maven 경로 설정 (사용자 디렉터리에 설치된 경우)
if exist "C:\Users\green\maven\apache-maven-3.9.6\bin\mvn.cmd" (
  set "PATH=C:\Users\green\maven\apache-maven-3.9.6\bin;%PATH%"
)

REM Maven 설치 확인
where mvn >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
  echo [오류] Maven이 없습니다. C:\Users\green\maven\apache-maven-3.9.6\ 경로를 확인하세요.
  pause
  exit /b 1
)

echo 서버 시작 중... 잠시 기다려 주세요
echo 시작 후 브라우저에서 http://localhost:8080 접속
echo.
mvn spring-boot:run "-Dspring-boot.run.jvmArguments=-Dfile.encoding=UTF-8"
