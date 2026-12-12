Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.Menu_DrawMenuBar'
function Menu_DrawMenuBar()
{
	local @NULL W;

	W.DrawClippedTexture(C, 0.0000000, 0.0000000, Texture'P2LookAndFeel.b_BarL');
	W.DrawStretchedTexture(C, 16.0000000, 0.0000000, __NFUN_175__(W.WinWidth, float(32)), 16.0000000, Texture'P2LookAndFeel.b_BarTile');
	W.DrawClippedTexture(C, __NFUN_175__(W.WinWidth, float(16)), 0.0000000, Texture'P2LookAndFeel.b_BarWin');
	return;
}
