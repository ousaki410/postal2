Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunGaryInv.HotBitchesAttack.BeginState'
function BeginState()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x115 [Loop If]
	if(__NFUN_150__(i, HotBitchesSpawnLocations.Length))
	{
		SpawnLoc = __NFUN_215__(Owner.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Owner.Rotation, HotBitchesSpawnLocations[i]));
		bitch = __NFUN_278__(Class'Postal2Holidays.HotBitch',,, SpawnLoc);
		__NFUN_278__(Class'Postal2Holidays.LeprechaunExplosion',,, SpawnLoc);
		// End:0x10B
		if(__NFUN_119__(bitch, none))
		{
			BitchController = __NFUN_278__(Class'People.AWDogController');
			// End:0xB1
			if(__NFUN_119__(BitchController, none))
			{
				BitchController.Possess(bitch);
			}
			// End:0xDB
			if(__NFUN_119__(FPSPawn(Owner), none))
			{
				bitch.SetOnFire(FPSPawn(Owner), false);
			}
			bitch.__NFUN_3970__(2);
			HotBitches.Insert(HotBitches.Length, 1);
			HotBitches[__NFUN_147__(HotBitches.Length, 1)] = bitch;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	__NFUN_280__(HotBitchesAttackDelay, false);
	return;
}
