Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.InterestPoint.PerformActions'
function PerformActions()
{
	local @NULL personc;

	MyInterest = FindInterestActor(personc);
	// End:0x6A
	if(__NFUN_130__(__NFUN_154__(int(ActionType), int(13)), __NFUN_255__(CustomAnims.CollidingStaticMeshTag, 'None')))
	{
		// End:0x69
		foreach __NFUN_304__(Class'Engine.Actor', A, CustomAnims.CollidingStaticMeshTag)
		{
			A.__NFUN_262__(false, false, false);			
		}		
	}
	// End:0x15A
	if(__NFUN_255__(StandHereTag, 'None'))
	{
		// End:0x92
		foreach __NFUN_304__(Class'Engine.Actor', A, StandHereTag)
		{
			// End:0x92
			break;			
		}		
		// End:0x15A
		if(__NFUN_119__(A, none))
		{
			__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__("attempting to move", string(personc.MyPawn)), "from"), string(personc.MyPawn.Location)), "to"), string(A.Location)));
			personc.MyPawn.__NFUN_267__(__NFUN_215__(A.Location, StandHereOffset), true);
			__NFUN_231__(__NFUN_168__("location is now", string(personc.MyPawn.Location)));
		}
	}
	personc.MyPawn.TempBolton.Bone = Bolton.Bone;
	personc.MyPawn.TempBolton.Mesh = Bolton.Mesh;
	personc.MyPawn.TempBolton.StaticMesh = Bolton.StaticMesh;
	personc.MyPawn.TempBolton.Skin = Bolton.Skin;
	personc.MyPawn.TempBolton.bCanDrop = true;
	personc.MyPawn.TempBolton.bAttachToHead = Bolton.bAttachToHead;
	personc.MyPawn.TempBolton.DrawScale = Bolton.DrawScale;
	switch(ActionType)
	{
		// End:0x2D3
		case 0:
			// End:0x2D0
			if(__NFUN_119__(personc, none))
			{
				personc.InterestPawn = none;
				personc.Attacker = none;
				personc.CurrentFloat = GetWaitTime();
				SetupPersonReturnState(personc);
				personc.GotoStateSave('StareAtSomething');
			}
			// End:0x9A2
			break;
		// End:0x34E
		case 1:
			// End:0x34B
			if(__NFUN_119__(personc, none))
			{
				personc.Focus = MyInterest;
				personc.InterestPawn = none;
				personc.Attacker = none;
				personc.CurrentFloat = GetWaitTime();
				SetupPersonReturnState(personc);
				personc.GotoStateSave('StareAtSomething');
			}
			// End:0x9A2
			break;
		// End:0x3B4
		case 2:
			// End:0x3B1
			if(__NFUN_119__(personc, none))
			{
				personc.Focus = MyInterest;
				personc.InterestPawn = none;
				personc.Attacker = none;
				SetupPersonReturnState(personc);
				personc.GotoStateSave('LaughAtSomething');
			}
			// End:0x9A2
			break;
		// End:0x41A
		case 3:
			// End:0x417
			if(__NFUN_119__(personc, none))
			{
				personc.Focus = MyInterest;
				personc.InterestPawn = none;
				personc.Attacker = none;
				SetupPersonReturnState(personc);
				personc.GotoStateSave('ClapAtSomething');
			}
			// End:0x9A2
			break;
		// End:0x495
		case 4:
			// End:0x492
			if(__NFUN_119__(personc, none))
			{
				personc.Focus = MyInterest;
				personc.InterestPawn = none;
				personc.Attacker = none;
				personc.CurrentFloat = GetWaitTime();
				SetupPersonReturnState(personc);
				personc.GotoStateSave('SmokeHere');
			}
			// End:0x9A2
			break;
		// End:0x4F5
		case 5:
			// End:0x4F2
			if(__NFUN_130__(__NFUN_119__(personc, none), __NFUN_119__(MyInterest, personc.MyPawn)))
			{
				personc.Focus = MyInterest;
				SetupPersonReturnState(personc);
				personc.GotoStateSave('AccostFocus');
			}
			// End:0x9A2
			break;
		// End:0x59D
		case 6:
			personc = PersonController(Pawn(MyInterest).Controller);
			// End:0x59A
			if(__NFUN_130__(__NFUN_119__(personc, none), __NFUN_119__(Other, personc.MyPawn)))
			{
				AllowFlow = 0;
				personc.PerformInterestAction(self, AllowFlow);
				// End:0x59A
				if(__NFUN_154__(int(AllowFlow), 1))
				{
					personc.Focus = Other;
					SetupPersonReturnState(personc);
					personc.GotoStateSave('AccostFocus');
				}
			}
			// End:0x9A2
			break;
		// End:0x614
		case 7:
			// End:0x611
			if(__NFUN_119__(personc, none))
			{
				personc.Focus = MyInterest;
				personc.InterestPawn = none;
				personc.Attacker = none;
				personc.CurrentFloat = GetWaitTime();
				SetupPersonReturnState(personc);
				personc.__NFUN_113__('DoPukingInterestPoint');
			}
			// End:0x9A2
			break;
		// End:0x68B
		case 8:
			// End:0x688
			if(__NFUN_119__(personc, none))
			{
				personc.Focus = none;
				personc.InterestPawn = none;
				personc.Attacker = none;
				personc.CurrentFloat = GetWaitTime();
				SetupPersonReturnState(personc);
				personc.GotoStateSave('DanceHereInterestPoint');
			}
			// End:0x9A2
			break;
		// End:0x706
		case 9:
			// End:0x703
			if(__NFUN_119__(personc, none))
			{
				personc.Focus = MyInterest;
				personc.InterestPawn = none;
				personc.Attacker = none;
				personc.CurrentFloat = GetWaitTime();
				SetupPersonReturnState(personc);
				personc.GotoStateSave('PlayArcadeGameInterestPoint');
			}
			// End:0x9A2
			break;
		// End:0x781
		case 10:
			// End:0x77E
			if(__NFUN_119__(personc, none))
			{
				personc.Focus = MyInterest;
				personc.InterestPawn = none;
				personc.Attacker = none;
				personc.CurrentFloat = GetWaitTime();
				SetupPersonReturnState(personc);
				personc.GotoStateSave('KeyboardTypeInterestPoint');
			}
			// End:0x9A2
			break;
		// End:0x819
		case 11:
			// End:0x816
			if(__NFUN_119__(personc, none))
			{
				personc.Focus = MyInterest;
				personc.InterestPawn = none;
				personc.Attacker = none;
				personc.CurrentFloat = GetWaitTime();
				SetupPersonReturnState(personc);
				personc.MyPawn.GuitarMusicTag = GuitarMusicTag;
				personc.GotoStateSave('PlayGuitarInterest');
			}
			// End:0x9A2
			break;
		// End:0x8B1
		case 12:
			// End:0x8AE
			if(__NFUN_119__(personc, none))
			{
				personc.Focus = MyInterest;
				personc.InterestPawn = none;
				personc.Attacker = none;
				personc.CurrentFloat = GetWaitTime();
				SetupPersonReturnState(personc);
				personc.MyPawn.GuitarMusicTag = GuitarMusicTag;
				personc.GotoStateSave('TakeALeak');
			}
			// End:0x9A2
			break;
		// End:0x966
		case 13:
			// End:0x963
			if(__NFUN_119__(personc, none))
			{
				personc.Focus = MyInterest;
				personc.InterestPawn = none;
				personc.Attacker = none;
				personc.CurrentFloat = GetWaitTime();
				SetupPersonReturnState(personc);
				personc.MyPawn.GuitarMusicTag = GuitarMusicTag;
				personc.MyPawn.CopyAnimActionFrom(CustomAnims);
				personc.GotoStateSave('PlayCustomInterest');
			}
			// End:0x9A2
			break;
		// End:0xFFFF
		default:
			__NFUN_231__(__NFUN_168__(string(self), "ERROR: InterestPoint Action type not implemented"));
			break;
	}
	return;
}
