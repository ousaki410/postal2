Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidPuddle.PostBeginPlay'
function PostBeginPlay()
{
	super.PostBeginPlay();
	Emitters[0].StartSizeRange.X.Min = UseColRadius;
	Emitters[0].StartSizeRange.X.Max = UseColRadius;
	Emitters[0].StartSizeRange.X.Min = UseColRadius;
	Emitters[0].StartSizeRange.Y.Max = UseColRadius;
	FindBestStartPos();
	// End:0xC0
	if(__NFUN_119__(RippleClass, none))
	{
		Ripples = __NFUN_278__(RippleClass, self,, Location);
		Ripples.SetFluidType(MyType);
	}
	return;
}
