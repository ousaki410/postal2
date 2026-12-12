Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWin95LookAndFeel.Menu_DrawPulldownMenuBackground'
function Menu_DrawPulldownMenuBackground()
{
	local @NULL W;

	W.DrawClippedTexture(C, 0.0000000, 0.0000000, Texture'UWindow.Icons.MenuTL');
	W.DrawStretchedTexture(C, 2.0000000, 0.0000000, __NFUN_175__(W.WinWidth, float(4)), 2.0000000, Texture'UWindow.Icons.MenuT');
	W.DrawClippedTexture(C, __NFUN_175__(W.WinWidth, float(2)), 0.0000000, Texture'UWindow.Icons.MenuTR');
	W.DrawClippedTexture(C, 0.0000000, __NFUN_175__(W.WinHeight, float(2)), Texture'UWindow.Icons.MenuBL');
	W.DrawStretchedTexture(C, 2.0000000, __NFUN_175__(W.WinHeight, float(2)), __NFUN_175__(W.WinWidth, float(4)), 2.0000000, Texture'UWindow.Icons.MenuB');
	W.DrawClippedTexture(C, __NFUN_175__(W.WinWidth, float(2)), __NFUN_175__(W.WinHeight, float(2)), Texture'UWindow.Icons.MenuBR');
	W.DrawStretchedTexture(C, 0.0000000, 2.0000000, 2.0000000, __NFUN_175__(W.WinHeight, float(4)), Texture'UWindow.Icons.MenuL');
	W.DrawStretchedTexture(C, __NFUN_175__(W.WinWidth, float(2)), 2.0000000, 2.0000000, __NFUN_175__(W.WinHeight, float(4)), Texture'UWindow.Icons.MenuR');
	W.DrawStretchedTexture(C, 2.0000000, 2.0000000, __NFUN_175__(W.WinWidth, float(4)), __NFUN_175__(W.WinHeight, float(4)), Texture'UWindow.Icons.MenuArea');
	return;
}
