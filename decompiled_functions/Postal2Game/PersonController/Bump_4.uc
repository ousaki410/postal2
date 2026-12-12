Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.OnePassMove.Bump'
event Bump()
{
	local @NULL Other;

	// End:0x25
	if(__NFUN_119__(FPSPawn(Other), none))
	{
		CheckForIntruder(FPSPawn(Other), StateChange);
	}
	// End:0x45
	if(__NFUN_155__(int(StateChange), 1))
	{
		DangerPawnBump(Other, StateChange);		
	}
	else
	{
		// End:0x60
		if(__NFUN_119__(StaticMeshActor(Other), none))
		{
			BumpStaticMesh(Other);
		}
	}
	return;
}
