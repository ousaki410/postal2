Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.RaptorController.damageAttitudeTo'
function damageAttitudeTo()
{
	local @NULL Other;

	// End:0x2A4
	if(__NFUN_177__(Damage, float(0)))
	{
		MyPawn.PlayHurtSound();
		// End:0x33
		if(__NFUN_129__(ShouldAttack(FPSPawn(Other))))
		{
			return;
		}
		// End:0x1A4
		if(__NFUN_130__(__NFUN_119__(FPSPawn(Other), none), __NFUN_119__(Other, Pawn)))
		{
			// End:0x71
			if(__NFUN_114__(Other, Hero))
			{
				GotoStateSave('RunAway');				
			}
			else
			{
				OldAttacker = Attacker;
				SetAttacker(FPSPawn(Other));
				// End:0xA1
				if(__NFUN_114__(OldAttacker, none))
				{
					__NFUN_113__('RecognizeTarget');					
				}
				else
				{
					// End:0x1A1
					if(__NFUN_179__(Damage, float(50)))
					{
						Dest = __NFUN_252__();
						Dest.Z = 0.0000000;
						Dest = __NFUN_215__(__NFUN_213__(__NFUN_174__(float(300), __NFUN_171__(__NFUN_195__(), float(300))), Dest), MyPawn.Location);
						HitActor = __NFUN_277__(HitLocation, HitNormal, Dest, MyPawn.Location, true);
						// End:0x142
						if(__NFUN_119__(HitActor, none))
						{
							MovePointFromWall(HitLocation, HitNormal, MyPawn);							
						}
						else
						{
							HitLocation = Dest;
						}
						RaisePointFromGround(HitLocation, MyPawn);
						Dest = HitLocation;
						SetEndPoint(Dest, 70.0000000);
						// End:0x18B
						if(__NFUN_281__('LegMotionToTarget'))
						{
							bPreserveMotionValues = true;
						}
						SetNextState('AttackTarget');
						GotoStateSave('RunningScared');
					}
				}
			}			
		}
		else
		{
			// End:0x2A4
			if(__NFUN_179__(Damage, float(50)))
			{
				Dest = __NFUN_252__();
				Dest.Z = 0.0000000;
				Dest = __NFUN_215__(__NFUN_213__(__NFUN_174__(float(300), __NFUN_171__(__NFUN_195__(), float(300))), Dest), MyPawn.Location);
				HitActor = __NFUN_277__(HitLocation, HitNormal, Dest, MyPawn.Location, true);
				// End:0x245
				if(__NFUN_119__(HitActor, none))
				{
					MovePointFromWall(HitLocation, HitNormal, MyPawn);					
				}
				else
				{
					HitLocation = Dest;
				}
				RaisePointFromGround(HitLocation, MyPawn);
				Dest = HitLocation;
				SetEndPoint(Dest, 70.0000000);
				// End:0x28E
				if(__NFUN_281__('LegMotionToTarget'))
				{
					bPreserveMotionValues = true;
				}
				SetNextState('AttackTarget');
				GotoStateSave('RunningScared');
			}
		}
	}
	return;
}
