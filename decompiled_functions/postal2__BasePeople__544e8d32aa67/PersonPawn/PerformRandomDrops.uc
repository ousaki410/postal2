Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.PerformRandomDrops'
function PerformRandomDrops()
{
	local int i;

	PSG = P2GameInfoSingle(Level.Game);
	// End:0x26
	if(__NFUN_114__(PSG, none))
	{
		return;
	}
	// End:0xAB
	if(__NFUN_119__(GuranteedDrop.DropClass, none))
	{
		DropAmount = int(RandRange(GuranteedDrop.DropAmount.Min, GuranteedDrop.DropAmount.Max));
		// End:0x91
		if(__NFUN_151__(GuranteedDrop.DropMesh.Length, 0))
		{
			PickDropMesh = GuranteedDrop.DropMesh[__NFUN_167__(GuranteedDrop.DropMesh.Length)];
		}
		DropItem(GuranteedDrop.DropClass, DropAmount, PickDropMesh);
	}
	// End:0x10F
	if(__NFUN_132__(__NFUN_132__(P2GameInfo(Level.Game).InVeteranMode(), NoRandomDrops), PSG.InClassicMode()))
	{
		// End:0x10D
		if(__NFUN_130__(bForceDualWield, __NFUN_178__(__NFUN_195__(), 0.1500000)))
		{
			DropItem(Class'Inventory.CrackColaPickup', 1);
		}
		return;
	}
	i = 0;
	J0x116:

	// End:0x5CA [Loop If]
	if(__NFUN_150__(i, RandomDrops.Length))
	{
		Drop = RandomDrops[i];
		// End:0x14B
		if(__NFUN_154__(Drop.DropItem.Length, 0))
		{
			// [Explicit Break]
			goto J0x5CA;
		}
		// End:0x15F
		if(__NFUN_177__(__NFUN_195__(), Drop.DropRate))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x1B9
		if(__NFUN_130__(__NFUN_130__(__NFUN_151__(Drop.DropDifficulties.Length, 0), __NFUN_177__(float(Drop.DropDifficulties.Length), PSG.GetGameDifficulty())), __NFUN_129__(Drop.DropDifficulties[int(PSG.GetGameDifficulty())])))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x20F
		if(__NFUN_130__(__NFUN_130__(__NFUN_151__(Drop.DropDays.Length, 0), __NFUN_151__(Drop.DropDays.Length, PSG.GetCurrentDay())), __NFUN_129__(Drop.DropDays[PSG.GetCurrentDay()])))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x23C
		if(__NFUN_130__(PSG.InNightmareMode(), __NFUN_154__(int(Drop.DropInExpertMode), -1)))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x267
		if(__NFUN_130__(__NFUN_129__(PSG.InNightmareMode()), __NFUN_154__(int(Drop.DropInExpertMode), 1)))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x294
		if(__NFUN_130__(PSG.InCustomMode(), __NFUN_154__(int(Drop.DropInCustomMode), -1)))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x2BF
		if(__NFUN_130__(__NFUN_129__(PSG.InCustomMode()), __NFUN_154__(int(Drop.DropInCustomMode), 1)))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x2EC
		if(__NFUN_130__(PSG.InLiebermode(), __NFUN_154__(int(Drop.DropInLieberMode), -1)))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x317
		if(__NFUN_130__(__NFUN_129__(PSG.InLiebermode()), __NFUN_154__(int(Drop.DropInLieberMode), 1)))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x344
		if(__NFUN_130__(PSG.TheyHateMeMode(), __NFUN_154__(int(Drop.DropInHateMeMode), -1)))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x36F
		if(__NFUN_130__(__NFUN_129__(PSG.TheyHateMeMode()), __NFUN_154__(int(Drop.DropInHateMeMode), 1)))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x39C
		if(__NFUN_130__(PSG.InInsanemode(), __NFUN_154__(int(Drop.DropInInsaneMode), -1)))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x3C7
		if(__NFUN_130__(__NFUN_129__(PSG.InInsanemode()), __NFUN_154__(int(Drop.DropInInsaneMode), 1)))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x3F4
		if(__NFUN_130__(PSG.InLudicrousMode(), __NFUN_154__(int(Drop.DropInLudicrousMode), -1)))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x41F
		if(__NFUN_130__(__NFUN_129__(PSG.InLudicrousMode()), __NFUN_154__(int(Drop.DropInLudicrousMode), 1)))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x44C
		if(__NFUN_130__(PSG.VerifySeqTime(), __NFUN_154__(int(Drop.DropInEnhancedMode), -1)))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		// End:0x477
		if(__NFUN_130__(__NFUN_129__(PSG.VerifySeqTime()), __NFUN_154__(int(Drop.DropInEnhancedMode), 1)))
		{
			// [Explicit Continue]
			goto J0x5C0;
		}
		ThrowVelocity = Vector(Rotation);
		ThrowRotation = Rotation;
		ThrowRotation.Yaw = int(__NFUN_171__(__NFUN_195__(), float(65535)));
		__NFUN_229__(ThrowRotation, X, Y, Z);
		ThrowLocation = __NFUN_215__(__NFUN_215__(Location, __NFUN_213__(__NFUN_171__(0.3000000, CollisionRadius), X)), __NFUN_213__(CollisionRadius, Z));
		j = __NFUN_167__(Drop.DropItem.Length);
		PickItemClass = Drop.DropItem[j].DropClass;
		// End:0x569
		if(__NFUN_151__(Drop.DropItem[j].DropMesh.Length, 0))
		{
			PickDropMesh = Drop.DropItem[j].DropMesh[__NFUN_167__(Drop.DropItem[j].DropMesh.Length)];
		}
		DropAmount = int(RandRange(Drop.DropItem[j].DropAmount.Min, Drop.DropItem[j].DropAmount.Max));
		DropItem(PickItemClass, DropAmount, PickDropMesh);
		J0x5C0:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x116;
	}
	J0x5CA:

	return;
}
