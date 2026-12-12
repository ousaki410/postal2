Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BetaShotgunWeapon.SetupMuzzleFlashEmitter'
simulated function SetupMuzzleFlashEmitter()
{
	// End:0x8A
	if(__NFUN_130__(IsFirstPersonView(), bSpawnMuzzleFlash))
	{
		// End:0x4C
		if(__NFUN_130__(__NFUN_130__(bAltFiring, __NFUN_119__(MFClass[1], none)), __NFUN_154__(int(MFType), 0)))
		{
			PlayFireEffects(MFClass[1], 1);			
		}
		else
		{
			// End:0x7C
			if(__NFUN_130__(__NFUN_154__(int(MFType), 1), __NFUN_119__(MFClass[2], none)))
			{
				PlayFireEffects(MFClass[2], 2);				
			}
			else
			{
				PlayFireEffects(MFClass[0], 0);
			}
		}
	}
	return;
}
