Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.AddSuperSet'
function AddSuperSet()
{
	local @NULL Superset;

	L = UBrowserSupersetList(SupersetList.Next);
	J0x19:

	// End:0x5A [Loop If]
	if(__NFUN_119__(L, none))
	{
		// End:0x3E
		if(__NFUN_114__(L.SupersetWindow, Superset))
		{
			return;
		}
		L = UBrowserSupersetList(L.Next);
		// [Loop Continue]
		goto J0x19;
	}
	L = UBrowserSupersetList(SupersetList.Append(Class'UBrowser.UBrowserSupersetList'));
	L.SupersetWindow = Superset;
	return;
}
