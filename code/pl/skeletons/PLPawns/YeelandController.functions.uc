// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.YeelandController.DangerPawnBump

function DangerPawnBump()
{
	local @NULL Other;

	// End:0x12
	if(__NFUN_114__(Attacker, none))
	{
		Attacker = none;
	}
	ppawn = P2Pawn(Other);
	// End:0x46
	if(__NFUN_119__(ppawn, none))
	{
		pcont = PersonController(ppawn.Controller);
	}
	// End:0x103
	if(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_132__(__NFUN_114__(FPSPawn(Other), Attacker), FriendIsEnemyTarget(P2Pawn(Other)))))
	{
		DangerPos = Other.Location;
		// End:0xA3
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		InterestPawn = Attacker;
		// End:0xCE
		if(MyPawn.bHasViolentWeapon)
		{
			SetNextState('AssessAttacker');			
		}
		else
		{
			// End:0xE5
			if(PickScreamingStill())
			{
				SetNextState('ScreamingStill');				
			}
			else
			{
				SetNextState('FleeFromAttacker');
			}
		}
		GotoStateSave('ConfusedByDanger');
		StateChange = 1;
	}
	// End:0x1A0
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(Attacker, none), __NFUN_119__(pcont, none)), __NFUN_119__(pcont.Attacker, none)))
	{
		DangerPos = Other.Location;
		// End:0x164
		if(__NFUN_176__(__NFUN_195__(), 0.5000000))
		{
			SetupBackStep(128.0000000, 128.0000000);			
		}
		else
		{
			// End:0x177
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			InterestPawn = ppawn;
			SetNextState('WatchThreateningPawn');
			GotoStateSave('ConfusedByDanger');
		}
		StateChange = 1;
	}
	// End:0x1E1
	if(__NFUN_119__(ppawn, none))
	{
		// End:0x1E1
		if(__NFUN_177__(__NFUN_225__(ppawn.Velocity), __NFUN_171__(0.9000000, ppawn.GroundSpeed)))
		{
			InterestIsAnnoyingUs(ppawn, true);
		}
	}
	return;
}

// obj decompile PLPawns.YeelandController.SetupDudeCustomer

function SetupDudeCustomer()
{
	local @NULL aPlayer;

	aPlayer = P2Player(InterestPawn.Controller);
	// End:0x88
	if(__NFUN_119__(aPlayer, none))
	{
		CustomerPawn = P2MoCapPawn(InterestPawn);
		aPlayer.InterestPawn = MyPawn;
		aPlayer.bDealingWithCashier = true;
		aPlayer.SwitchToThisPowerup(int(default.InterestInventoryClass.default.InventoryGroup), int(default.InterestInventoryClass.default.GroupOffset));
	}
	return;
}

// obj decompile PLPawns.YeelandController.TakePaymentFromDude.FinishTransaction

function FinishTransaction()
{
	return;
}
