Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.GetResolution'
function GetResolution()
{
	local @NULL ReturnValue;

	// End:0x67
	if(__NFUN_122__("", ConsoleCommand("GetCurrentRes")))
	{
		IsFullScreen = bool(ConsoleCommand("get ini:Engine.Engine.ViewportManager StartupFullscreen"));		
	}
	else
	{
		IsFullScreen = bool(ConsoleCommand("GetFullScreen"));
	}
	// End:0x12D
	if(IsFullScreen)
	{
		Res.X = float(ConsoleCommand("get ini:Engine.Engine.ViewportManager FullscreenViewportX"));
		Res.Y = float(ConsoleCommand("get ini:Engine.Engine.ViewportManager FullscreenViewportY"));		
	}
	else
	{
		Res.X = float(ConsoleCommand("get ini:Engine.Engine.ViewportManager WindowedViewportX"));
		Res.Y = float(ConsoleCommand("get ini:Engine.Engine.ViewportManager WindowedViewportY"));
	}
	return Res;
	return;
}
