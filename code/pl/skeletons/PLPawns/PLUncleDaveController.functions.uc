// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLUncleDaveController.IsInAttackRange

function IsInAttackRange()
{
	local bool ReturnValue;

	// End:0x48
	if(__NFUN_119__(AttackTarget, none))
	{
		return __NFUN_132__(__NFUN_178__(__NFUN_225__(__NFUN_216__(AttackTarget.Location, Pawn.Location)), AttackRange), __NFUN_154__(int(CurrentCommand), int(2)));		
	}
	else
	{
		return false;
	}
	return;
}

// obj decompile PLPawns.PLUncleDaveController.Possess

function Possess()
{
	local @NULL aPawn;

	super.Possess(aPawn);
	P2MoCapPawn(aPawn).AddDefaultInventory();
	CheckPartnerInventory();
	SwitchToHands();
	return;
}

// obj decompile PLPawns.PLUncleDaveController.SetAttackTarget

function SetAttackTarget()
{
	local @NULL Other;

	// End:0x79
	if(IsValidTarget(Other))
	{
		AttackTarget = Other;
		AttackRange = GetAttackRange(Other);
		EquipWeapon();
		// End:0x79
		if(__NFUN_129__(__NFUN_281__('MoveToHoldPosition')))
		{
			// End:0x62
			if(__NFUN_132__(IsInAttackRange(), __NFUN_154__(int(CurrentCommand), int(2))))
			{
				__NFUN_113__('AttackingTarget');				
			}
			else
			{
				// End:0x79
				if(__NFUN_155__(int(CurrentCommand), int(2)))
				{
					__NFUN_113__('MoveToAttackTarget');
				}
			}
		}
	}
	return;
}
