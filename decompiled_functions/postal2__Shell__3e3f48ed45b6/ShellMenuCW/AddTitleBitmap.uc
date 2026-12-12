Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.AddTitleBitmap'
function AddTitleBitmap()
{
	local @NULL Tex;

	// End:0xFA
	if(__NFUN_119__(Tex, none))
	{
		ctl = UWindowBitmap(CreateWindow(Class'UWindow.UWindowBitmap', BorderLeft, BorderTop, __NFUN_175__(__NFUN_175__(GetMenuWidth(), BorderLeft), BorderRight), TitleHeight));
		ctl.bFit = true;
		ctl.bAlpha = true;
		ctl.t = Tex;
		ctl.R.X = 0;
		ctl.R.Y = 0;
		ctl.R.W = ctl.t.USize;
		ctl.R.H = ctl.t.VSize;
	}
	return;
}
