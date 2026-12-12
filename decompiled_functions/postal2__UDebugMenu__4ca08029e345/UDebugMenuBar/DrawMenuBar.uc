Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugMenuBar.DrawMenuBar'
function DrawMenuBar()
{
	local @NULL C;

	super.DrawMenuBar(C);
	C.Font = Root.Fonts[0];
	C.SetDrawColor(0, 0, 0);
	VersionText = __NFUN_168__("[Debug Menu] Version ", GetLevel().EngineVersion);
	TextSize(C, VersionText, W, H);
	ClipText(C, __NFUN_175__(__NFUN_175__(WinWidth, W), float(20)), 3.0000000, VersionText);
	return;
}
