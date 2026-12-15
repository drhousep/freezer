do 
	teto ' Forever call teto (sub)routine. yes its named after the chimera girl.
loop

Sub teto
	dim s, m, mt, br ' declare some variables. s refers to shell, m is message/inputbox, mt is message text, and br is VbCrLf
	Set s = WScript.CreateObject("WScript.Shell") ' Declares s as Shell
	
	' More variable declaration
	br = vbCrLf
	mt = "What do you want to do with Freezer's warning?" & br & br & "1 - Enable warning" & br & "2 - Disable warning" & br & "3 - Exit"
	m = InputBox(mt, "disablewarning.vbs")
	
	' If condition. Basically does the following:
	
	' If m is equal to 1, disable the warning and call the subroutine again.
	' if m is equal to 2, enable the warning and call the subroutine again.
	' If m is equal to 3 or is blank, terminate this script.
	
	If m = "1" then
		s.RegWrite "HKCU\SOFTWARE\Freezer\disablewarn", "0", "REG_DWORD" 
	elseif m = "2" then
		s.RegWrite "HKCU\SOFTWARE\Freezer\disablewarn", "1", "REG_DWORD" 
	elseif m = "3" or m = "" then
		WScript.Quit
	end If
End sub
