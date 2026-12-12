Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.BulletHitPack.MakeMoreEffects'
simulated function MakeMoreEffects()
{
	local @NULL thesmoke;

	// End:0x29
	if(__NFUN_119__(mysmokeclass, none))
	{
		thesmoke = __NFUN_278__(mysmokeclass, Owner,, Location, Rotation);
	}
	// End:0x90
	if(__NFUN_130__(__NFUN_119__(mysplatclass, none), __NFUN_154__(int(Level.NetMode), int(NM_Standalone))))
	{
		newRot = Rotator(__NFUN_211__(Vector(Rotation)));
		newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
		__NFUN_278__(mysplatclass, Owner,, Location, newRot);
	}
	// End:0xC1
	if(__NFUN_130__(__NFUN_119__(mydirtclass, none), __NFUN_176__(__NFUN_195__(), RandDirt)))
	{
		__NFUN_278__(mydirtclass, Owner,, Location, Rotation);
	}
	// End:0x124
	if(__NFUN_130__(__NFUN_119__(mysparkclass, none), __NFUN_176__(__NFUN_195__(), RandSpark)))
	{
		thesparks = __NFUN_278__(mysparkclass, Owner,, Location, Rotation);
		// End:0x124
		if(__NFUN_176__(__NFUN_195__(), RandSparkSound))
		{
			thesparks.__NFUN_264__(RicHit[__NFUN_167__(2)],,,,, GetRandPitch());
		}
	}
	// End:0x150
	if(__NFUN_176__(__NFUN_195__(), RandSmokeSound))
	{
		thesmoke.__NFUN_264__(WallHit[__NFUN_167__(2)],,,,, GetRandPitch());
	}
	// End:0x1E6
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(Level.Game.bIsSingleplayer)), __NFUN_119__(mytracerclass, none)))
	{
		// End:0x1E6
		if(__NFUN_119__(Owner, none))
		{
			newloc = __NFUN_214__(__NFUN_215__(Location, Owner.Location), float(2));
			__NFUN_278__(mytracerclass, Owner,, newloc, Rotator(__NFUN_216__(Location, Owner.Location)));
		}
	}
	return;
}
