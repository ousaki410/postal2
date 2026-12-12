Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugBlueLookAndFeel.Menu_DrawMenuBarItem'
function Menu_DrawMenuBarItem()
{
	local @NULL B;

	// End:0xA5
	if(__NFUN_114__(B.Selected, i))
	{
		B.DrawClippedTexture(C, X, 0.0000000, Texture'UDebugMenu.Icons.BlueBarInL');
		B.DrawClippedTexture(C, __NFUN_175__(__NFUN_174__(X, W), float(1)), 0.0000000, Texture'UDebugMenu.Icons.BlueBarInR');
		B.DrawStretchedTexture(C, __NFUN_174__(X, float(1)), 0.0000000, __NFUN_175__(W, float(2)), 16.0000000, Texture'UDebugMenu.Icons.BlueBarInM');		
	}
	else
	{
		// End:0x147
		if(__NFUN_114__(B.Over, i))
		{
			B.DrawClippedTexture(C, X, 0.0000000, Texture'UDebugMenu.Icons.BlueBarOutL');
			B.DrawClippedTexture(C, __NFUN_175__(__NFUN_174__(X, W), float(1)), 0.0000000, Texture'UDebugMenu.Icons.BlueBarOutR');
			B.DrawStretchedTexture(C, __NFUN_174__(X, float(1)), 0.0000000, __NFUN_175__(W, float(2)), 16.0000000, Texture'UDebugMenu.Icons.BlueBarOutM');
		}
	}
	C.Font = B.Root.Fonts[0];
	C.SetDrawColor(0, 0, 0);
	B.ClipText(C, __NFUN_174__(X, float(__NFUN_145__(B.Spacing, 2))), 3.0000000, i.Caption, true);
	return;
}
