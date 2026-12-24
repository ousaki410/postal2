// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLBase.u

// obj decompile PLBase.PLPointsKActor.PostBeginPlay

simulated function PostBeginPlay()
{
	super.PostBeginPlay();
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

// obj decompile PLBase.PLPointsKActor.TakeDamage

function TakeDamage()
{
	local int Damage;

	super.TakeDamage(Damage, EventInstigator, HitLocation, Momentum, DamageType);
	// End:0x46
	if(__NFUN_132__(__NFUN_154__(Health, 0), __NFUN_130__(__NFUN_178__(PeeHealth, float(0)), bUsePeeHealth)))
	{
		return;
	}
	// End:0x85
	if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.UrineDamage'), bUsePeeHealth))
	{
		__NFUN_185__(PeeHealth, TickDeltaTime);
		// End:0x85
		if(__NFUN_178__(PeeHealth, float(0)))
		{
			Damage = Health;
		}
	}
	Health = __NFUN_250__(__NFUN_147__(Health, Damage), 0);
	// End:0x1C8
	if(__NFUN_152__(Health, 0))
	{
		// End:0xBB
		if(__NFUN_119__(DestroyedStaticMesh, none))
		{
			SetStaticMesh(DestroyedStaticMesh);
		}
		i = 0;
		J0xC2:

		// End:0x104 [Loop If]
		if(__NFUN_150__(i, DestroyedSkins.Length))
		{
			// End:0xFA
			if(__NFUN_119__(DestroyedSkins[i], none))
			{
				Skins[i] = DestroyedSkins[i];
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xC2;
		}
		// End:0x155
		if(__NFUN_119__(DestroyedExplosionEmitter, none))
		{
			Asplosion = __NFUN_278__(DestroyedExplosionEmitter,,, Location, Rotation);
			// End:0x155
			if(__NFUN_119__(Asplosion, none))
			{
				Asplosion.Instigator = EventInstigator;
				Asplosion.__NFUN_298__(self);
			}
		}
		// End:0x18D
		if(__NFUN_119__(CounterTrigger, none))
		{
			__NFUN_161__(CounterTrigger.UseTimes, __NFUN_147__(Points, 1));
			CounterTrigger.Trigger(self, EventInstigator);
		}
		// End:0x1C8
		if(__NFUN_255__(DestroyedEvent, 'None'))
		{
			// End:0x1C7
			foreach __NFUN_313__(Class'Engine.Actor', A, DestroyedEvent)
			{
				A.Trigger(self, EventInstigator);				
			}			
		}
	}
	return;
}

// obj decompile PLBase.PLPointsKActor.Tick

function Tick()
{
	local float DeltaTime;

	super(Actor).Tick(DeltaTime);
	TickDeltaTime = DeltaTime;
	return;
}
