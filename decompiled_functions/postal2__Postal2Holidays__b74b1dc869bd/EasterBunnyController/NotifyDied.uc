Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.NotifyDied'
function NotifyDied()
{
	local int i;

	// End:0x2B
	if(bIsClone)
	{
		// End:0x23
		if(__NFUN_119__(Original, none))
		{
			Original.NotifyCloneDied();
		}
		ClonePoof();
		return;
	}
	PoofAllClones();
	i = 0;
	J0x38:

	// End:0x197 [Loop If]
	if(__NFUN_150__(i, KnockoutItemDrops.Length))
	{
		j = 0;
		J0x4F:

		// End:0x18D [Loop If]
		if(__NFUN_150__(j, KnockoutItemDrops[i].ItemDropCount))
		{
			ItemLoc = Pawn.Location;
			__NFUN_184__(ItemLoc.X, __NFUN_175__(__NFUN_171__(__NFUN_195__(), KnockoutItemDropRange), __NFUN_171__(__NFUN_195__(), KnockoutItemDropRange)));
			__NFUN_184__(ItemLoc.Y, __NFUN_175__(__NFUN_171__(__NFUN_195__(), KnockoutItemDropRange), __NFUN_171__(__NFUN_195__(), KnockoutItemDropRange)));
			__NFUN_184__(ItemLoc.Z, __NFUN_175__(__NFUN_171__(__NFUN_195__(), KnockoutItemDropRange), __NFUN_171__(__NFUN_195__(), KnockoutItemDropRange)));
			ItemPickup = __NFUN_278__(KnockoutItemDrops[i].ItemPickup,,, ItemLoc);
			// End:0x183
			if(__NFUN_119__(ItemPickup, none))
			{
				ItemPickup.__NFUN_3970__(2);
				ItemPickup.Velocity.X = __NFUN_175__(__NFUN_171__(__NFUN_195__(), KnockoutItemDropVelocity), __NFUN_171__(__NFUN_195__(), KnockoutItemDropVelocity));
				ItemPickup.Velocity.Y = __NFUN_175__(__NFUN_171__(__NFUN_195__(), KnockoutItemDropVelocity), __NFUN_171__(__NFUN_195__(), KnockoutItemDropVelocity));
				ItemPickup.Velocity.Z = __NFUN_171__(__NFUN_195__(), KnockoutItemDropVelocity);
			}
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x4F;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x38;
	}
	// End:0x1C9
	if(__NFUN_155__(FightSongHandle, 0))
	{
		FPSGameInfo(Level.Game).StopMusicExt(FightSongHandle, FightSongFadeOutTime);
	}
	TriggerEvent(EasterBunny.KnockoutTriggerEvent, self, Pawn);
	// End:0x225
	if(__NFUN_132__(__NFUN_155__(int(PostalDude.Physics), int(1)), __NFUN_155__(int(PostalDude.Physics), int(2))))
	{
		PostalDude.__NFUN_3970__(2);
	}
	return;
}
