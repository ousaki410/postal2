Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CatchOnFire'
function CatchOnFire()
{
	local @NULL Doer;

	// End:0xB3
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_281__('InvestigateDesiredThing'), Focus.__NFUN_303__('DonutPickup')), Doer.Weapon.__NFUN_303__('MatchesWeapon')), __NFUN_119__(PlayerController(Doer.Controller), none)))
	{
		// End:0xB3
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			PlayerController(Doer.Controller).GetEntryLevel().EvaluateAchievement(PlayerController(Doer.Controller), 'RevengeForTrayvon');
		}
	}
	// End:0x1FE
	if(__NFUN_114__(MyPawn.MyBodyFire, none))
	{
		// End:0xE1
		if(__NFUN_119__(Doer, Pawn))
		{
			SetAttacker(Doer);
		}
		MyPawn.SetOnFire(Doer, bIsNapalm);
		ScreamState = 0;
		// End:0x132
		if(__NFUN_180__(MyPawn.TakesOnFireDamage, 1.0000000))
		{
			ThrowWeapon();
			TryToScream(true);
			__NFUN_113__('ImOnFire');			
		}
		else
		{
			SwitchToHands();
			TryToScream(true);
			// End:0x199
			foreach __NFUN_321__(Class'Engine.PathNode', pickme, 2048.0000000, MyPawn.Location)
			{
				// End:0x198
				if(__NFUN_130__(__NFUN_130__(__NFUN_178__(__NFUN_195__(), 0.5000000), __NFUN_119__(pickme, none)), __NFUN_119__(pickme, MyPawn.Anchor)))
				{
					// End:0x199
					break;
				}				
			}			
			// End:0x1BE
			if(__NFUN_119__(pickme, none))
			{
				SetEndGoal(pickme, __NFUN_171__(2.0000000, float(70)));				
			}
			else
			{
				SetEndGoal(Attacker, __NFUN_171__(float(__NFUN_146__(__NFUN_167__(4), 3)), float(70)));
			}
			SetNextState('PatOutFire');
			// End:0x1F7
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			__NFUN_113__('RunOnFire');
		}
	}
	return;
}
