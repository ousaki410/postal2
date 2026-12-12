Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedMinigun.PostBeginPlay'
simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	// End:0x41
	if(__NFUN_130__(__NFUN_130__(__NFUN_255__(MuzzleFlashBone, 'None'), __NFUN_255__(MuzzleFlashBone, 'None')), __NFUN_119__(TracerEmitterClass, none)))
	{
		TracerEmitter = __NFUN_278__(TracerEmitterClass);
	}
	// End:0x5C
	if(__NFUN_119__(TracerEmitter, none))
	{
		AttachToBone(TracerEmitter, MuzzleFlashBone);
	}
	return;
}
