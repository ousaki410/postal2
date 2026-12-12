Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherSeekingProjectile.RocketBounceRecoil'
simulated function RocketBounceRecoil()
{
	local @NULL HitNormal;

	// End:0x19
	if(__NFUN_119__(SeekingTarget, none))
	{
		usedamp = VelDampen;		
	}
	else
	{
		usedamp = 1.0000000;
	}
	Velocity = __NFUN_213__(usedamp, __NFUN_216__(Velocity, __NFUN_212__(__NFUN_213__(float(2), HitNormal), __NFUN_219__(Velocity, HitNormal))));
	// End:0x6C
	if(__NFUN_176__(HitNormal.Z, -0.7000000))
	{
		__NFUN_165__(WallBounceCount);
	}
	// End:0x94
	if(__NFUN_153__(WallBounceCount, 4))
	{
		WallBounceCount = 0;
		__NFUN_184__(Velocity.Z, __NFUN_171__(__NFUN_195__(), JumpstartMag));
	}
	// End:0xEC
	if(__NFUN_129__(bNeedsToThink))
	{
		bNeedsToThink = true;
		LastBounceTime = Level.TimeSeconds;
		// End:0xEC
		if(__NFUN_130__(__NFUN_119__(Pawn(SeekingTarget), none), __NFUN_152__(Pawn(SeekingTarget).Health, 0)))
		{
			ClearSeekingTarget();
		}
	}
	__NFUN_223__(Velocity, __NFUN_213__(__NFUN_172__(MinSpeedForBounce, float(2)), __NFUN_252__()));
	// End:0x13E
	if(__NFUN_176__(__NFUN_225__(Velocity), MinSpeedForBounce))
	{
		Velocity = __NFUN_213__(MinSpeedForBounce, __NFUN_226__(Velocity));
		__NFUN_223__(Velocity, __NFUN_213__(__NFUN_171__(__NFUN_195__(), MinSpeedForBounce), HitNormal));
	}
	SoundSource.__NFUN_264__(RocketBounce,,,, 80.0000000, GetRandPitch());
	return;
}
