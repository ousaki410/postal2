Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.ShearsAttachment.ThirdPersonEffects'
simulated event ThirdPersonEffects()
{
	__NFUN_280__(animdelay, false);
	// End:0x2D
	if(__NFUN_119__(Instigator, none))
	{
		Instigator.PlayFiring(firespeed, FiringMode);
	}
	// End:0xC8
	if(__NFUN_119__(MuzzleFlash3rd, none))
	{
		MuzzleFlash3rd.Flash();
		// End:0xC8
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(FireSound, none), __NFUN_254__(MuzzleFlash3rd.__NFUN_284__(), 'Visible')), __NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer))))
		{
			Instigator.__NFUN_264__(FireSound, 0, 1.0000000, true, TransientSoundRadius, GetRandPitch());
		}
	}
	return;
}
