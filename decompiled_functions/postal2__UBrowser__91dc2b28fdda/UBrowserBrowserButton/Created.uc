Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserBrowserButton.Created'
function Created()
{
	local int i;

	bNoKeyboard = true;
	bStretched = true;
	// End:0x30
	if(__NFUN_123__(ClickURL, ""))
	{
		Cursor = Root.HandCursor;
	}
	super.Created();
	i = 0;
	J0x3D:

	// End:0x7F [Loop If]
	if(__NFUN_150__(i, LogoCount))
	{
		LogoImages[i] = Texture(DynamicLoadObject(LogoNames[__NFUN_165__(CurrentFrame)], Class'Engine.Texture'));
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x3D;
	}
	CurrentFrame = 0;
	return;
}
