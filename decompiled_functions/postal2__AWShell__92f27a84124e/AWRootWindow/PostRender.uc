Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:199 Names Offset:64 Exports Count:99 Exports Offset:33560 Imports Count:119 Imports Offset:32509
GUID:4394FC554D8C14F3A23AEFAD525EF44F
Generations Count:1
Performing command: 'obj decompile AWShell.AWRootWindow.PostRender'
function PostRender()
{
	local @NULL Canvas;

	LI = Root.GetLevel();
	super.PostRender(Canvas);
	// End:0x126
	if(__NFUN_281__('MenuShowing'))
	{
		// End:0x126
		if(__NFUN_114__(MyMenu.Class, MenuMainClass))
		{
			MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.0200000, Canvas.ClipX), __NFUN_171__(0.9600000, Canvas.ClipY), __NFUN_112__(__NFUN_112__(InstalledDescription, "-"), LI.EngineVersion), 0, true, 0);
			MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.9800000, Canvas.ClipX), __NFUN_171__(0.9600000, Canvas.ClipY), "Copyright 2003 RWS  All Rights Reserved", 0, true, 1);
		}
	}
	return;
}
