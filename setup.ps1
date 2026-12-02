$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
flutter create --platforms=android --org com.mindarena --project-name quiz --no-pub .
if ($LASTEXITCODE -ne 0) { throw 'Flutter create failed' }
# Flutter create may generate a default test that references its sample app.
Remove-Item test/widget_test.dart -ErrorAction SilentlyContinue
$manifest='android/app/src/main/AndroidManifest.xml'
$s=Get-Content $manifest -Raw
$s=$s.Replace('android:label="quiz"','android:label="MindArena"')
$s=$s.Replace('<application','<uses-permission android:name="android.permission.INTERNET"/><uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/><application')
$s=$s.Replace('</application>','<meta-data android:name="com.google.android.gms.ads.APPLICATION_ID" android:value="ca-app-pub-4854217634143573~2808484287"/></application>')
Set-Content $manifest $s
flutter pub get
flutter analyze
