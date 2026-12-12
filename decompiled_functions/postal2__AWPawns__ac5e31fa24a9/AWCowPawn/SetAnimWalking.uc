Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowPawn.SetAnimWalking'
simulated function SetAnimWalking()
{
	super(AnimalPawn).SetAnimWalking();
	GroundSpeed = default.GroundSpeed;
	AnimBlendParams(2, 1.0000000);
	SetNormalRotationRate();
	__NFUN_260__(GetAnimWalk(), 1.0000000, 0.1500000, 2);
	return;
}
