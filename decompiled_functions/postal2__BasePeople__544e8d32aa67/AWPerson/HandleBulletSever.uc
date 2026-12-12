Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.HandleBulletSever'
function HandleBulletSever()
{
	local @NULL instigatedBy;

	// End:0x42
	if(__NFUN_132__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.SuperRifleDamage'), __NFUN_258__(DamageType, Class'BaseFX.RifleDamage')), __NFUN_258__(DamageType, Class'BaseFX.SuperShotgunBodyDamage')))
	{
		DismChance = 1.0000000;		
	}
	else
	{
		// End:0x60
		if(__NFUN_258__(DamageType, Class'BaseFX.ShotGunDamage'))
		{
			DismChance = 0.3500000;			
		}
		else
		{
			// End:0x7E
			if(__NFUN_258__(DamageType, Class'BaseFX.MachineGunDamage'))
			{
				DismChance = 0.1200000;				
			}
			else
			{
				DismChance = 0.2300000;
			}
		}
	}
	// End:0xFB
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_129__(P2GameInfo(Level.Game).bEnableDismemberment), bNoDismemberment), __NFUN_129__(Class'Postal2Game.P2Player'.static.BloodMode())), __NFUN_177__(__NFUN_195__(), DismChance)))
	{
		TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
		return false;
	}
	// End:0x14F
	if(__NFUN_132__(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.MinigunDamage'), __NFUN_176__(__NFUN_195__(), 0.3500000)), __NFUN_258__(DamageType, Class'BaseFX.SuperShotgunBodyDamage')))
	{
		// End:0x14F
		if(DecideScytheChop(instigatedBy, Momentum, DamageType, Damage, HitLocation))
		{
			return true;
		}
	}
	// End:0x174
	if(__NFUN_154__(cutindex, -2))
	{
		cutindex = DecideSeverBone(HitLocation, DamageType);
	}
	// End:0x1A7
	if(__NFUN_154__(cutindex, -2))
	{
		TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
		return false;		
	}
	else
	{
		// End:0x25F
		if(__NFUN_155__(cutindex, -1))
		{
			// End:0x23B
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(BoneArr[cutindex]), 1), P2GameInfo(Level.Game).bEnableDismemberment), __NFUN_129__(bNoDismemberment)), Class'Postal2Game.P2Player'.static.BloodMode()))
			{
				CutThisLimb(instigatedBy, cutindex, Momentum, 0.0000000, 1.0000000);
				CheckIfStumped(instigatedBy);
				return true;				
			}
			else
			{
				TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
				return false;
			}			
		}
		else
		{
			TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
			return false;
		}
	}
	return false;
	return;
}
