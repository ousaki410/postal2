Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.LegMotionToTarget.Bump'
event Bump()
{
	local @NULL Other;

	otherpawn = FPSPawn(Other);
	// End:0x382
	if(__NFUN_119__(otherpawn, none))
	{
		CheckForIntruder(otherpawn, StateChange);
		// End:0x3A
		if(__NFUN_154__(int(StateChange), 1))
		{
			return;
		}
		// End:0x37F
		if(__NFUN_130__(__NFUN_129__(otherpawn.__NFUN_281__('WalkInQ')), __NFUN_129__(otherpawn.__NFUN_281__('OnePassMove'))))
		{
			pawndiff = __NFUN_216__(Other.Location, MyPawn.Location);
			pawndiff.Z = 0.0000000;
			pawndiff = __NFUN_226__(pawndiff);
			checkrot = Vector(MyPawn.Rotation);
			OtherRot = Vector(Other.Rotation);
			infrontdot = __NFUN_219__(__NFUN_226__(checkrot), pawndiff);
			// End:0x374
			if(__NFUN_179__(infrontdot, 0.8500000))
			{
				facingdot = __NFUN_219__(checkrot, OtherRot);
				// End:0x2EE
				if(__NFUN_132__(__NFUN_132__(__NFUN_176__(facingdot, float(0)), otherpawn.NoLegMotion()), __NFUN_152__(otherpawn.Health, 0)))
				{
					// End:0x18C
					if(__NFUN_130__(__NFUN_177__(MyPawn.Talkative, __NFUN_195__()), __NFUN_119__(P2Pawn(otherpawn), none)))
					{
						StartConversation(P2Pawn(otherpawn), StateChange);
						// End:0x18C
						if(__NFUN_154__(int(StateChange), 1))
						{
							return;
						}
					}
					// End:0x1AE
					if(__NFUN_119__(MoveTarget, none))
					{
						destdiff = MoveTarget.Location;						
					}
					else
					{
						destdiff = MovePoint;
					}
					destdiff = __NFUN_216__(destdiff, MyPawn.Location);
					destdiff.Z = 0.0000000;
					usecross = __NFUN_220__(pawndiff, destdiff);
					// End:0x216
					if(__NFUN_176__(usecross.Z, float(0)))
					{
						goright = 1.0000000;						
					}
					else
					{
						goright = -1.0000000;
					}
					// End:0x23A
					if(__NFUN_176__(__NFUN_195__(), 0.1000000))
					{
						goright = __NFUN_169__(goright);
					}
					personc = PersonController(otherpawn.Controller);
					// End:0x289
					if(__NFUN_114__(personc, none))
					{
						DangerPawnBump(Other, StateChange);
						// End:0x286
						if(__NFUN_155__(int(StateChange), 1))
						{
							SetupSideStep(goright);
						}						
					}
					else
					{
						// End:0x2C2
						if(__NFUN_281__('WaitOnOtherGuy'))
						{
							DoWaitOnOtherGuy('WaitOnOtherGuy', usecross.Z);
							personc.SetupSideStep(__NFUN_169__(goright));							
						}
						else
						{
							personc.DoWaitOnOtherGuy('WaitOnOtherGuy', usecross.Z);
							SetupSideStep(goright);
						}
					}					
				}
				else
				{
					bPreserveMotionValues = true;
					// End:0x31A
					if(__NFUN_177__(__NFUN_195__(), 0.3000000))
					{
						DoWaitOnOtherGuy('WaitOnOtherGuy', usecross.Z);						
					}
					else
					{
						SetupBackStep(128.0000000, 128.0000000);
					}
				}
				// End:0x358
				if(__NFUN_176__(usecross.Z, float(0)))
				{
					MyPawn.PlayTurnHeadRightAnim(2.0000000, 1.0000000);					
				}
				else
				{
					MyPawn.PlayTurnHeadLeftAnim(2.0000000, 1.0000000);
				}				
			}
			else
			{
				DangerPawnBump(Other);
			}
		}		
	}
	else
	{
		// End:0x39D
		if(__NFUN_119__(StaticMeshActor(Other), none))
		{
			BumpStaticMesh(Other);
		}
	}
	return;
}
