Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.RagdollAlive.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x6A
	if(__NFUN_258__(DamageType, Class'AWEffects.HeadKillDamage'))
	{
		Health = 0;
		// End:0x37
		if(__NFUN_119__(instigatedBy, none))
		{
			Killer = instigatedBy.GetKillerController();
		}
		// End:0x52
		if(bPhysicsAnimUpdate)
		{
			TearOffMomentum = __NFUN_214__(Momentum, Mass);
		}
		Died(Killer, DamageType, HitLocation);		
	}
	else
	{
		super(AWPerson).TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	}
	return;
}
