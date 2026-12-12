Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.SceneManager.SceneStarted'
event SceneStarted()
{
	local @NULL P;

	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_168__(string(self), "SceneStarted(): Tag='"), string(Tag)), "' PlayerScriptTag='"), string(PlayerScriptTag)), "' PrecedingScenesPawn="), string(PrecedingScenesPawn)));
	// End:0x8F
	if(__NFUN_129__(Level.Game.bAllowMatineeFastForward))
	{
		bLetPlayerFastForward = false;
	}
	Viewer = none;
	// End:0xB4
	if(__NFUN_154__(int(Affect), int(1)))
	{
		Viewer = AffectedActor;		
	}
	else
	{
		P = Level.ControllerList;
		J0xC8:

		// End:0x273 [Loop If]
		if(__NFUN_119__(P, none))
		{
			// End:0x25C
			if(P.__NFUN_303__('PlayerController'))
			{
				Viewer = P;
				// End:0x10B
				if(__NFUN_119__(PrecedingScenesPawn, none))
				{
					OldPawn = PrecedingScenesPawn;					
				}
				else
				{
					OldPawn = PlayerController(Viewer).Pawn;
				}
				// End:0x1F0
				if(__NFUN_119__(OldPawn, none))
				{
					OldPawn.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
					OldPawn.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
					OldPawn.SetTwistLook(0, 0);
					OldPawn.bDoTorsoTwist = false;
					// End:0x1A8
					if(__NFUN_114__(PrecedingScenesPawn, none))
					{
						PlayerController(Viewer).UnPossess();
					}
					// End:0x1F0
					if(__NFUN_255__(PlayerScriptTag, 'None'))
					{
						// End:0x1D0
						foreach __NFUN_313__(Class'Engine.AIScript', S, PlayerScriptTag)
						{
							// End:0x1D0
							break;							
						}						
						// End:0x1F0
						if(__NFUN_119__(S, none))
						{
							S.TakeOver(OldPawn);
						}
					}
				}
				// End:0x20F
				if(__NFUN_114__(PrecedingScenesPawn, none))
				{
					PlayerController(Viewer).StartInterpolation();
				}
				PlayerController(Viewer).myHUD.bHideHUD = true;
				PlayerController(Viewer).myHUD.bCinematicView = bCinematicView;
				PrecedingScenesPawn = none;
				// [Explicit Break]
				goto J0x273;
			}
			P = P.nextController;
			// [Loop Continue]
			goto J0xC8;
		}
	}
	J0x273:

	Viewer.StartCutscene();
	Viewer.StartInterpolation();
	return;
}
