Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMapListCW.Created'
function Created()
{
	local int Index;

	super(UWindowWindow).Created();
	ButtonAreaHeight = __NFUN_174__(ButtonHeight, __NFUN_171__(ButtonBorderH, float(2)));
	ButtonDistFromFrameBottom = __NFUN_174__(ButtonHeight, __NFUN_172__(__NFUN_175__(ButtonAreaHeight, ButtonHeight), float(2)));
	MapListBox = ShellMapListBox(CreateWindow(Class'Shell.ShellMapListBox', 0.0000000, 0.0000000, WinWidth, __NFUN_175__(WinHeight, ButtonAreaHeight), self));
	LoadMapList();
	CloseButton = UWindowSmallCloseButton(CreateWindow(Class'UWindow.UWindowSmallCloseButton', 0.0000000, 0.0000000, ButtonWidth, ButtonHeight));
	CloseButton.WinHeight = ButtonHeight;
	CloseButton.WinLeft = __NFUN_175__(WinWidth, __NFUN_174__(ButtonWidth, ButtonBorderW));
	CloseButton.WinTop = __NFUN_175__(WinHeight, ButtonDistFromFrameBottom);
	LoadButton = ShellMapListLoadButton(CreateWindow(Class'Shell.ShellMapListLoadButton', 0.0000000, 0.0000000, ButtonWidth, ButtonHeight));
	LoadButton.WinHeight = ButtonHeight;
	LoadButton.WinLeft = __NFUN_175__(WinWidth, __NFUN_171__(__NFUN_174__(ButtonWidth, ButtonBorderW), float(2)));
	LoadButton.WinTop = __NFUN_175__(WinHeight, ButtonDistFromFrameBottom);
	return;
}
