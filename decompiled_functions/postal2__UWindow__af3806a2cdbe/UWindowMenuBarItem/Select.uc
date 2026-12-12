Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMenuBarItem.Select'
function Select()
{
	Owner.LookAndFeel.PlayMenuSound(Owner, 0);
	Menu.ShowWindow();
	Menu.WinLeft = __NFUN_174__(ItemLeft, Owner.WinLeft);
	Menu.WinTop = 14.0000000;
	Menu.WinWidth = 100.0000000;
	Menu.WinHeight = 100.0000000;
	return;
}
