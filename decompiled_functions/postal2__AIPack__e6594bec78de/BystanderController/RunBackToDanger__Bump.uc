Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.RunBackToDanger.Bump'
event Bump()
{
	local @NULL Other;

	// End:0x3B
	if(__NFUN_130__(__NFUN_130__(__NFUN_151__(Attacker.Health, 0), __NFUN_119__(Attacker, none)), __NFUN_114__(Other, Attacker)))
	{
		NextStateAfterGoal();		
	}
	else
	{
		// End:0x56
		if(__NFUN_119__(StaticMeshActor(Other), none))
		{
			BumpStaticMesh(Other);
		}
	}
	return;
}
