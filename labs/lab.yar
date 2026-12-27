// Author: Dena Abu Laila - github.com/denaabulaila
rule Lab_Sample_Gate
{
    meta:
        author      = "student"
        description = "Training sample from the book"
    strings:
        $url = "/gate.php" ascii
        $run = "CurrentVersion\\Run" ascii
        $cmd = "cmd.exe /c" ascii
    condition:
        uint16(0) == 0x5A4D and filesize < 1MB and 2 of them
}
