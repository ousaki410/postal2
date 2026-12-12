Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FistsAttachment.ThirdPersonEffects'
simulated event ThirdPersonEffects()
{
	// End:0x24
	if(__NFUN_119__(Instigator, none))
	{
		Instigator.PlayFiring(2.0000000, FiringMode);
	}
	// End:0xBF
	if(__NFUN_119__(MuzzleFlash3rd, none))
	{
		MuzzleFlash3rd.Flash();
		// End:0xBF
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(FireSound, none), __NFUN_254__(MuzzleFlash3rd.__NFUN_284__(), 'Visible')), __NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer))))
		{
			Instigator.__NFUN_264__(FireSound, 0, 1.0000000, true, TransientSoundRadius, GetRandPitch());
		}
	}
	return;
}
