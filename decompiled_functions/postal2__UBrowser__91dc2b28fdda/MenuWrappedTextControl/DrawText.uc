Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.MenuWrappedTextControl.DrawText'
function DrawText()
{
	local @NULL C;

	// End:0x45
	if(__NFUN_129__(bHCenter))
	{
		Lines = WrapClipText(C, __NFUN_174__(0.0000000, offsetX), __NFUN_174__(0.0000000, OffsetY), Text,,,, bNoDraw);		
	}
	else
	{
		Reg.X = int(__NFUN_174__(float(regCenter.X), offsetX));
		Reg.Y = int(__NFUN_174__(float(regCenter.Y), OffsetY));
		Reg.W = regCenter.W;
		Reg.H = regCenter.H;
		Lines = WrapCenterClipText(C, Reg, Text,, bNoDraw);
	}
	return Lines;
	return;
}
