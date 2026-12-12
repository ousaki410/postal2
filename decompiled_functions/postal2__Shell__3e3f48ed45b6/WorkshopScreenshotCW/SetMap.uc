Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopScreenshotCW.SetMap'
function SetMap()
{
	local @NULL L;

	// End:0x57
	if(__NFUN_119__(L, none))
	{
		MapTitle = L.Title;
		MapAuthor = L.Author;
		IdealPlayerCount = "";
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
