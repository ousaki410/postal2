Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.CatRocket3.Flying.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x23
	if(__NFUN_119__(Window(Other), none))
	{
		Other.Bump(self);		
	}
	else
	{
		// End:0x59
		if(__NFUN_119__(Other, Instigator))
		{
			GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(HitLocation, Other.Location)), Other);
		}
	}
	return;
}
