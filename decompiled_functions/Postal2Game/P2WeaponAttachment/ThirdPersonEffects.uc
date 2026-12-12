Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponAttachment.ThirdPersonEffects'
simulated event ThirdPersonEffects()
{
	super.ThirdPersonEffects();
	// End:0x24
	if(__NFUN_130__(__NFUN_114__(MuzzleFlash3rd, none), __NFUN_119__(MuzzleFlashClass, none)))
	{
		PostBeginPlay();
	}
	// End:0xCC
	if(__NFUN_130__(__NFUN_119__(MuzzleFlash3rd, none), __NFUN_114__(CatSilencer3rd, none)))
	{
		MuzzleFlash3rd.Flash();
		// End:0xCC
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(FireSound, none), __NFUN_254__(MuzzleFlash3rd.__NFUN_284__(), 'Visible')), __NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer))))
		{
			Instigator.__NFUN_264__(FireSound, 0, 1.0000000, true, TransientSoundRadius, GetRandPitch());
		}
	}
	return;
}
