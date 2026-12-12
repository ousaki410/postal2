Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FirePuddle.PostBeginPlay'
simulated function PostBeginPlay()
{
	// End:0x4A
	if(__NFUN_119__(SuperSpriteEmitter(Emitters[0]), none))
	{
		SuperSpriteEmitter(Emitters[0]).LocationShapeExtend = 2;
		SuperSpriteEmitter(Emitters[0]).SphereRadiusRange.Max = 0.0000000;
	}
	super.PostBeginPlay();
	return;
}
