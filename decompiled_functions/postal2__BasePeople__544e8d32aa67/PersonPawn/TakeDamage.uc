Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x62
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')), __NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))), __NFUN_119__(DamageType, Class'BaseFX.CrackSmokingDamage')), __NFUN_119__(DamageType, Class'BaseFX.GonorrheaDamage')))
	{
		bCrotchHit = WasCrotchHit(HitLocation, Momentum);		
	}
	else
	{
		bCrotchHit = false;
	}
	// End:0xB8
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_151__(Damage, 0), __NFUN_119__(UrethraWeapon(Weapon), none)), __NFUN_258__(DamageType, Class'BaseFX.BloodMakingDamage')), bCrotchHit))
	{
		UrethraWeapon(Weapon).MakeBloodied();
	}
	// End:0x189
	if(__NFUN_130__(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.NapalmDamage'), __NFUN_119__(AWDude(instigatedBy), none)), __NFUN_114__(MyBodyFire, none)))
	{
		__NFUN_165__(AWDude(instigatedBy).PeopleBurned);
		// End:0x189
		if(__NFUN_130__(__NFUN_153__(AWDude(instigatedBy).PeopleBurned, 5), __NFUN_119__(PlayerController(instigatedBy.Controller), none)))
		{
			// End:0x189
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(instigatedBy.Controller).GetEntryLevel().EvaluateAchievement(PlayerController(instigatedBy.Controller), 'GoodMorningVietnam');
			}
		}
	}
	super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	// End:0x2AD
	if(__NFUN_152__(Health, 0))
	{
		// End:0x2AD
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(DogController(instigatedBy.Controller), none), DogController(instigatedBy.Controller).Hero.bPlayer), __NFUN_151__(DogController(instigatedBy.Controller).HeroLove, 0)))
		{
			// End:0x2AD
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(DogController(instigatedBy.Controller).Hero.Controller).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(DogController(instigatedBy.Controller).Hero.Controller), 'DogKills', 1, true);
			}
		}
	}
	return;
}
