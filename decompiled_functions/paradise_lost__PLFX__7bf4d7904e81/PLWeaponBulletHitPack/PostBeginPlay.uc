Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.PLWeaponBulletHitPack.PostBeginPlay'
simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	// End:0x1F
	if(__NFUN_119__(SmokeEmitterClass, none))
	{
		SmokeEmitter = __NFUN_278__(SmokeEmitterClass);
	}
	// End:0x38
	if(__NFUN_119__(SparkEmitterClass, none))
	{
		SparkEmitter = __NFUN_278__(SparkEmitterClass);
	}
	// End:0x51
	if(__NFUN_119__(DirtEmitterClass, none))
	{
		DirtEmitter = __NFUN_278__(DirtEmitterClass);
	}
	return;
}
