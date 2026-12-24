// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.PLPersistantEmitter.SetDirection

simulated function SetDirection()
{
	local @NULL Dir;

	ParticleDir.X = __NFUN_172__(float(Rotator(Dir).Yaw), 65536.0000000);
	ParticleDir.Y = __NFUN_172__(float(Rotator(Dir).Pitch), 65536.0000000);
	Emitters[0].StartSpinRange.X.Min = ParticleDir.X;
	Emitters[0].StartSpinRange.X.Max = ParticleDir.X;
	Emitters[0].StartSpinRange.Y.Min = ParticleDir.Y;
	Emitters[0].StartSpinRange.Y.Max = ParticleDir.Y;
	return;
}

// obj decompile PLFX.PLPersistantEmitter.SpawnParticle

function SpawnParticle()
{
	local int Index;

	// End:0x2C
	if(__NFUN_130__(__NFUN_130__(__NFUN_151__(Index, 0), __NFUN_150__(Index, Emitters.Length)), __NFUN_151__(Amount, 0)))
	{
		return;
	}
	Emitters[Index].SpawnParticle(Amount);
	return;
}
