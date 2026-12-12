Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMapListCW.Resized'
function Resized()
{
	MapListBox.WinWidth = WinWidth;
	MapListBox.WinHeight = __NFUN_175__(WinHeight, ButtonAreaHeight);
	MapListBox.VertSB.WinLeft = __NFUN_175__(MapListBox.WinWidth, MapListBox.VertSB.WinWidth);
	MapListBox.VertSB.WinHeight = MapListBox.WinHeight;
	CloseButton.WinLeft = __NFUN_175__(WinWidth, __NFUN_174__(ButtonWidth, ButtonBorderW));
	CloseButton.WinTop = __NFUN_175__(WinHeight, ButtonDistFromFrameBottom);
	LoadButton.WinLeft = __NFUN_175__(WinWidth, __NFUN_171__(__NFUN_174__(ButtonWidth, ButtonBorderW), float(2)));
	LoadButton.WinTop = __NFUN_175__(WinHeight, ButtonDistFromFrameBottom);
	return;
}
