Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfo.DiscardInventory'
function DiscardInventory()
{
	local @NULL Other;

	pawncheck = P2Pawn(Other);
	// End:0x1D
	if(__NFUN_114__(pawncheck, none))
	{
		return;
	}
	pawncheck.DropArmorDead();
	speed = __NFUN_225__(pawncheck.Velocity);
	pawncheck.bCanPickupInventory = false;
	Inv = pawncheck.Inventory;
	J0x67:

	// End:0x2D9 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		Next = Inv.Inventory;
		weapcheck = P2Weapon(Inv);
		// End:0x1E9
		if(__NFUN_119__(weapcheck, none))
		{
			// End:0x1CC
			if(__NFUN_130__(weapcheck.bCanThrow, weapcheck.HasAmmo()))
			{
				// End:0xEB
				if(__NFUN_154__(weapcheck.PickupAmmoCount, 0))
				{
					weapcheck.PickupAmmoCount = 1;
				}
				// End:0x173
				if(__NFUN_114__(weapcheck, pawncheck.Weapon))
				{
					// End:0x154
					if(__NFUN_181__(speed, float(0)))
					{
						pawncheck.TossWeapon(__NFUN_212__(__NFUN_226__(__NFUN_215__(__NFUN_214__(pawncheck.Velocity, speed), __NFUN_213__(0.5000000, __NFUN_252__()))), __NFUN_174__(speed, float(280))));						
					}
					else
					{
						pawncheck.TossWeapon(vect(0.0000000, 0.0000000, 0.0000000));
					}					
				}
				else
				{
					throwvel = __NFUN_252__();
					throwvel.Z = 0.5000000;
					throwvel = __NFUN_213__(__NFUN_174__(__NFUN_171__(__NFUN_174__(speed, float(300)), __NFUN_195__()), float(100)), throwvel);
					pawncheck.TossThisInventory(throwvel, weapcheck);
				}				
			}
			else
			{
				// End:0x1E6
				if(__NFUN_119__(weapcheck, none))
				{
					weapcheck.ForceEndFire();
				}
			}			
		}
		else
		{
			powerupcheck = P2PowerupInv(Inv);
			// End:0x292
			if(__NFUN_119__(powerupcheck, none))
			{
				DiscardPowerupStart(checkamount, powerupcheck, pawncheck);
				J0x219:

				// End:0x292 [Loop If]
				if(__NFUN_151__(checkamount, 0))
				{
					throwvel = __NFUN_252__();
					throwvel.Z = 0.4000000;
					throwvel = __NFUN_213__(__NFUN_174__(__NFUN_171__(__NFUN_174__(speed, float(300)), __NFUN_195__()), float(100)), throwvel);
					pawncheck.TossThisInventory(throwvel, powerupcheck);
					DiscardPowerupVerify(checkamount, powerupcheck, pawncheck);
					// [Loop Continue]
					goto J0x219;
				}
			}
		}
		__NFUN_165__(Count);
		// End:0x2AB
		if(__NFUN_151__(Count, 5000))
		{
			// [Explicit Break]
			goto J0x2D9;
		}
		// End:0x2CB
		if(__NFUN_129__(Inv.bDeleteMe))
		{
			Inv.__NFUN_279__();
		}
		Inv = Next;
		// [Loop Continue]
		goto J0x67;
	}
	J0x2D9:

	pawncheck.Inventory = none;
	pawncheck.Weapon = none;
	pawncheck.SelectedItem = none;
	return;
}
