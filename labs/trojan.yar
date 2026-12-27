// Author: Dena Abu Laila - github.com/denaabulaila
rule Lab_Trojan_Demo
{
    strings:
        $mark = "LAB-TROJAN-DEMO" ascii
        $drop = "demo_marker.txt" ascii
    condition:
        all of them
}
