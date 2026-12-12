Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpPlayer.TurnTowardNearestEnemy'
function TurnTowardNearestEnemy()
{
	local bool ReturnValue;

	MinVal = 0.9300000;
	MaxVal = 0.9950000;
	look = __NFUN_215__(Pawn.Location, __NFUN_213__(Pawn.EyeHeight, vect(0.0000000, 0.0000000, 1.0000000)));
	LookDir = Vector(Rotation);
	// End:0x81
	if(__NFUN_132__(__NFUN_114__(TurnTarget, none), __NFUN_152__(TurnTarget.Health, 0)))
	{
		TurnTarget = none;		
	}
	else
	{
		NewVal = __NFUN_219__(LookDir, __NFUN_226__(__NFUN_216__(LastSeenPos, look)));
		// End:0xB4
		if(__NFUN_177__(NewVal, MaxVal))
		{
			TurnTarget = none;
			return false;
		}
		// End:0xE4
		if(__NFUN_548__(TurnTarget.Location, look))
		{
			LastSeenPos = TurnTarget.Location;			
		}
		else
		{
			// End:0xFA
			if(__NFUN_177__(NewVal, MinVal))
			{
				TurnTarget = none;
			}
		}
	}
	// End:0x432
	if(__NFUN_114__(TurnTarget, none))
	{
		BestVal = -2.0000000;
		// End:0x28C
		if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
		{
			// End:0x288
			foreach __NFUN_313__(Class'Engine.Pawn', P)
			{
				// End:0x287
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(P.IsPlayerPawn(), __NFUN_119__(P.Controller, self)), __NFUN_151__(P.Health, 0)), __NFUN_151__(int(P.Visibility), 0)), __NFUN_132__(__NFUN_129__(GameReplicationInfo.bTeamGame), __NFUN_119__(P.PlayerReplicationInfo.Team, PlayerReplicationInfo.Team))))
				{
					NewVal = __NFUN_219__(LookDir, __NFUN_226__(__NFUN_216__(P.Location, look)));
					// End:0x247
					if(__NFUN_130__(__NFUN_130__(__NFUN_177__(NewVal, MinVal), __NFUN_176__(__NFUN_225__(__NFUN_216__(P.Location, look)), float(2600))), __NFUN_548__(P.Location, look)))
					{						
						return false;
					}
					// End:0x287
					if(__NFUN_130__(__NFUN_177__(NewVal, BestVal), __NFUN_548__(P.Location, look)))
					{
						BestVal = NewVal;
						TurnTarget = P;
					}
				}				
			}						
		}
		else
		{
			C = Level.ControllerList;
			J0x2A0:

			// End:0x411 [Loop If]
			if(__NFUN_119__(C, none))
			{
				// End:0x3FA
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(C.bIsPlayer, __NFUN_119__(C, self)), __NFUN_119__(C.Pawn, none)), __NFUN_151__(int(C.Pawn.Visibility), 0)), __NFUN_132__(__NFUN_129__(GameReplicationInfo.bTeamGame), __NFUN_119__(P.PlayerReplicationInfo.Team, PlayerReplicationInfo.Team))))
				{
					NewVal = __NFUN_219__(LookDir, __NFUN_226__(__NFUN_216__(C.Pawn.Location, look)));
					// End:0x3A8
					if(__NFUN_130__(__NFUN_177__(NewVal, MinVal), __NFUN_548__(C.Pawn.Location, look)))
					{
						return false;						
					}
					else
					{
						// End:0x3FA
						if(__NFUN_130__(__NFUN_177__(NewVal, BestVal), __NFUN_548__(C.Pawn.Location, look)))
						{
							BestVal = NewVal;
							TurnTarget = C.Pawn;
						}
					}
				}
				C = C.nextController;
				// [Loop Continue]
				goto J0x2A0;
			}
		}
		// End:0x41E
		if(__NFUN_114__(TurnTarget, none))
		{
			return false;
		}
		LastSeenPos = TurnTarget.Location;
	}
	bRotateToDesired = true;
	DesiredRotation = Rotator(__NFUN_216__(LastSeenPos, look));
	GroundPitch = __NFUN_156__(GroundPitch, 65535);
	// End:0x4C5
	if(__NFUN_130__(__NFUN_180__(DesiredFOV, DefaultFOV), __NFUN_132__(__NFUN_176__(__NFUN_186__(float(__NFUN_147__(DesiredRotation.Pitch, GroundPitch))), float(12000)), __NFUN_177__(__NFUN_186__(float(__NFUN_147__(DesiredRotation.Pitch, GroundPitch))), float(53535)))))
	{
		DesiredRotation.Pitch = GroundPitch;
	}
	return true;
	return;
}
