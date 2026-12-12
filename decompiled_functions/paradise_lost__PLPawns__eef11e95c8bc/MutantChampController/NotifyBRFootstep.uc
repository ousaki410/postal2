Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.NotifyBRFootstep'
function NotifyBRFootstep()
{
	local float ScaledFootstepRadius;

	// End:0x0B
	if(CanUseFreeMovement())
	{
		return;
	}
	ScaledFootstepRadius = __NFUN_171__(FootstepRadius, GetAttackScale());
	// End:0xF4
	if(__NFUN_130__(__NFUN_255__(BRPawBone, 'None'), __NFUN_255__(BRPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(BRPawBone).Origin;
		StompHurtRadius(FootstepDamage, ScaledFootstepRadius, FootstepDamageType, FootstepMomentum, PawLocation);
		ShakeCameraDistanceBased(FootstepShakeMag, PawLocation);
		// End:0xD9
		foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledFootstepRadius, PawLocation)
		{
			// End:0xD8
			if(__NFUN_119__(Victim, Pawn))
			{
				SendPawnFlying(PawLocation, Victim, FootstepFlyVel, ScaledFootstepRadius);
			}			
		}		
		// End:0xF4
		if(__NFUN_119__(StompImpactEmitterClass, none))
		{
			__NFUN_278__(StompImpactEmitterClass,,, PawLocation);
		}
	}
	return;
}
