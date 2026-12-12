Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.HandleSever'
function HandleSever()
{
	local @NULL instigatedBy;

	returnval = super.HandleSever(instigatedBy, Momentum, DamageType, cutindex, Damage, HitLocation);
	// End:0xB0
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(BoneArr[0]), 0), __NFUN_154__(int(BoneArr[2]), 0)), __NFUN_132__(__NFUN_130__(__NFUN_154__(int(BoneArr[4]), 0), __NFUN_154__(int(BoneArr[6]), 0)), bMissingBottomHalf)), __NFUN_114__(myHead, none)))
	{
		MyZombieHead.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, Class'BaseFX.ExplodedDamage');
	}
	return returnval;
	return;
}
