Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.ProjSpawner.SpecificInits'
function SpecificInits()
{
	local @NULL Spawned;

	// End:0x3E
	if(__NFUN_119__(FPSPawn(Spawned), none))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " Use a pawn spawner instead "), string(Spawned)));
	}
	proj = Projectile(Spawned);
	// End:0x27B
	if(__NFUN_119__(proj, none))
	{
		// End:0x89
		if(__NFUN_119__(SpawnStaticMesh, none))
		{
			proj.SetStaticMesh(SpawnStaticMesh);
			proj.SetDrawType(8);
		}
		// End:0x112
		if(__NFUN_119__(LauncherProjectile(proj), none))
		{
			// End:0xC2
			if(__NFUN_119__(LauncherSeekingProjectileTrad(proj), none))
			{
				LauncherSeekingProjectileTrad(proj).DetermineTarget(Location);
			}
			LauncherProjectile(proj).LifeSpan = FuelTime;
			LauncherProjectile(proj).StartFlyTime = Level.TimeSeconds;
			LauncherProjectile(proj).__NFUN_113__('Flying');
		}
		// End:0x14D
		if(__NFUN_119__(GrenadeProjectile(proj), none))
		{
			GrenadeProjectile(proj).DetonateTime = FuelTime;
			proj.__NFUN_280__(FuelTime, false);
		}
		// End:0x209
		if(__NFUN_119__(P2Projectile(proj), none))
		{
			proj.speed = ExitSpeed;
			proj.Velocity = __NFUN_212__(Vector(Rotation), ExitSpeed);
			__NFUN_223__(proj.Velocity, __NFUN_213__(ExitSpeedRange, __NFUN_252__()));
			proj.Acceleration = SpawnAcceleration;
			P2Projectile(proj).StartSpinMag = StartSpinMag;
			P2Projectile(proj).RandSpin(StartSpinMag);
			P2Projectile(proj).Health = SpawnHealth;			
		}
		else
		{
			proj.Velocity = __NFUN_212__(Vector(Rotation), ExitSpeed);
			__NFUN_223__(proj.Velocity, __NFUN_213__(ExitSpeedRange, __NFUN_252__()));
			proj.Acceleration = SpawnAcceleration;
		}
		// End:0x278
		if(__NFUN_119__(ExitSound, none))
		{
			__NFUN_264__(ExitSound, 1, 1.0000000, false, 512.0000000, 1.0000000);
		}		
	}
	else
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " Don't spawn this "), string(Spawned)), " with a projspawner, it's for projectiles/bombs only"));
	}
	return;
}
