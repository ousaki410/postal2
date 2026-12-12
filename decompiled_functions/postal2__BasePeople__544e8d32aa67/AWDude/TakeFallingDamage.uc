Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWDude.TakeFallingDamage'
function TakeFallingDamage()
{
	local float Shake;

	UseMaxFallSpeed = MaxFallSpeed;
	// End:0x52
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()))
	{
		__NFUN_182__(UseMaxFallSpeed, 2.0000000);
	}
	// End:0xA1
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Base, none), __NFUN_114__(LevelInfo(Base), none)), __NFUN_155__(int(Base.SurfaceType), int(0))))
	{
		UseST = Base.SurfaceType;		
	}
	else
	{
		TraceStart = Location;
		TraceEnd = __NFUN_216__(TraceStart, __NFUN_212__(vect(0.0000000, 0.0000000, 2.0000000), CollisionHeight));
		HitActor = __NFUN_277__(HitLocation, HitNormal, TraceEnd, TraceStart,,, OutMaterial);
		// End:0x110
		if(__NFUN_119__(OutMaterial, none))
		{
			UseST = OutMaterial.SurfaceType;
		}
	}
	i = 0;
	J0x117:

	// End:0x17E [Loop If]
	if(__NFUN_150__(i, SurfaceTypeTensions.Length))
	{
		// End:0x174
		if(__NFUN_154__(int(SurfaceTypeTensions[i].SurfaceType), int(UseST)))
		{
			// End:0x174
			if(__NFUN_181__(SurfaceTypeTensions[i].MaxFallMult, float(0)))
			{
				__NFUN_182__(UseMaxFallSpeed, SurfaceTypeTensions[i].MaxFallMult);
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x117;
	}
	// End:0x32F
	if(__NFUN_176__(Velocity.Z, __NFUN_171__(-0.5000000, UseMaxFallSpeed)))
	{
		__NFUN_512__(__NFUN_244__(2.0000000, __NFUN_172__(__NFUN_171__(-0.5000000, Velocity.Z), __NFUN_245__(JumpZ, 150.0000000))));
		// End:0x28D
		if(__NFUN_176__(Velocity.Z, __NFUN_171__(float(-1), UseMaxFallSpeed)))
		{
			// End:0x28D
			if(__NFUN_154__(int(Role), int(ROLE_Authority)))
			{
				DamageAmount = __NFUN_172__(__NFUN_171__(-100.0000000, __NFUN_174__(Velocity.Z, UseMaxFallSpeed)), UseMaxFallSpeed);
				// End:0x268
				if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()))
				{
					DamageAmount = __NFUN_244__(__NFUN_171__(HealthMax, 0.0500000), DamageAmount);
				}
				TakeDamage(int(DamageAmount), none, Location, vect(0.0000000, 0.0000000, 0.0000000), Class'Engine.fell');
			}
		}
		// End:0x32F
		if(__NFUN_119__(Controller, none))
		{
			Shake = __NFUN_244__(1.0000000, __NFUN_172__(__NFUN_171__(-1.0000000, Velocity.Z), UseMaxFallSpeed));
			Controller.ShakeView(__NFUN_213__(Shake, vect(30.0000000, 0.0000000, 0.0000000)), __NFUN_213__(float(120000), vect(1.0000000, 0.0000000, 0.0000000)), __NFUN_174__(0.1500000, __NFUN_171__(0.0050000, Shake)), __NFUN_213__(Shake, vect(0.0000000, 0.0000000, 0.0300000)), vect(1.0000000, 1.0000000, 1.0000000), 0.2000000);
		}
	}
	return;
}
