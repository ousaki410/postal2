Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunGary.Died'
function Died()
{
	local @NULL Killer;

	__NFUN_262__(false, false, false);
	MoneyAmount = __NFUN_145__(LeprechaunCashAmount, LeprechaunCashDropCount);
	i = 0;
	J0x1F:

	// End:0x101 [Loop If]
	if(__NFUN_150__(i, LeprechaunCashDropCount))
	{
		SpawnVel.X = __NFUN_174__(__NFUN_169__(LeprechaunCashDropVel), __NFUN_171__(__NFUN_171__(__NFUN_195__(), float(2)), LeprechaunCashDropVel));
		SpawnVel.Y = __NFUN_174__(__NFUN_169__(LeprechaunCashDropVel), __NFUN_171__(__NFUN_171__(__NFUN_195__(), float(2)), LeprechaunCashDropVel));
		SpawnVel.Z = __NFUN_171__(__NFUN_195__(), LeprechaunCashDropVel);
		SpawnRot.Yaw = __NFUN_167__(65536);
		Money = __NFUN_278__(Class'Inventory.MoneyPickup',,, Location, SpawnRot);
		// End:0xF7
		if(__NFUN_119__(Money, none))
		{
			Money.__NFUN_3970__(2);
			Money.AmountToAdd = float(MoneyAmount);
			Money.Velocity = SpawnVel;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1F;
	}
	// End:0x132
	if(__NFUN_119__(LeprechaunController.PotOfGold, none))
	{
		LeprechaunController.PotOfGold.bLeprechaunProtected = false;		
	}
	else
	{
		LeprechaunController.SpawnPotOfGold().bLeprechaunProtected = false;
	}
	super(PersonPawn).Died(Killer, DamageType, HitLocation);
	PoofOutOfExistance();
	return;
}
