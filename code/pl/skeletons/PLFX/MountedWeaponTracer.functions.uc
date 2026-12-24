// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.MountedWeaponTracer.PostBeginPlay

simulated function PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	return;
}

// obj decompile PLFX.MountedWeaponTracer.SetDirection

simulated function SetDirection()
{
	local @NULL Dir;

	super.SetDirection(Dir, Dist);
	// End:0x72
	if(bNPCMountedWeaponUser)
	{
		Emitters[0].LifetimeRange.Min = __NFUN_172__(Dist, NPCTracerSpeed);
		Emitters[0].LifetimeRange.Max = __NFUN_172__(Dist, NPCTracerSpeed);
		ParticleVelocity = __NFUN_212__(Dir, NPCTracerSpeed);		
	}
	else
	{
		Emitters[0].LifetimeRange.Min = __NFUN_172__(Dist, TracerSpeed);
		Emitters[0].LifetimeRange.Max = __NFUN_172__(Dist, TracerSpeed);
		ParticleVelocity = __NFUN_212__(Dir, TracerSpeed);
	}
	Emitters[0].StartVelocityRange.X.Min = ParticleVelocity.X;
	Emitters[0].StartVelocityRange.X.Max = ParticleVelocity.X;
	Emitters[0].StartVelocityRange.Y.Min = ParticleVelocity.Y;
	Emitters[0].StartVelocityRange.Y.Max = ParticleVelocity.Y;
	Emitters[0].StartVelocityRange.Z.Min = ParticleVelocity.Z;
	Emitters[0].StartVelocityRange.Z.Max = ParticleVelocity.Z;
	return;
}

// obj decompile PLFX.MountedWeaponTracer.SpawnParticle

function SpawnParticle()
{
	local int Index;

	__NFUN_165__(SpawnCount);
	// End:0x3B
	if(__NFUN_132__(__NFUN_154__(SpawnCount, TracerFrequency), __NFUN_150__(TracerFrequency, 2)))
	{
		SpawnCount = 0;
		super.SpawnParticle(Index, Amount);
	}
	return;
}
