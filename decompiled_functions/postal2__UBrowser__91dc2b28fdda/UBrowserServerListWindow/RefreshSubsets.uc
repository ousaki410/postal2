Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.RefreshSubsets'
function RefreshSubsets()
{
	local @NULL L;

	L = UBrowserSubsetList(SubsetList.Next);
	J0x19:

	// End:0x51 [Loop If]
	if(__NFUN_119__(L, none))
	{
		L.bOldElement = true;
		L = UBrowserSubsetList(L.Next);
		// [Loop Continue]
		goto J0x19;
	}
	L = UBrowserSubsetList(SubsetList.Next);
	J0x6A:

	// End:0xDB [Loop If]
	if(__NFUN_130__(__NFUN_119__(L, none), L.bOldElement))
	{
		NextSubset = UBrowserSubsetList(L.Next);
		L.SubsetFactory.Owner.Owner.Refresh(true);
		L = NextSubset;
		// [Loop Continue]
		goto J0x6A;
	}
	return;
}
