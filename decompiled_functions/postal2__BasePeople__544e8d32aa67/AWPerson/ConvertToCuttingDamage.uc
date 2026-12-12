Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.ConvertToCuttingDamage'
function ConvertToCuttingDamage()
{
	local Class DamageType;

	// End:0x2E
	if(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.ChainSawDamage'), __NFUN_114__(DamageType, Class'BaseFX.ChainSawBodyDamage')))
	{
		DamageType = Class'BaseFX.ChainSawCuttingDamage';		
	}
	else
	{
		// End:0x4B
		if(__NFUN_114__(DamageType, Class'BaseFX.MacheteDamageShovel'))
		{
			DamageType = Class'BaseFX.CuttingDamageShovel';			
		}
		else
		{
			DamageType = Class'BaseFX.CuttingDamage';
		}
	}
	return;
}
