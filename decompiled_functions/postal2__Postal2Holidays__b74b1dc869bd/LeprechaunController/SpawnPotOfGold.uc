Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunController.SpawnPotOfGold'
function SpawnPotOfGold()
{
	local @NULL ReturnValue;

	// End:0x17
	if(__NFUN_114__(PotOfGoldDest, none))
	{
		PotOfGoldDest = GetFarthestPotOfGold();
	}
	// End:0x3F
	if(__NFUN_130__(__NFUN_119__(PotOfGoldDest, none), __NFUN_114__(PotOfGold, none)))
	{
		return PotOfGoldDest.SpawnPotOfGold();
	}
	return;
}
