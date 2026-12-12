Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.FW_SetupWindowTitle'
function FW_SetupWindowTitle()
{
	local @NULL W;

	// End:0x69
	if(__NFUN_114__(W.ParentWindow.ActiveWindow, W))
	{
		C.DrawColor = FrameActiveTitleColor;
		C.Font = W.Root.Fonts[W.1];		
	}
	else
	{
		C.DrawColor = FrameInactiveTitleColor;
		C.Font = W.Root.Fonts[W.0];
	}
	return;
}
