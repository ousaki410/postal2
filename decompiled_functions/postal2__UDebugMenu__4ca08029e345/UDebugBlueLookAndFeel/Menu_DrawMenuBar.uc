Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugBlueLookAndFeel.Menu_DrawMenuBar'
function Menu_DrawMenuBar()
{
	local @NULL W;

	W.DrawClippedTexture(C, 0.0000000, 0.0000000, Texture'UDebugMenu.Icons.BlueBarL');
	W.DrawStretchedTexture(C, 16.0000000, 0.0000000, __NFUN_175__(W.WinWidth, float(32)), 16.0000000, Texture'UDebugMenu.Icons.BlueBarTile');
	W.DrawClippedTexture(C, __NFUN_175__(W.WinWidth, float(16)), 0.0000000, Texture'UDebugMenu.Icons.BlueBarWin');
	return;
}
