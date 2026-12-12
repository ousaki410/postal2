Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.MaybeSpitPowerup'
function MaybeSpitPowerup()
{
	local @NULL Drop;

	// End:0x0E
	if(__NFUN_177__(__NFUN_195__(), SpitPowerupChance))
	{
		return;
	}
	i = 0;
	J0x15:

	// End:0x46 [Loop If]
	if(__NFUN_150__(i, SpitPowerups.Length))
	{
		__NFUN_184__(MaxWeight, SpitPowerups[i].Weight);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x15;
	}
	i = 0;
	J0x4D:

	// End:0x291 [Loop If]
	if(__NFUN_176__(float(i), __NFUN_174__(__NFUN_175__(float(__NFUN_167__(int(SpitPowerupCount.Max))), SpitPowerupCount.Min), float(2))))
	{
		Seed = __NFUN_171__(__NFUN_195__(), MaxWeight);
		CurWeight = 0.0000000;
		j = 0;
		J0x9C:

		// End:0x287 [Loop If]
		if(__NFUN_150__(j, SpitPowerups.Length))
		{
			__NFUN_184__(CurWeight, SpitPowerups[j].Weight);
			// End:0x27D
			if(__NFUN_178__(Seed, CurWeight))
			{
				usecoords = MyPawn.GetBoneCoords('mouf');
				TraceStart = usecoords.Origin;
				userot = MyPawn.GetBoneRotation('mouf', 1);
				UseNormal = Vector(userot);
				__NFUN_223__(TraceStart, __NFUN_212__(UseNormal, __NFUN_171__(SpitPowerupDist, __NFUN_174__(__NFUN_172__(__NFUN_195__(), 4.0000000), float(1)))));
				Drop = __NFUN_278__(SpitPowerups[j].PickupClass,,, TraceStart);
				usevel = __NFUN_212__(UseNormal, SpitPowerupSpeed);
				usevel.Z = SpitPowerupZThrow;
				__NFUN_223__(usevel, __NFUN_212__(__NFUN_252__(), 10.0000000));
				Drop.__NFUN_3970__(2);
				Drop.Velocity = __NFUN_212__(UseNormal, SpitPowerupSpeed);
				// End:0x27A
				if(__NFUN_181__(SpitPowerups[j].AmountToAdd, float(0)))
				{
					// End:0x20E
					if(__NFUN_119__(P2PowerupPickup(Drop), none))
					{
						P2PowerupPickup(Drop).AmountToAdd = SpitPowerups[j].AmountToAdd;
					}
					// End:0x244
					if(__NFUN_119__(P2WeaponPickup(Drop), none))
					{
						P2WeaponPickup(Drop).AmmoGiveCount = int(SpitPowerups[j].AmountToAdd);
					}
					// End:0x27A
					if(__NFUN_119__(Ammo(Drop), none))
					{
						Ammo(Drop).AmmoAmount = int(SpitPowerups[j].AmountToAdd);
					}
				}
				// [Explicit Break]
				goto J0x287;
			}
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x9C;
		}
		J0x287:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x4D;
	}
	return;
}
