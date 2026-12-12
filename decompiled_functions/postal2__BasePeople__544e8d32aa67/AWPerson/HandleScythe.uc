Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.HandleScythe'
function HandleScythe()
{
	local @NULL instigatedBy;

	// End:0xD5
	if(DecideScytheChop(instigatedBy, Momentum, DamageType, Damage, HitLocation))
	{
		// End:0xD0
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(PlayerController(instigatedBy.Controller), none), __NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.ScytheDamage'), __NFUN_114__(DamageType, Class'AWEffects.FlyingScytheDamage'))), __NFUN_129__(__NFUN_281__('Dying'))))
		{
			// End:0xD0
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(instigatedBy.Controller).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(instigatedBy.Controller), 'PeopleScythed', 1, true);
			}
		}
		return true;		
	}
	else
	{
		ConvertToMacheteDamage(DamageType);
		return HandleSever(instigatedBy, Momentum, DamageType, -2, Damage, HitLocation);
	}
	return false;
	return;
}
