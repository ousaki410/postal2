// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.FlamethrowerEmitter.AddFireRingLocation

function AddFireRingLocation()
{
	local @NULL FireRingLocation;

	FireRingLocations.Insert(FireRingLocations.Length, 1);
	FireRingLocations[__NFUN_147__(FireRingLocations.Length, 1)] = FireRingLocation;
	return;
}

// obj decompile PLFX.FlamethrowerEmitter.DieOut.BeginState

event BeginState()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x3B [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		Emitters[i].ParticlesPerSecond = 0.0000000;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	AutoDestroy = true;
	FireRingInterval = 0.0000000;
	DamageRate = 0.0000000;
	return;
}

// obj decompile PLFX.FlamethrowerEmitter.EmptyFireRingList

function EmptyFireRingList()
{
	J0x00:
	// End:0x17 [Loop If]
	if(__NFUN_151__(FireRingLocations.Length, 0))
	{
		FireRingLocations.Remove(0, 1);
		// [Loop Continue]
		goto J0x00;
	}
	return;
}

// obj decompile PLFX.FlamethrowerEmitter.IsFlatGround

function IsFlatGround()
{
	local @NULL Normal;

	return __NFUN_179__(Normal.Z, FireRingFlatGround);
	return;
}

// obj decompile PLFX.FlamethrowerEmitter.IsValidFireRingLocation

function IsValidFireRingLocation()
{
	local @NULL FireRingLocation;

	i = 0;
	J0x07:

	// End:0x41 [Loop If]
	if(__NFUN_150__(i, FireRingLocations.Length))
	{
		// End:0x37
		if(__NFUN_178__(__NFUN_225__(__NFUN_216__(FireRingLocation, FireRingLocations[i])), FireRingMinDistance))
		{
			return false;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return true;
	return;
}

// obj decompile PLFX.FlamethrowerEmitter.PostBeginPlay

simulated function PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	__NFUN_280__(FireRingInterval, true);
	return;
}

// obj decompile PLFX.FlamethrowerEmitter.Tick

event Tick()
{
	local float DeltaTime;

	__NFUN_184__(DamageStack, __NFUN_171__(DeltaTime, DamageRate));
	// End:0x134
	if(__NFUN_179__(DamageStack, 1.0000000))
	{
		// End:0x133
		foreach __NFUN_312__(Class'Engine.Actor', Other, Range)
		{
			TargetDir = __NFUN_226__(__NFUN_216__(Other.Location, Location));
			MinAngle = __NFUN_175__(1.0000000, __NFUN_172__(angle, float(180)));
			// End:0x132
			if(__NFUN_179__(__NFUN_219__(TargetDir, Vector(Rotation)), MinAngle))
			{
				// End:0xF2
				if(__NFUN_130__(__NFUN_119__(FPSPawn(Other), none), __NFUN_114__(FPSPawn(Other).MyBodyFire, none)))
				{
					Other.TakeDamage(int(DamageStack), Pawn(Owner), Other.Location, vect(0.0000000, 0.0000000, 0.0000000), FireDamageType);
					// End:0x132
					continue;
				}
				Other.TakeDamage(int(DamageStack), Pawn(Owner), Other.Location, vect(0.0000000, 0.0000000, 0.0000000), ContinuousDamageType);
			}			
		}		
	}
	// End:0x153
	if(__NFUN_177__(DamageStack, 1.0000000))
	{
		DamageStack = __NFUN_173__(DamageStack, float(1));
	}
	return;
}

// obj decompile PLFX.FlamethrowerEmitter.Timer

function Timer()
{
	local @NULL HitLocation;

	StartTrace = Location;
	EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(Vector(Rotation), Range));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, false);
	// End:0xC1
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_119__(FireRingClass, none)), IsFlatGround(HitNormal)))
	{
		FireRingLocation = __NFUN_215__(HitLocation, __NFUN_212__(HitNormal, float(2)));
		// End:0xAB
		if(IsValidFireRingLocation(FireRingLocation))
		{
			FireRing = __NFUN_278__(FireRingClass, Owner,, FireRingLocation);
		}
		// End:0xC1
		if(__NFUN_119__(FireRing, none))
		{
			AddFireRingLocation(FireRingLocation);
		}
	}
	return;
}
