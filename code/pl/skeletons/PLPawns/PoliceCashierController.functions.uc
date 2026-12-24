// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PoliceCashierController.ShootAtAttacker.ActOnPawnLooks

function ActOnPawnLooks()
{
	local @NULL LookAtMe;

	HandleSurrender(LookAtMe, WasOurGuy);
	StateChange = WasOurGuy;
	// End:0x4A
	if(__NFUN_130__(__NFUN_154__(int(WasOurGuy), 0), __NFUN_129__(FriendWithMe(LookAtMe))))
	{
		super.ActOnPawnLooks(LookAtMe, StateChange);
	}
	return;
}

// obj decompile PLPawns.PoliceCashierController.ShootAtAttacker.BodyJuiceSquirtedOnMe

function BodyJuiceSquirtedOnMe()
{
	local @NULL Other;

	// End:0x3A
	if(__NFUN_129__(MyPawn.IsTalking()))
	{
		MyPawn.DisgustedSpitting(MyPawn.myDialog.lGettingPissedOn);
	}
	// End:0x4B
	if(bPuke)
	{
		CheckToPuke(, true);
	}
	// End:0x5D
	if(__NFUN_176__(__NFUN_195__(), 0.0500000))
	{
		CheckWipeFace();
	}
	return;
}

// obj decompile PLPawns.PoliceCashierController.ShootAtAttacker.HandleSurrender

function HandleSurrender()
{
	local @NULL LookAtMe;

	// End:0x11A
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(Attacker), none), __NFUN_114__(Attacker, LookAtMe)), __NFUN_132__(Attacker.ViolentWeaponNotEquipped(), __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Attacker.Weapon, none), Attacker.Weapon.bMeleeWeapon), __NFUN_129__(TooCloseWithWeapon(Attacker, true))), __NFUN_129__(Attacker.Weapon.IsFiring())))))
	{
		// End:0x11A
		if(__NFUN_132__(__NFUN_129__(Attacker.HasPantsDown()), __NFUN_130__(__NFUN_129__(Attacker.Weapon.IsFiring()), __NFUN_132__(__NFUN_154__(firecount, 0), __NFUN_129__(MyPawn.Weapon.bMeleeWeapon)))))
		{
			Enemy = none;
			firecount = 0;
			StateChange = 1;
			GotoStateSave('WatchThreateningPawn');
		}
	}
	return;
}
