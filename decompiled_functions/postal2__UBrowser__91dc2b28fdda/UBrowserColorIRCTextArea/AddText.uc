Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserColorIRCTextArea.AddText'
function AddText()
{
	local string Text;

	ReplaceText(Text, "&", "&amp;");
	ReplaceText(Text, ">", "&gt;");
	ReplaceText(Text, "<", "&lt;");
	OutText = "";
	J0x45:

	// End:0x85 [Loop If]
	if(__NFUN_123__(Text, ""))
	{
		ProcessText(Text, NextBlock, BoldState, UnderlineState, ColorState);
		OutText = __NFUN_112__(OutText, NextBlock);
		// [Loop Continue]
		goto J0x45;
	}
	// End:0xA5
	if(__NFUN_155__(int(BoldState), 0))
	{
		OutText = __NFUN_112__(OutText, "</b>");
	}
	// End:0xC5
	if(__NFUN_155__(int(UnderlineState), 0))
	{
		OutText = __NFUN_112__(OutText, "</u>");
	}
	// End:0xE8
	if(__NFUN_155__(int(ColorState), 0))
	{
		OutText = __NFUN_112__(OutText, "</font>");
	}
	R = super.AddText(OutText);
	UBrowserIRCPageBase(OwnerWindow).AddedText();
	return R;
	return;
}
