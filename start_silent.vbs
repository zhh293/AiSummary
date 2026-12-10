' Fusheng Journal - silent launcher (no console window)
Option Explicit
Dim fso, shell, root, pythonw, pythonCheck, cmd
Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")
root = fso.GetParentFolderName(WScript.ScriptFullName)
shell.CurrentDirectory = root
shell.Environment("PROCESS")("PYTHONIOENCODING") = "utf-8"

pythonw = "pythonw"
pythonCheck = "python"
If fso.FileExists(root & "\.venv\Scripts\pythonw.exe") Then
  pythonw = """" & root & "\.venv\Scripts\pythonw.exe"""
  pythonCheck = """" & root & "\.venv\Scripts\python.exe"""
End If

If shell.Run("cmd /c " & pythonCheck & " -c ""import sys""", 0, True) <> 0 Then
  MsgBox "Python not found." & vbCrLf & vbCrLf & _
         "Install Python 3.10+ from https://www.python.org/downloads/", vbExclamation, "Fusheng Journal"
  WScript.Quit 1
End If

If shell.Run("cmd /c " & pythonCheck & " -c ""import winsdk.windows.media.control""", 0, True) <> 0 Then
  MsgBox "Missing required dependency: winsdk." & vbCrLf & vbCrLf & _
         "Run start.bat once to install it automatically, or run:" & vbCrLf & _
         "python -m pip install -r requirements.txt", vbExclamation, "Fusheng Journal"
  WScript.Quit 1
End If

cmd = pythonw & " -m auto_journal run --no-browser"
shell.Run cmd, 0, False
