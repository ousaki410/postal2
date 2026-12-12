Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugBlueLookAndFeel.Button_DrawSmallButton'
function Button_DrawSmallButton()
{
	local @NULL B;

	// End:0x20
	if(B.bDisabled)
	{
		Y = 34.0000000;		
	}
	else
	{
		// End:0x40
		if(B.bMouseDown)
		{
			Y = 17.0000000;			
		}
		else
		{
			Y = 0.0000000;
		}
	}
	B.DrawStretchedTextureSegment(C, 0.0000000, 0.0000000, 3.0000000, 16.0000000, 0.0000000, Y, 3.0000000, 16.0000000, Texture'UDebugMenu.Icons.BlueButton');
	B.DrawStretchedTextureSegment(C, __NFUN_175__(B.WinWidth, float(3)), 0.0000000, 3.0000000, 16.0000000, 45.0000000, Y, 3.0000000, 16.0000000, Texture'UDebugMenu.Icons.BlueButton');
	B.DrawStretchedTextureSegment(C, 3.0000000, 0.0000000, __NFUN_175__(B.WinWidth, float(6)), 16.0000000, 3.0000000, Y, 42.0000000, 16.0000000, Texture'UDebugMenu.Icons.BlueButton');
	return;
}
