Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.Bump'
event Bump()
{
	local @NULL Other;

	// End:0x144
	if(__NFUN_130__(__NFUN_119__(PropBreakable(Other), none), __NFUN_254__(Other.Tag, BreakablePropTag)))
	{
		// End:0xF8
		if(__NFUN_153__(CurrentStage, 2))
		{
			Other.Trigger(Pawn, Pawn);
			Effect = __NFUN_278__(BreakPropEffect, self,, Other.Location);
			TraceEnd = Other.Location;
			__NFUN_185__(TraceEnd.Z, float(9001));
			__NFUN_277__(HitLocation, HitNormal, TraceEnd, Other.Location, false);
			Effect.__NFUN_267__(HitLocation);
			Effect.__NFUN_264__(BreakPropSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);			
		}
		else
		{
			// End:0x131
			if(__NFUN_130__(__NFUN_153__(CurrentStage, 1), IsPerformingDash()))
			{
				Other.Trigger(Pawn, Pawn);
				__NFUN_113__('DashWallHit');				
			}
			else
			{
				// End:0x141
				if(IsPerformingDash())
				{
					__NFUN_113__('DashWallHit');
				}
			}
		}		
	}
	else
	{
		// End:0x19C
		if(__NFUN_130__(IsPerformingDash(), __NFUN_129__(__NFUN_548__(PostalDude.Location, Pawn.Location))))
		{
			// End:0x19C
			if(__NFUN_132__(__NFUN_119__(StaticMeshActor(Other), none), __NFUN_119__(Prop(Other), none)))
			{
				__NFUN_113__('DashWallHit');
			}
		}
	}
	return;
}
