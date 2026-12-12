Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.PLDualWieldWeapon.PostBeginPlay'
simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	// End:0x69
	if(__NFUN_130__(__NFUN_114__(MuzzleFlashEmitter, none), __NFUN_119__(MuzzleFlashEmitterClass, none)))
	{
		MuzzleFlashEmitter = __NFUN_278__(MuzzleFlashEmitterClass);
		// End:0x69
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(MuzzleFlashEmitter, none), __NFUN_255__(MuzzleFlashBone, 'None')), __NFUN_255__(MuzzleFlashBone, 'None')))
		{
			AttachToBone(MuzzleFlashEmitter, MuzzleFlashBone);
		}
	}
	return;
}
