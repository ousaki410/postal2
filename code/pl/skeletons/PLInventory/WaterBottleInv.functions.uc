// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.WaterBottleInv.Activated.EatIt

function EatIt()
{
	local bool ReturnValue;

	checkpawn = P2Pawn(Owner);
	bAte = checkpawn.AddHealthPct(__NFUN_172__(HealingPct, float(__NFUN_146__(1, Tainted))), Tainted,,,, true);
	bDrank = DrankWater();
	// End:0x9C
	if(__NFUN_132__(bAte, bDrank))
	{
		TurnOffHints();
		DrankWater();
		checkpawn.Say(checkpawn.myDialog.lGotHealthFood);
		ReduceAmount(1);
		return true;
	}
	return false;
	return;
}

// obj decompile PLInventory.WaterBottleInv.DrankWater

function DrankWater()
{
	local bool ReturnValue;

	// End:0xA7
	if(__NFUN_119__(Pawn(Owner), none))
	{
		Inv = Pawn(Owner).Inventory;
		J0x29:

		// End:0xA7 [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			// End:0x90
			if(__NFUN_119__(UrethraAmmoInv(Inv), none))
			{
				// End:0x90
				if(__NFUN_150__(Ammunition(Inv).AmmoAmount, Ammunition(Inv).MaxAmmo))
				{
					Ammunition(Inv).AddAmmo(UrethraAmmoAdd);
					bDrank = true;
				}
			}
			Inv = Inv.Inventory;
			// [Loop Continue]
			goto J0x29;
		}
	}
	return bDrank;
	return;
}

// obj decompile PLInventory.WaterBottleInv.RateHealingPower

simulated function RateHealingPower()
{
	local float ReturnValue;

	checkpawn = P2Pawn(Owner);
	// End:0x31
	if(__NFUN_119__(checkpawn, none))
	{
		return __NFUN_171__(checkpawn.HealthPctConversion, HealingPct);
	}
	return;
}
