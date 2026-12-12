Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuScreenshotCW.SetMap'
function SetMap()
{
	local @NULL L;

	// End:0x80
	if(__NFUN_119__(L, none))
	{
		MapTitle = L.Title;
		MapAuthor = L.Author;
		IdealPlayerCount = __NFUN_112__(__NFUN_112__(__NFUN_112__("", string(L.IdealPlayerCountMin)), "-"), string(L.IdealPlayerCountMax));
		Screenshot = Texture(L.Screenshot);		
	}
	else
	{
		MapTitle = "";
		MapAuthor = "";
		IdealPlayerCount = "";
		Screenshot = none;
	}
	return;
}
