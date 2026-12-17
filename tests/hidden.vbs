Set s = CreateObject("WScript.Shell")
s.Run "powershell -NoProfile -ExecutionPolicy Bypass -File """ & WScript.Arguments(0) & """", 0, True
