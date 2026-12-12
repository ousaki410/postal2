Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.MenuWrappedTextControl.Paint'
function Paint()
{
	local @NULL C;

	super(UWindowWindow).Paint(C, X, Y);
	// End:0xC0
	if(__NFUN_123__(Text, ""))
	{
		C.Font = Root.Fonts[Font];
		// End:0x7E
		if(bShadow)
		{
			C.SetDrawColor(0, 0, 0, 255);
			DrawText(C, 1.0000000, __NFUN_174__(TextOffsetY, float(1)));
		}
		C.DrawColor = TextColor;
		DrawText(C, 0.0000000, __NFUN_174__(TextOffsetY, float(0)));
		C.DrawColor = OldColor;
	}
	return;
}
