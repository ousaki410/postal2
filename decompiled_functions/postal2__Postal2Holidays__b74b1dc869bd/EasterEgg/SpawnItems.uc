Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterEgg.SpawnItems'
function SpawnItems()
{
	local @NULL Breaker;

	i = 0;
	J0x07:

	// End:0x188 [Loop If]
	if(__NFUN_150__(i, ItemDrops.Length))
	{
		Ammo = Ammunition(Breaker.FindInventoryType(ItemDrops[i].AmmoType));
		// End:0x177
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Ammo, none), __NFUN_176__(float(Ammo.AmmoAmount), __NFUN_171__(float(Ammo.MaxAmmo), ItemDrops[i].AmmoDropThresholdPct))), __NFUN_176__(__NFUN_195__(), ItemDrops[i].AmmoDropChance)))
		{
			DropCount = __NFUN_146__(__NFUN_167__(__NFUN_147__(ItemDrops[i].AmmoDropCount, 1)), 1);
			j = 0;
			J0xC3:

			// End:0x177 [Loop If]
			if(__NFUN_150__(j, DropCount))
			{
				ItemPickup = __NFUN_278__(ItemDrops[i].AmmoPickup);
				// End:0x16D
				if(__NFUN_119__(ItemPickup, none))
				{
					ItemPickup.__NFUN_3970__(2);
					ItemPickup.Velocity.X = __NFUN_175__(__NFUN_171__(__NFUN_195__(), ItemDropVelocity), __NFUN_171__(__NFUN_195__(), ItemDropVelocity));
					ItemPickup.Velocity.Y = __NFUN_175__(__NFUN_171__(__NFUN_195__(), ItemDropVelocity), __NFUN_171__(__NFUN_195__(), ItemDropVelocity));
					ItemPickup.Velocity.Z = ItemDropVelocity;
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0xC3;
			}
		}
		Ammo = none;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	i = 0;
	J0x18F:

	// End:0x2D0 [Loop If]
	if(__NFUN_150__(i, HealthDrops.Length))
	{
		// End:0x2C6
		if(__NFUN_130__(__NFUN_176__(float(Breaker.Health), __NFUN_171__(Breaker.HealthMax, HealthDrops[i].HealthDropThreshold)), __NFUN_176__(__NFUN_195__(), HealthDrops[i].HealthDropChance)))
		{
			ItemPickup = __NFUN_278__(HealthDrops[i].HealthPickup);
			DropCount = __NFUN_146__(__NFUN_167__(__NFUN_147__(HealthDrops[i].HealthDropCount, 1)), 1);
			j = 0;
			J0x22B:

			// End:0x2C6 [Loop If]
			if(__NFUN_150__(j, DropCount))
			{
				// End:0x2BC
				if(__NFUN_119__(ItemPickup, none))
				{
					ItemPickup.__NFUN_3970__(2);
					ItemPickup.Velocity.X = __NFUN_175__(__NFUN_171__(__NFUN_195__(), ItemDropVelocity), __NFUN_171__(__NFUN_195__(), ItemDropVelocity));
					ItemPickup.Velocity.Y = __NFUN_175__(__NFUN_171__(__NFUN_195__(), ItemDropVelocity), __NFUN_171__(__NFUN_195__(), ItemDropVelocity));
					ItemPickup.Velocity.Z = ItemDropVelocity;
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x22B;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x18F;
	}
	return;
}
