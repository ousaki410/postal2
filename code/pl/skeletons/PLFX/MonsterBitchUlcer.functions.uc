// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.MonsterBitchUlcer.BlowThisUp

function BlowThisUp()
{
	local int Damage;

	__NFUN_262__(false, false, false);
	bHidden = true;
	Health = default.Health;
	p2e = __NFUN_278__(BreakEffectClass,,, Location);
	// End:0x51
	if(bFitEffectToProp)
	{
		FitTheEffect(p2e, Damage, HitLocation, Momentum);
	}
	__NFUN_264__(BreakingSound, 0, __NFUN_172__(float(SoundVolume), 255.0000000), false, SoundRadius, __NFUN_174__(0.9600000, __NFUN_171__(__NFUN_195__(), 0.8000000)));
	// End:0x9F
	if(__NFUN_255__(Event, 'None'))
	{
		TriggerEvent(Event, self, Instigator);
	}
	return;
}

// obj decompile PLFX.MonsterBitchUlcer.PostBeginPlay

event PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	BaseDrawScale = DrawScale;
	return;
}

// obj decompile PLFX.MonsterBitchUlcer.TakeDamage

function TakeDamage()
{
	local int Damage;

	// End:0x12
	if(__NFUN_129__(AcceptThisDamage(DamageType)))
	{
		return;
	}
	__NFUN_278__(Class'Postal2Game.BloodImpactMaker', self,, HitLocation, Rotation);
	__NFUN_264__(HitSounds[__NFUN_167__(HitSounds.Length)]);
	super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	return;
}

// obj decompile PLFX.MonsterBitchUlcer.Tick

event Tick()
{
	local float dt;

	super(Actor).Tick(dt);
	SetDrawScale(__NFUN_174__(BaseDrawScale, __NFUN_171__(ThrobPct, __NFUN_174__(__NFUN_187__(__NFUN_171__(ThrobAmp, Level.TimeSeconds)), ThrobBase))));
	return;
}
