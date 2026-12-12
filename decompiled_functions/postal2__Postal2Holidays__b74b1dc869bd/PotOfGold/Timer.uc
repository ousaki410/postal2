Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.PotOfGold.Timer'
function Timer()
{
	local int i;

	MoneyAmount = __NFUN_145__(PotOfGoldCashAmount, PotOfGoldCashDropCount);
	SpawnLoc = Location;
	__NFUN_184__(SpawnLoc.Z, PotOfGoldCashOffset);
	SpawnVel.X = __NFUN_174__(float(__NFUN_143__(PotOfGoldCashDropVel)), __NFUN_171__(__NFUN_171__(__NFUN_195__(), float(2)), float(PotOfGoldCashDropVel)));
	SpawnVel.Y = __NFUN_174__(float(__NFUN_143__(PotOfGoldCashDropVel)), __NFUN_171__(__NFUN_171__(__NFUN_195__(), float(2)), float(PotOfGoldCashDropVel)));
	SpawnVel.Z = __NFUN_171__(__NFUN_195__(), float(PotOfGoldCashDropVel));
	SpawnRot.Yaw = __NFUN_167__(65536);
	Money = __NFUN_278__(Class'Inventory.MoneyPickup',,, SpawnLoc, SpawnRot);
	// End:0x108
	if(__NFUN_119__(Money, none))
	{
		Money.__NFUN_3970__(2);
		Money.AmountToAdd = float(MoneyAmount);
		Money.Velocity = SpawnVel;
		__NFUN_165__(CashDropCount);
	}
	// End:0x122
	if(__NFUN_154__(CashDropCount, PotOfGoldCashDropCount))
	{
		__NFUN_278__(Class'Postal2Holidays.LeprechaunExplosion');
		__NFUN_279__();
	}
	return;
}
