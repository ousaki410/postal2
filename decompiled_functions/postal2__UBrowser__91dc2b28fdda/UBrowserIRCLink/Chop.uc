Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCLink.Chop'
function Chop()
{
	local string Text;

	J0x00:
	// End:0x38 [Loop If]
	if(__NFUN_130__(__NFUN_123__(Text, ""), __NFUN_155__(__NFUN_126__(": !", __NFUN_128__(Text, 1)), -1)))
	{
		Text = __NFUN_127__(Text, 1);
		// [Loop Continue]
		goto J0x00;
	}
	J0x38:

	// End:0x79 [Loop If]
	if(__NFUN_130__(__NFUN_123__(Text, ""), __NFUN_155__(__NFUN_126__(": !", __NFUN_234__(Text, 1)), -1)))
	{
		Text = __NFUN_128__(Text, __NFUN_147__(__NFUN_125__(Text), 1));
		// [Loop Continue]
		goto J0x38;
	}
	return Text;
	return;
}
