Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.PawnSpawner.SpecificInits'
function SpecificInits()
{
	local @NULL Spawned;

	checkpawn = FPSPawn(Spawned);
	// End:0x2C7
	if(__NFUN_119__(checkpawn, none))
	{
		checkpawn.InitBySpawner(self);
		// End:0x4A
		if(__NFUN_119__(InitControllerClass, none))
		{
			checkpawn.ControllerClass = InitControllerClass;
		}
		// End:0x2C4
		if(__NFUN_130__(__NFUN_114__(checkpawn.Controller, none), __NFUN_151__(checkpawn.Health, 0)))
		{
			// End:0xA8
			if(__NFUN_119__(checkpawn.ControllerClass, none))
			{
				checkpawn.Controller = __NFUN_278__(checkpawn.ControllerClass);
			}
			// End:0x290
			if(__NFUN_119__(checkpawn.Controller, none))
			{
				checkpawn.Controller.Possess(checkpawn);
				__NFUN_184__(AIController(checkpawn.Controller).Skill, checkpawn.SkillModifier);
				fpscont = FPSController(checkpawn.Controller);
				switch(PawnInitialState)
				{
					// End:0x12D
					case 0:
						// End:0x290
						break;
					// End:0x15F
					case 1:
						checkpawn.PawnInitialState = checkpawn.1;
						fpscont.SetToAttackPlayer(none);
						// End:0x290
						break;
					// End:0x190
					case 2:
						checkpawn.PawnInitialState = checkpawn.2;
						fpscont.SetToPanic();
						// End:0x290
						break;
					// End:0x1C2
					case 3:
						checkpawn.PawnInitialState = checkpawn.3;
						fpscont.SetToBeScaredOfPlayer(none);
						// End:0x290
						break;
					// End:0x1DE
					case 4:
						fpscont.SetToAttackTag(UseTag);
						// End:0x290
						break;
					// End:0x1FA
					case 5:
						fpscont.SetToBeScaredOfTag(UseTag);
						// End:0x290
						break;
					// End:0x22B
					case 6:
						checkpawn.PawnInitialState = checkpawn.12;
						fpscont.SetToTurret();
						// End:0x290
						break;
					// End:0x25C
					case 7:
						checkpawn.PawnInitialState = checkpawn.19;
						fpscont.SetToDead();
						// End:0x290
						break;
					// End:0xFFFF
					default:
						__NFUN_232__(__NFUN_112__(__NFUN_112__(string(self), " ERROR, bad initial pawn state "), string(PawnInitialState)));
						break;
				}
			}
			// End:0x2B5
			if(__NFUN_119__(InitInventoryClass, none))
			{
				thisinv = checkpawn.CreateInventoryByClass(InitInventoryClass);
			}
			checkpawn.CheckForAIScript();
		}		
	}
	else
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " NOT a pawn "), string(Spawned)));
	}
	return;
}
