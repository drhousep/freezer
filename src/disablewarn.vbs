If WScript.Arguments.Named.Exists("elevated") = False Then
  CreateObject("Shell.Application").ShellExecute "wscript.exe", """" & WScript.ScriptFullName & """ /elevated", "", "runas", 1
  WScript.Quit
End If

teto

Sub teto
	dim s, m, mt, br
	Set s = WScript.CreateObject("WScript.Shell")
	br = vbCrLf
	mt = "What do you want to do with Freezer's warning?" & br & br & "1 - Enable warning" & br & "2 - Disable warning" & br & "3 -Exit"
	m = InputBox(mt, "disablewarning.vbs")
	
	if m = "1" then
		s.RegWrite "HKCU\SOFTWARE\Freezer\disablewarn", "0", "REG_DWORD" 
		teto
	elseif m = "2" then
		s.RegWrite "HKCU\SOFTWARE\Freezer\disablewarn", "1", "REG_DWORD" 
		teto
	elseif m = "3" or m = "" then
		WScript.Quit
	end If
End sub
