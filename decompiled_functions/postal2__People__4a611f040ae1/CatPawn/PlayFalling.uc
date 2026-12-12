Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatPawn.PlayFalling'
function PlayFalling()
{
	// End:0x56
	if(__NFUN_132__(__NFUN_114__(AWCatController(Controller), none), __NFUN_129__(AWCatController(Controller).bDervish)))
	{
		// End:0x3C
		if(bReplicateAnimations)
		{
			SimAnimChannel = 2;
		}
		AnimBlendParams(2, 1.0000000);
		__NFUN_260__(GetAnimFalling(),,, 2);
	}
	return;
}
