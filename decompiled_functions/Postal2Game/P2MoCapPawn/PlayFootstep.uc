Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PlayFootstep'
function PlayFootstep()
{
	local float Volume;

	// End:0x15A
	if(__NFUN_130__(bDoFootsteps, __NFUN_119__(PlayerController(Controller), none)))
	{
		UpdateSurfaceType();
		i = 0;
		J0x28:

		// End:0xDE [Loop If]
		if(__NFUN_150__(i, FootstepSounds.Length))
		{
			// End:0xD4
			if(__NFUN_154__(int(FootstepSounds[i].SurfaceType), int(SurfaceType)))
			{
				j = 0;
				J0x5D:

				// End:0xC6 [Loop If]
				if(__NFUN_130__(__NFUN_132__(__NFUN_114__(UseSound, none), __NFUN_114__(UseSound, LastFootstepSound)), __NFUN_150__(__NFUN_165__(j), 100)))
				{
					UseSound = Sound(DynamicLoadObject(FootstepSounds[i].Sounds[__NFUN_167__(FootstepSounds[i].Sounds.Length)], Class'Engine.Sound'));
					// [Loop Continue]
					goto J0x5D;
				}
				LastFootstepSound = UseSound;
				// [Explicit Break]
				goto J0xDE;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x28;
		}
		J0xDE:

		SetGroundSpeedOn(SurfaceType);
		// End:0x15A
		if(__NFUN_119__(UseSound, none))
		{
			// End:0x10C
			if(__NFUN_180__(Volume, float(0)))
			{
				Volume = 0.7500000;
			}
			// End:0x124
			if(__NFUN_180__(Radius, float(0)))
			{
				Radius = 64.0000000;
			}
			// End:0x13D
			if(__NFUN_180__(Pitch, float(0)))
			{
				Pitch = GetRandPitch();
			}
			__NFUN_264__(UseSound, 3, Volume,, Radius, Pitch,,, true);
		}
	}
	return;
}
