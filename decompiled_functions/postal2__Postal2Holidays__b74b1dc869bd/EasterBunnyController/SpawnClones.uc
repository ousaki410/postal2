Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.SpawnClones'
function SpawnClones()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x107 [Loop If]
	if(__NFUN_150__(i, 3))
	{
		SpawnLoc = __NFUN_215__(Pawn.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, CloneSummonOffsets[i]));
		BunnyClone = __NFUN_278__(Class'Postal2Holidays.EasterBunny',,, SpawnLoc);
		// End:0xFD
		if(__NFUN_119__(BunnyClone, none))
		{
			BunnyControllerClone = __NFUN_278__(Class'Postal2Holidays.EasterBunnyController');
			// End:0xFD
			if(__NFUN_119__(BunnyControllerClone, none))
			{
				BunnyControllerClone.bIsClone = true;
				BunnyControllerClone.Original = self;
				BunnyControllerClone.Possess(BunnyClone);
				BunnyClone.__NFUN_3970__(2);
				BunnyClone.SetClone();
				// End:0xF6
				if(__NFUN_119__(SmokeBombEmitter, none))
				{
					__NFUN_278__(SmokeBombEmitter,,, SpawnLoc);
				}
				__NFUN_165__(CloneCount);
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
