Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.Button_DrawSmallButton'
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
	B.DrawStretchedTextureSegment(C, 0.0000000, 0.0000000, 3.0000000, B.WinHeight, 0.0000000, Y, 3.0000000, 16.0000000, Texture'P2LookAndFeel.b_SmallButton');
	B.DrawStretchedTextureSegment(C, __NFUN_175__(B.WinWidth, float(3)), 0.0000000, 3.0000000, B.WinHeight, 45.0000000, Y, 3.0000000, 16.0000000, Texture'P2LookAndFeel.b_SmallButton');
	B.DrawStretchedTextureSegment(C, 3.0000000, 0.0000000, __NFUN_175__(B.WinWidth, float(6)), B.WinHeight, 3.0000000, Y, 42.0000000, 16.0000000, Texture'P2LookAndFeel.b_SmallButton');
	return;
}
