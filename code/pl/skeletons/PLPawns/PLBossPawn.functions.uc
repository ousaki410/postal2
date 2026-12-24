// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLBossPawn.Died

function Died()
{
	local @NULL Killer;

	// End:0x39
	if(__NFUN_132__(__NFUN_114__(Killer, none), __NFUN_114__(Killer, Controller)))
	{
		TriggerEvent(PeacefulTakedownEvent, self, Killer.Pawn);		
	}
	else
	{
		TriggerEvent(ViolentTakedownEvent, self, none);
	}
	super(PersonPawn).Died(Killer, DamageType, HitLocation);
	return;
}

// obj decompile PLPawns.PLBossPawn.ExplodeHead

function ExplodeHead()
{
	local @NULL HitLocation;

	// End:0x1B
	if(__NFUN_152__(Health, 0))
	{
		super(AWPerson).ExplodeHead(HitLocation, Momentum);
	}
	return;
}

// obj decompile PLPawns.PLBossPawn.HandleBali

function HandleBali()
{
	local @NULL instigatedBy;

	// End:0x10
	if(__NFUN_151__(Health, 0))
	{
		return true;		
	}
	else
	{
		return super(AWPerson).HandleBali(instigatedBy, Momentum, DamageType, Damage, HitLocation);
	}
	return;
}

// obj decompile PLPawns.PLBossPawn.HandleScythe

function HandleScythe()
{
	local @NULL instigatedBy;

	// End:0x10
	if(__NFUN_151__(Health, 0))
	{
		return true;		
	}
	else
	{
		return super(AWPerson).HandleScythe(instigatedBy, Momentum, DamageType, Damage, HitLocation);
	}
	return;
}

// obj decompile PLPawns.PLBossPawn.HandleSever

function HandleSever()
{
	local @NULL instigatedBy;

	// End:0x10
	if(__NFUN_151__(Health, 0))
	{
		return true;		
	}
	else
	{
		return super(AWPerson).HandleSever(instigatedBy, Momentum, DamageType, cutindex, Damage, HitLocation);
	}
	return;
}

// obj decompile PLPawns.PLBossPawn.HandleSledge

function HandleSledge()
{
	local @NULL instigatedBy;

	// End:0x10
	if(__NFUN_151__(Health, 0))
	{
		return true;		
	}
	else
	{
		return super(AWPerson).HandleSledge(instigatedBy, Momentum, DamageType, Damage, HitLocation);
	}
	return;
}

// obj decompile PLPawns.PLBossPawn.HandleSpecialShots

function HandleSpecialShots()
{
	local int Damage;

	return false;
	return;
}

// obj decompile PLPawns.PLBossPawn.ModifyDamageByBodyLocation

function ModifyDamageByBodyLocation()
{
	local int Damage;

	return Damage;
	return;
}

// obj decompile PLPawns.PLBossPawn.PostBeginPlay

simulated event PostBeginPlay()
{
	local float DiffMod;

	super(AWPerson).PostBeginPlay();
	DiffMod = P2GameInfo(Level.Game).GetDifficultyOffset();
	// End:0x73
	if(__NFUN_176__(DiffMod, float(0)))
	{
		UseMul = __NFUN_174__(1.0000000, __NFUN_172__(DiffMod, 10.0000000));
		__NFUN_182__(HealthMax, UseMul);
		__NFUN_159__(Health, UseMul);
		__NFUN_182__(DamageMult, UseMul);
	}
	return;
}

// obj decompile PLPawns.PLBossPawn.TakeDamage

function TakeDamage()
{
	local int Damage;

	// End:0x38
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.SuperShotgunDamage'), __NFUN_258__(DamageType, Class'BaseFX.SuperShotgunBodyDamage')))
	{
		Damage = int(Class'Inventory.ShotGunBulletAmmoInv'.default.DamageAmount);
	}
	// End:0x61
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.ChainSawBodyDamage'), __NFUN_258__(DamageType, Class'BaseFX.ChainSawDamage')))
	{
		Damage = 1;
	}
	super(AWPerson).TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	return;
}
