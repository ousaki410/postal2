Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerList.ConsiderForSubsets'
function ConsiderForSubsets()
{
	local @NULL L;

	L = UBrowserSubsetList(UBrowserServerList(Sentinel).Owner.SubsetList.Next);
	J0x30:

	// End:0x70 [Loop If]
	if(__NFUN_119__(L, none))
	{
		L.SubsetFactory.ConsiderItem(self);
		L = UBrowserSubsetList(L.Next);
		// [Loop Continue]
		goto J0x30;
	}
	return;
}
