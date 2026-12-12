Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerPing.LocalizeSkin'
function LocalizeSkin()
{
	local string SkinName;

	MeshName = __NFUN_128__(SkinName, __NFUN_126__(SkinName, "."));
	__NFUN_545__(MeshName, __NFUN_112__(SkinName, "1"), 0, Junk, SkinDesc);
	// End:0x58
	if(__NFUN_122__(Junk, ""))
	{
		__NFUN_545__(MeshName, SkinName, 0, Junk, SkinDesc);
	}
	// End:0x70
	if(__NFUN_122__(Junk, ""))
	{
		return GetItemName(SkinName);
	}
	return SkinDesc;
	return;
}
