Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterEgg.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x0D
	if(__NFUN_154__(Health, 0))
	{
		return;
	}
	// End:0x1F
	if(__NFUN_119__(EasterBunny(EventInstigator), none))
	{
		return;
	}
	Health = __NFUN_250__(__NFUN_147__(Health, Damage), 0);
	// End:0x65
	if(__NFUN_154__(Health, 0))
	{
		DespawnEgg();
		// End:0x65
		if(__NFUN_119__(FPSPawn(EventInstigator), none))
		{
			SpawnItems(FPSPawn(EventInstigator));
		}
	}
	return;
}
