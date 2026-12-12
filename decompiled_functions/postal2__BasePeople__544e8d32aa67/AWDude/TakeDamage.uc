Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWDude.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x3A
	if(__NFUN_132__(__NFUN_130__(__NFUN_114__(P2Player(Controller), none), __NFUN_114__(LambController(Controller), none)), Controller.__NFUN_281__('Scripting')))
	{
		return;
	}
	// End:0x7C
	if(__NFUN_130__(__NFUN_151__(GaryHeads, 0), __NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'), __NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))))
	{
		BlastSpot(HitLocation, DamageType);		
	}
	else
	{
		super(AWPerson).TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	}
	return;
}
