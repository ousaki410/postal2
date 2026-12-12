Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuImage.ResolutionChanged'
function ResolutionChanged()
{
	local float W;

	super(UWindowWindow).ResolutionChanged(W, H);
	WinLeft = 0.0000000;
	WinTop = 0.0000000;
	WinWidth = W;
	WinHeight = H;
	MenuWidth = WinWidth;
	MenuHeight = WinHeight;
	ImageArea.WinLeft = 0.0000000;
	ImageArea.WinTop = 0.0000000;
	ImageArea.WinWidth = W;
	ImageArea.WinHeight = H;
	SetButtonLocations(W, H);
	return;
}
