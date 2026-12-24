// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.MonsterBitchCollision.Activate

function Activate()
{
	local int Damage;

	DamageDealt = Damage;
	MomentumMag = MomentumHitMag;
	MyDamageType = DamageType;
	HitSound = UseSound;
	// End:0x3D
	if(false)
	{
		Skins[0] = ActiveTexture;
	}
	__NFUN_262__(true, true, true);
	return;
}

// obj decompile PLPawns.MonsterBitchCollision.Bump

event Bump()
{
	local @NULL Other;

	Touch(Other);
	return;
}

// obj decompile PLPawns.MonsterBitchCollision.DeActivate

function DeActivate()
{
	DamageDealt = 0;
	MyDamageType = none;
	// End:0x1F
	if(false)
	{
		Skins[0] = CollisionTexture;
	}
	__NFUN_262__(true, false, false);
	return;
}

// obj decompile PLPawns.MonsterBitchCollision.DoRadiusAttack

function DoRadiusAttack()
{
	local float UseRadius;

	// End:0x0D
	if(__NFUN_154__(DamageDealt, 0))
	{
		return;
	}
	// End:0x191
	foreach __NFUN_312__(Class'Engine.Pawn', P, UseRadius, Location)
	{
		// End:0xF7
		if(bScale)
		{
			Dist = __NFUN_225__(__NFUN_216__(P.Location, Location));
			usedam = __NFUN_171__(float(DamageDealt), __NFUN_172__(__NFUN_175__(UseRadius, Dist), UseRadius));
			Dir = __NFUN_216__(P.Location, MyPawn.Location);
			UseMom = __NFUN_213__(MomentumMag, Dir);
			UseMom = __NFUN_212__(UseMom, __NFUN_172__(__NFUN_175__(UseRadius, Dist), UseRadius));
			MyPawn.DamageThisActor(P, int(usedam), MyPawn, Location, UseMom, MyDamageType);
			// End:0x190
			continue;
		}
		Dist = __NFUN_225__(__NFUN_216__(P.Location, Location));
		Dir = __NFUN_226__(__NFUN_216__(P.Location, MyPawn.Location));
		UseMom = __NFUN_213__(MomentumMag, Dir);
		UseMom.Z = __NFUN_186__(UseMom.Z);
		MyPawn.DamageThisActor(P, DamageDealt, MyPawn, Location, UseMom, MyDamageType);		
	}	
	return;
}

// obj decompile PLPawns.MonsterBitchCollision.PostBeginPlay

event PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	// End:0x1A
	if(false)
	{
		Skins[0] = CollisionTexture;		
	}
	else
	{
		Skins[0] = InvisiTexture;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchCollision.TakeDamage

event TakeDamage()
{
	local int Damage;

	// End:0x3E
	if(__NFUN_119__(MyPawn, none))
	{
		MyPawn.TakeDamage(int(__NFUN_171__(float(Damage), DamageMult)), EventInstigator, HitLocation, Momentum, DamageType);
	}
	return;
}

// obj decompile PLPawns.MonsterBitchCollision.Touch

singular event Touch()
{
	local @NULL Other;

	// End:0x1E9
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_129__(Other.bDeleteMe)), __NFUN_119__(MyPawn, none)), __NFUN_114__(MonsterBitchCollision(Other), none)), __NFUN_119__(Other, MyPawn)), __NFUN_114__(MonsterBitchGaryHeadOrbit(Other), none)))
	{
		// End:0xB4
		if(__NFUN_130__(__NFUN_119__(Projectile(Other), none), __NFUN_119__(Other.Owner, MyPawn)))
		{
			Projectile(Other).ProcessTouch(MyPawn, Other.Location);
		}
		// End:0x136
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(MyDamageType, MyPawn.InhaleEventDamageType), __NFUN_119__(Pawn(Other), none)), __NFUN_119__(Pawn(Other).Controller, none)), __NFUN_119__(PlayerController(Pawn(Other).Controller), none)))
		{
			TriggerEvent(MyPawn.InhaleDudeEvent, self, MyPawn);			
		}
		else
		{
			// End:0x1E9
			if(__NFUN_151__(DamageDealt, 0))
			{
				Dir = __NFUN_226__(__NFUN_216__(Other.Location, MyPawn.Location));
				Momentum = __NFUN_213__(MomentumMag, Dir);
				Momentum.Z = __NFUN_186__(Momentum.Z);
				MyPawn.DamageThisActor(Other, DamageDealt, MyPawn, Location, Momentum, MyDamageType);
				__NFUN_264__(HitSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
				__NFUN_262__(true, false, false);
			}
		}
	}
	// End:0x217
	if(__NFUN_119__(MyPawn, none))
	{
		MyPawn.Touch(Other);
		MyPawn.StopBlockingPlayers();
	}
	return;
}

// obj decompile PLPawns.MonsterBitchCollision.dlog

function dlog()
{
	local string S;

	// End:0x3A
	if(false)
	{
		// End:0x28
		if(__NFUN_255__(Tag, 'None'))
		{
			__NFUN_231__(S, Tag, bTimestamp);			
		}
		else
		{
			__NFUN_231__(S, 'MonsterBitchDebug', bTimestamp);
		}
	}
	return;
}
