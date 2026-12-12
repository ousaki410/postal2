Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.NotifyJumpStompFront'
function NotifyJumpStompFront()
{
	local float ScaledStompRadius;

	ScaledStompRadius = __NFUN_171__(JumpStompRadius, GetAttackScale());
	// End:0x136
	if(__NFUN_130__(__NFUN_255__(FLPawBone, 'None'), __NFUN_255__(FLPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(FLPawBone).Origin;
		HurtRadius(JumpStompDamage, ScaledStompRadius, JumpStompDamageType, JumpStompMomentum, PawLocation);
		ShakeCameraDistanceBased(JumpStompShakeMag, PawLocation);
		// End:0xCE
		foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledStompRadius, PawLocation)
		{
			// End:0xCD
			if(__NFUN_119__(Victim, Pawn))
			{
				SendPawnFlying(PawLocation, Victim, JumpStompFlyVel, ScaledStompRadius);
			}			
		}		
		// End:0xEF
		if(__NFUN_119__(StompImpactEmitterClass, none))
		{
			StompEmitter = __NFUN_278__(StompImpactEmitterClass,,, PawLocation);
		}
		// End:0x136
		if(__NFUN_130__(__NFUN_119__(StompSound, none), __NFUN_119__(StompEmitter, none)))
		{
			StompEmitter.__NFUN_264__(StompSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
		}
	}
	// End:0x259
	if(__NFUN_130__(__NFUN_255__(FRPawBone, 'None'), __NFUN_255__(FRPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(FRPawBone).Origin;
		HurtRadius(JumpStompDamage, ScaledStompRadius, JumpStompDamageType, JumpStompMomentum, PawLocation);
		ShakeCameraDistanceBased(JumpStompShakeMag, PawLocation);
		// End:0x1F1
		foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledStompRadius, PawLocation)
		{
			// End:0x1F0
			if(__NFUN_119__(Victim, Pawn))
			{
				SendPawnFlying(PawLocation, Victim, JumpStompFlyVel, ScaledStompRadius);
			}			
		}		
		// End:0x212
		if(__NFUN_119__(StompImpactEmitterClass, none))
		{
			StompEmitter = __NFUN_278__(StompImpactEmitterClass,,, PawLocation);
		}
		// End:0x259
		if(__NFUN_130__(__NFUN_119__(StompSound, none), __NFUN_119__(StompEmitter, none)))
		{
			StompEmitter.__NFUN_264__(StompSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
		}
	}
	return;
}
