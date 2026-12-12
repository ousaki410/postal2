Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.AttachBloodEffectsWhenDead'
function AttachBloodEffectsWhenDead()
{
	// End:0xA0
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_258__(DyingDamageType, Class'BaseFX.BloodMakingDamage'), __NFUN_114__(bloodpool, none)), __NFUN_114__(FluidSpout, none)), __NFUN_132__(__NFUN_114__(P2GameInfo(Level.Game), none), __NFUN_130__(Class'Postal2Game.P2Player'.static.BloodMode(), P2GameInfo(Level.Game).AllowBloodSpouts()))))
	{
		bloodpool = __NFUN_278__(Class'FX.BloodBodyFeeder', self,, Location);
		AttachToBone(bloodpool, 'MALE01 pelvis');
	}
	return;
}
