Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.Menu_DrawMenuBarItem'
function Menu_DrawMenuBarItem()
{
	local @NULL B;

	// End:0xA5
	if(__NFUN_114__(B.Selected, i))
	{
		B.DrawClippedTexture(C, X, 0.0000000, Texture'P2LookAndFeel.b_BarInL');
		B.DrawClippedTexture(C, __NFUN_175__(__NFUN_174__(X, W), float(1)), 0.0000000, Texture'P2LookAndFeel.b_BarInR');
		B.DrawStretchedTexture(C, __NFUN_174__(X, float(1)), 0.0000000, __NFUN_175__(W, float(2)), 16.0000000, Texture'P2LookAndFeel.b_BarInM');		
	}
	else
	{
		// End:0x147
		if(__NFUN_114__(B.Over, i))
		{
			B.DrawClippedTexture(C, X, 0.0000000, Texture'P2LookAndFeel.b_BarOutL');
			B.DrawClippedTexture(C, __NFUN_175__(__NFUN_174__(X, W), float(1)), 0.0000000, Texture'P2LookAndFeel.b_BarOutR');
			B.DrawStretchedTexture(C, __NFUN_174__(X, float(1)), 0.0000000, __NFUN_175__(W, float(2)), 16.0000000, Texture'P2LookAndFeel.b_BarOutM');
		}
	}
	C.Font = B.Root.Fonts[8];
	C.SetDrawColor(0, 0, 0);
	B.ClipText(C, __NFUN_174__(X, float(__NFUN_145__(B.Spacing, 2))), 3.0000000, i.Caption, true);
	return;
}
