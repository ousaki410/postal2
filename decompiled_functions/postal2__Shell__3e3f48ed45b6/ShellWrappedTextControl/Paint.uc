Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellWrappedTextControl.Paint'
function Paint()
{
	local @NULL C;

	OldColor = C.DrawColor;
	C.Font = Root.Fonts[Font];
	// End:0xC9
	if(bShadow)
	{
		laf = ShellLookAndFeel(LookAndFeel);
		// End:0xC9
		if(__NFUN_119__(laf, none))
		{
			C.DrawColor = laf.ShadowTextColor;
			C.DrawColor.A = OldColor.A;
			DrawText(C, laf.ShadowOffsetX[Font], laf.ShadowOffsetY[Font]);
		}
	}
	C.DrawColor = TextColor;
	C.DrawColor.A = OldColor.A;
	DrawText(C, 0.0000000, 0.0000000);
	C.DrawColor = OldColor;
	return;
}
