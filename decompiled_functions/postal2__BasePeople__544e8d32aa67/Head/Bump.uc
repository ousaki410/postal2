Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.Bump'
event Bump()
{
	local @NULL Other;

	// End:0x71
	if(__NFUN_114__(MyBody, none))
	{
		// End:0x71
		if(bBounce)
		{
			// End:0x71
			if(__NFUN_130__(__NFUN_119__(FPSPawn(Other), none), __NFUN_119__(LambController(FPSPawn(Other).Controller), none)))
			{
				LambController(FPSPawn(Other).Controller).GetHitByDeadThing(self, FPSPawn(Instigator));
			}
		}
	}
	return;
}
