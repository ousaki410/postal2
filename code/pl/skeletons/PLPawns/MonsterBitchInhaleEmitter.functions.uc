// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.MonsterBitchInhaleEmitter.DieOut.BeginState

event BeginState()
{
	local int i;

	__NFUN_280__(0.0000000, false);
	i = 0;
	J0x10:

	// End:0x5B [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		Emitters[i].ParticlesPerSecond = 0.0000000;
		Emitters[i].RespawnDeadParticles = false;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x10;
	}
	AutoDestroy = true;
	return;
}

// obj decompile PLPawns.MonsterBitchInhaleEmitter.PostBeginPlay

event PostBeginPlay()
{
	__NFUN_280__(0.5000000, true);
	super(Actor).PostBeginPlay();
	return;
}

// obj decompile PLPawns.MonsterBitchInhaleEmitter.Timer

event Timer()
{
	local float MinAngle;

	// End:0x0D
	if(__NFUN_114__(MyBitch, none))
	{
		return;
	}
	i = 0;
	Other = MyBitch.GetSnaggedActor(i);
	J0x2E:

	// End:0xB9 [Loop If]
	if(__NFUN_119__(Other, none))
	{
		TargetDir = __NFUN_226__(__NFUN_216__(Other.Location, Location));
		MinAngle = __NFUN_175__(1.0000000, __NFUN_172__(angle, float(180)));
		// End:0x9A
		if(__NFUN_176__(__NFUN_219__(TargetDir, Vector(Rotation)), MinAngle))
		{
			MyBitch.LostSnaggedActor(Other);
		}
		Other = MyBitch.GetSnaggedActor(__NFUN_163__(i));
		// [Loop Continue]
		goto J0x2E;
	}
	// End:0x130
	foreach __NFUN_312__(Class'Engine.Actor', Other, Range)
	{
		TargetDir = __NFUN_226__(__NFUN_216__(Other.Location, Location));
		MinAngle = __NFUN_175__(1.0000000, __NFUN_172__(angle, float(180)));
		// End:0x12F
		if(__NFUN_179__(__NFUN_219__(TargetDir, Vector(Rotation)), MinAngle))
		{
			MyBitch.SnagThisActor(Other);
		}		
	}	
	return;
}
