Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedMinigun.PostBeginPlay'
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
