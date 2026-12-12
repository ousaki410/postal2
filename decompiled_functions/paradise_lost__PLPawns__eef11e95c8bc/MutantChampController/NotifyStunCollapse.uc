Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.NotifyStunCollapse'
function NotifyStunCollapse()
{
	local @NULL PawLocation;

	// End:0x0B
	if(CanUseFreeMovement())
	{
		return;
	}
	ShakeCameraDistanceBased(StunCollapseShakeMag, Pawn.Location);
	// End:0x83
	foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, StunCollapseRadius, Pawn.Location)
	{
		// End:0x82
		if(__NFUN_119__(Victim, Pawn))
		{
			SendPawnFlying(Pawn.Location, Victim, StunCollapseFlyVel, StunCollapseRadius);
		}		
	}	
	// End:0x91
	if(__NFUN_114__(StompImpactEmitterClass, none))
	{
		return;
	}
	__NFUN_278__(StompImpactEmitterClass,,, Pawn.Location);
	// End:0xF7
	if(__NFUN_130__(__NFUN_255__(FLPawBone, 'None'), __NFUN_255__(FLPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(FLPawBone).Origin;
		__NFUN_278__(StompImpactEmitterClass,,, PawLocation);
	}
	// End:0x145
	if(__NFUN_130__(__NFUN_255__(FRPawBone, 'None'), __NFUN_255__(FRPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(FRPawBone).Origin;
		__NFUN_278__(StompImpactEmitterClass,,, PawLocation);
	}
	// End:0x193
	if(__NFUN_130__(__NFUN_255__(BLPawBone, 'None'), __NFUN_255__(BLPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(BLPawBone).Origin;
		__NFUN_278__(StompImpactEmitterClass,,, PawLocation);
	}
	// End:0x1E1
	if(__NFUN_130__(__NFUN_255__(BRPawBone, 'None'), __NFUN_255__(BRPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(BRPawBone).Origin;
		__NFUN_278__(StompImpactEmitterClass,,, PawLocation);
	}
	return;
}
