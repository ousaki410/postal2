Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.FireEmitter.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x54
	if(__NFUN_130__(__NFUN_114__(DamageType, Class'BaseFX.ExtinguishDamage'), __NFUN_177__(Health, float(0))))
	{
		__NFUN_185__(Health, float(Damage));
		// End:0x54
		if(__NFUN_178__(Health, float(0)))
		{
			Health = 0.0000000;
			__NFUN_113__('Fading');
			__NFUN_278__(Class'BaseFX.FireEmitterTalk', self);
		}
	}
	return;
}
