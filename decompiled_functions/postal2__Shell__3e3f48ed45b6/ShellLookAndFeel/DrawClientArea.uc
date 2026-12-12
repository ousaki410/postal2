Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.DrawClientArea'
function DrawClientArea()
{
	local @NULL W;

	// End:0x5E
	if(__NFUN_155__(W.ClientAlpha, 0))
	{
		OldColor = C.DrawColor;
		C.Style = 5;
		C.SetDrawColor(255, 255, 255, byte(W.ClientAlpha));
	}
	// End:0x293
	if(__NFUN_129__(W.bNoClientBorder))
	{
		W.DrawClippedTexture(C, 0.0000000, 0.0000000, Texture'P2LookAndFeel.b_MenuTL');
		W.DrawStretchedTexture(C, 2.0000000, 0.0000000, __NFUN_175__(W.WinWidth, float(4)), 2.0000000, Texture'P2LookAndFeel.b_MenuT');
		W.DrawClippedTexture(C, __NFUN_175__(W.WinWidth, float(2)), 0.0000000, Texture'P2LookAndFeel.b_MenuTR');
		W.DrawClippedTexture(C, 0.0000000, __NFUN_175__(W.WinHeight, float(2)), Texture'P2LookAndFeel.b_MenuBL');
		W.DrawStretchedTexture(C, 2.0000000, __NFUN_175__(W.WinHeight, float(2)), __NFUN_175__(W.WinWidth, float(4)), 2.0000000, Texture'P2LookAndFeel.b_MenuB');
		W.DrawClippedTexture(C, __NFUN_175__(W.WinWidth, float(2)), __NFUN_175__(W.WinHeight, float(2)), Texture'P2LookAndFeel.b_MenuBR');
		W.DrawStretchedTexture(C, 0.0000000, 2.0000000, 2.0000000, __NFUN_175__(W.WinHeight, float(4)), Texture'P2LookAndFeel.b_MenuL');
		W.DrawStretchedTexture(C, __NFUN_175__(W.WinWidth, float(2)), 2.0000000, 2.0000000, __NFUN_175__(W.WinHeight, float(4)), Texture'P2LookAndFeel.b_MenuR');
		W.DrawStretchedTexture(C, 2.0000000, 2.0000000, __NFUN_175__(W.WinWidth, float(4)), __NFUN_175__(W.WinHeight, float(4)), Texture'P2LookAndFeel.b_ClientArea');
	}
	// End:0x330
	if(__NFUN_119__(W.ClientBg, none))
	{
		// End:0x304
		if(W.bClientStretchBg)
		{
			W.DrawStretchedTexture(C, 0.0000000, 0.0000000, W.WinWidth, W.WinHeight, W.ClientBg);			
		}
		else
		{
			W.DrawClippedTexture(C, 0.0000000, 0.0000000, W.ClientBg);
		}
	}
	// End:0x37F
	if(__NFUN_155__(W.ClientAlpha, 0))
	{
		C.Style = 1;
		C.DrawColor = OldColor;
		C.DrawColor.A = 255;
	}
	return;
}
