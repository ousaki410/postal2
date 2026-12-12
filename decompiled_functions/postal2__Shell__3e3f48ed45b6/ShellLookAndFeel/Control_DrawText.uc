Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.Control_DrawText'
function Control_DrawText()
{
	local @NULL ctl;

	// End:0x1C5
	if(__NFUN_123__(ctl.Text, ""))
	{
		HoverX = 0.0000000;
		HoverY = 0.0000000;
		// End:0x7A
		if(ctl.TextColor == HighlightTextColor)
		{
			HoverX = HoverOffsetX[ctl.Font];
			HoverY = HoverOffsetY[ctl.Font];
		}
		OldColor = C.DrawColor;
		C.DrawColor = ShadowTextColor;
		C.DrawColor.A = OldColor.A;
		ctl.ClipText(C, __NFUN_174__(ctl.TextX, ShadowOffsetX[ctl.Font]), __NFUN_174__(ctl.TextY, ShadowOffsetY[ctl.Font]), ctl.Text);
		C.DrawColor = ctl.TextColor;
		C.DrawColor.A = OldColor.A;
		ctl.ClipText(C, __NFUN_174__(ctl.TextX, HoverX), __NFUN_174__(ctl.TextY, HoverY), ctl.Text);
		C.DrawColor = OldColor;
	}
	return;
}
