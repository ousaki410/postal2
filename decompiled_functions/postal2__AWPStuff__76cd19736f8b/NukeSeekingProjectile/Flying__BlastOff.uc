Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.NukeSeekingProjectile.Flying.BlastOff'
simulated function BlastOff()
{
	local @NULL Dir;

	Dir = Vector(Rotation);
	__NFUN_223__(Velocity, __NFUN_213__(BlastOffVelMag, Dir));
	Acceleration = __NFUN_213__(ForwardAccelerationMag, Dir);
	// End:0x126
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		// End:0x88
		if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(Level.Game.bIsSingleplayer)))
		{
			useowner = self;			
		}
		else
		{
			useowner = Owner;
		}
		// End:0xF5
		if(__NFUN_114__(STrail, none))
		{
			STrail = __NFUN_278__(Class'AWPStuff.NukeTrail', useowner,, Location);
			// End:0xF5
			if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
			{
				STrail.__NFUN_298__(self);
			}
		}
		// End:0x126
		if(__NFUN_114__(FTrail, none))
		{
			FTrail = __NFUN_278__(Class'FX.RocketFire', useowner,, Location);
			FTrail.__NFUN_298__(self);
		}
	}
	return;
}
