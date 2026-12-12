Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RunToTarget.Bump'
event Bump()
{
	local @NULL Other;

	otherpawn = P2Pawn(Other);
	// End:0x20B
	if(__NFUN_119__(otherpawn, none))
	{
		personc = PersonController(otherpawn.Controller);
		// End:0x208
		if(__NFUN_130__(__NFUN_151__(otherpawn.Health, 0), __NFUN_119__(personc, none)))
		{
			pawndiff = __NFUN_216__(Other.Location, MyPawn.Location);
			pawndiff.Z = 0.0000000;
			pawndiff = __NFUN_226__(pawndiff);
			checkrot = Vector(MyPawn.Rotation);
			infrontdot = __NFUN_219__(__NFUN_226__(checkrot), pawndiff);
			// End:0x139
			if(__NFUN_132__(personc.__NFUN_281__('OnePassMove'), __NFUN_130__(personc.__NFUN_281__('LegMotionToTarget'), __NFUN_176__(__NFUN_225__(otherpawn.Velocity), float(50)))))
			{
				// End:0x122
				if(__NFUN_179__(infrontdot, float(0)))
				{
					SetupBackStep(70.0000000, 100.0000000);
				}
				personc.SetupMoveForRunner(MyPawn);				
			}
			else
			{
				// End:0x1A3
				if(__NFUN_132__(__NFUN_132__(__NFUN_119__(personc.Attacker, none), __NFUN_114__(personc.Attacker, MyPawn)), __NFUN_176__(__NFUN_219__(__NFUN_226__(Vector(Other.Rotation)), __NFUN_211__(pawndiff)), float(0))))
				{
					personc.SetupMoveForRunner(MyPawn);					
				}
				else
				{
					personc.SetupBackStep(70.0000000, 100.0000000);
				}
				// End:0x208
				if(__NFUN_179__(infrontdot, float(0)))
				{
					// End:0x1E2
					if(__NFUN_119__(Attacker, none))
					{
						Focus = Attacker;						
					}
					else
					{
						// End:0x1F8
						if(__NFUN_119__(InterestPawn, none))
						{
							Focus = InterestPawn;
						}
					}
					DoWaitOnOtherGuy('WaitOnOtherRunner', 0.0000000);
				}
			}
		}		
	}
	else
	{
		// End:0x226
		if(__NFUN_119__(StaticMeshActor(Other), none))
		{
			BumpStaticMesh(Other);
		}
	}
	return;
}
