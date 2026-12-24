// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.BanditLeader.ExplodeHead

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

// obj decompile PLPawns.BanditLeader.HandleBali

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

// obj decompile PLPawns.BanditLeader.HandleScythe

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

// obj decompile PLPawns.BanditLeader.HandleSever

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

// obj decompile PLPawns.BanditLeader.HandleSledge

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

// obj decompile PLPawns.BanditLeader.ModifyDamageByBodyLocation

function ModifyDamageByBodyLocation()
{
	local int Damage;

	return Damage;
	return;
}

// obj decompile PLPawns.BanditLeader.PostBeginPlay

simulated event PostBeginPlay()
{
	local @NULL S;

	super(AWPerson).PostBeginPlay();
	diff = int(P2GameInfo(Level.Game).GetGameDifficulty());
	// End:0x45
	if(__NFUN_150__(diff, 4))
	{
		HealthBarText = HealthBarText_Easy;		
	}
	else
	{
		// End:0x5F
		if(__NFUN_150__(diff, 6))
		{
			HealthBarText = HealthBarText_Moderate;			
		}
		else
		{
			// End:0x79
			if(__NFUN_150__(diff, 8))
			{
				HealthBarText = HealthBarText_Hard;				
			}
			else
			{
				// End:0x90
				if(__NFUN_152__(diff, 10))
				{
					HealthBarText = HealthBarText_Badass;
				}
			}
		}
	}
	// End:0xBB
	if(P2GameInfo(Level.Game).InLiebermode())
	{
		HealthBarText = HealthBarText_Wuss;
	}
	// End:0x108
	if(__NFUN_132__(P2GameInfo(Level.Game).InHestonmode(), P2GameInfo(Level.Game).InNightmareMode()))
	{
		HealthBarText = HealthBarText_SuperBadass;
	}
	// End:0x133
	if(P2GameInfoSingle(Level.Game).InImpossibleMode())
	{
		HealthBarText = HealthBarText_Impossible;
	}
	// End:0x1E3
	foreach __NFUN_304__(Class'FPSGame.ScriptedSequence', S)
	{
		i = 0;
		J0x14A:

		// End:0x1E2 [Loop If]
		if(__NFUN_150__(i, S.Actions.Length))
		{
			// End:0x1D8
			if(__NFUN_130__(__NFUN_119__(ACTION_EnemyHealth(S.Actions[i]), none), __NFUN_122__(ACTION_EnemyHealth(S.Actions[i]).HealthBarText, TwoEarsHealthText)))
			{
				ACTION_EnemyHealth(S.Actions[i]).HealthBarText = HealthBarText;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x14A;
		}		
	}	
	return;
}

// obj decompile PLPawns.BanditLeader.TakeDamage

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
