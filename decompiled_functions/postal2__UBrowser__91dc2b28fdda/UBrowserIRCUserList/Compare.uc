Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCUserList.Compare'
function Compare()
{
	local @NULL t;

	UT = UBrowserIRCUserList(t);
	UB = UBrowserIRCUserList(B);
	// End:0x4E
	if(__NFUN_130__(UT.bChOp, __NFUN_129__(UB.bChOp)))
	{
		return -1;
	}
	// End:0x78
	if(__NFUN_130__(__NFUN_129__(UT.bChOp), UB.bChOp))
	{
		return 1;
	}
	// End:0xA6
	if(__NFUN_130__(UT.bVoice, __NFUN_129__(UB.bVoice)))
	{
		return -1;
	}
	// End:0xD0
	if(__NFUN_130__(__NFUN_129__(UT.bVoice), UB.bVoice))
	{
		return 1;
	}
	// End:0xFB
	if(__NFUN_115__(__NFUN_235__(UT.NickName), __NFUN_235__(UB.NickName)))
	{
		return -1;
	}
	return 1;
	return;
}
