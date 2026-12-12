Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.Menu_DrawPulldownMenuBackground'
function Menu_DrawPulldownMenuBackground()
{
	local @NULL W;

	W.DrawClippedTexture(C, 0.0000000, 0.0000000, Texture'P2LookAndFeel.b_MenuTL');
	W.DrawStretchedTexture(C, 4.0000000, 0.0000000, __NFUN_175__(W.WinWidth, float(8)), 4.0000000, Texture'P2LookAndFeel.b_MenuT');
	W.DrawClippedTexture(C, __NFUN_175__(W.WinWidth, float(4)), 0.0000000, Texture'P2LookAndFeel.b_MenuTR');
	W.DrawClippedTexture(C, 0.0000000, __NFUN_175__(W.WinHeight, float(4)), Texture'P2LookAndFeel.b_MenuBL');
	W.DrawStretchedTexture(C, 4.0000000, __NFUN_175__(W.WinHeight, float(4)), __NFUN_175__(W.WinWidth, float(8)), 4.0000000, Texture'P2LookAndFeel.b_MenuB');
	W.DrawClippedTexture(C, __NFUN_175__(W.WinWidth, float(4)), __NFUN_175__(W.WinHeight, float(4)), Texture'P2LookAndFeel.b_MenuBR');
	W.DrawStretchedTexture(C, 0.0000000, 4.0000000, 4.0000000, __NFUN_175__(W.WinHeight, float(8)), Texture'P2LookAndFeel.b_MenuL');
	W.DrawStretchedTexture(C, __NFUN_175__(W.WinWidth, float(4)), 4.0000000, 4.0000000, __NFUN_175__(W.WinHeight, float(8)), Texture'P2LookAndFeel.b_MenuR');
	W.DrawStretchedTexture(C, 4.0000000, 4.0000000, __NFUN_175__(W.WinWidth, float(8)), __NFUN_175__(W.WinHeight, float(8)), Texture'P2LookAndFeel.b_MenuArea');
	return;
}
