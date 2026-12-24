// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLBase.u

// obj decompile PLBase.PLPointsKActorExplodable.BlowThisUp

function BlowThisUp()
{
	local @NULL HitLocation;

	// End:0x0B
	if(bBlownUp)
	{
		return;
	}
	// End:0x2E
	if(__NFUN_119__(CounterTrigger, none))
	{
		__NFUN_161__(CounterTrigger.UseTimes, __NFUN_147__(Points, 1));
	}
	TriggerEvent(DestroyedEvent, self, Instigator);
	super.BlowThisUp(HitLocation, Momentum);
	// End:0xA0
	if(__NFUN_119__(ExtraExplosionEffect, none))
	{
		Asplosion = __NFUN_278__(ExtraExplosionEffect,,, Location, Rotation);
		// End:0xA0
		if(__NFUN_119__(Asplosion, none))
		{
			Asplosion.Instigator = Instigator;
			Asplosion.__NFUN_298__(self);
		}
	}
	i = 0;
	J0xA7:

	// End:0xE9 [Loop If]
	if(__NFUN_150__(i, DamageSkins.Length))
	{
		// End:0xDF
		if(__NFUN_119__(DamageSkins[i], none))
		{
			Skins[i] = DamageSkins[i];
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xA7;
	}
	return;
}

// obj decompile PLBase.PLPointsKActorExplodable.PostBeginPlay

simulated function PostBeginPlay()
{
	super(KActor).PostBeginPlay();
	// End:0x2A
	foreach __NFUN_313__(Class'GameTypes.AWTrigger', CounterTrigger, Event)
	{
		// End:0x29
		if(__NFUN_119__(CounterTrigger, none))
		{
			// End:0x2A
			break;
		}		
	}	
	// End:0x59
	if(__NFUN_114__(CounterTrigger, none))
	{
		__NFUN_231__("ERROR: Unable to find AWTrigger");
	}
	// End:0x6E
	if(__NFUN_177__(PeeHealth, float(0)))
	{
		bUsePeeHealth = true;
	}
	return;
}

// obj decompile PLBase.PLPointsKActorExplodable.TakeDamage

function TakeDamage()
{
	local int Damage;

	super.TakeDamage(Damage, EventInstigator, HitLocation, Momentum, DamageType);
	// End:0x48
	if(__NFUN_132__(__NFUN_180__(Health, float(0)), __NFUN_130__(__NFUN_178__(PeeHealth, float(0)), bUsePeeHealth)))
	{
		return;
	}
	// End:0x106
	if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.UrineDamage'), bUsePeeHealth))
	{
		KWake();
		__NFUN_185__(PeeHealth, TickDeltaTime);
		// End:0x106
		if(__NFUN_178__(PeeHealth, float(0)))
		{
			TempF = __NFUN_172__(CollisionRadius, float(2));
			HitLocation.X = __NFUN_174__(Location.X, __NFUN_175__(__NFUN_171__(CollisionRadius, __NFUN_195__()), TempF));
			HitLocation.Y = __NFUN_174__(Location.Y, __NFUN_175__(__NFUN_171__(CollisionRadius, __NFUN_195__()), TempF));
			HitLocation.Z = Location.Z;
			BlowThisUp(HitLocation, Momentum);
		}
	}
	return;
}

// obj decompile PLBase.PLPointsKActorExplodable.Tick

function Tick()
{
	local float DeltaTime;

	super(Actor).Tick(DeltaTime);
	TickDeltaTime = DeltaTime;
	return;
}
