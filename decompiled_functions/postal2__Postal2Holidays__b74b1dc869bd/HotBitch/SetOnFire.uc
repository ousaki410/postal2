Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.HotBitch.SetOnFire'
function SetOnFire()
{
	local @NULL Doer;

	// End:0x4A
	if(__NFUN_114__(MyBodyFire, none))
	{
		tfire = __NFUN_278__(TorsoFireClass, self,, Location);
		tfire.SetPawns(self, Doer);
		tfire.SetFireType(bIsNapalm);
	}
	return;
}
