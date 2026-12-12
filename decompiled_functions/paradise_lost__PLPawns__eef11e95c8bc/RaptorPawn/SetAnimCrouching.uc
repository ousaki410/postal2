Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.RaptorPawn.SetAnimCrouching'
simulated function SetAnimCrouching()
{
	local name OldAnim;

	GetAnimParams(0, OldAnim, OldFrame, OldRate);
	// End:0x5E
	if(__NFUN_255__(OldAnim, GetAnimStartCrouch()))
	{
		Crouch = GetAnimCrouch();
		// End:0x56
		if(__NFUN_255__(OldAnim, Crouch))
		{
			__NFUN_259__(Crouch, 1.0000000, 0.0000000);			
		}
		else
		{
			__NFUN_259__(Crouch);
		}
	}
	return;
}
