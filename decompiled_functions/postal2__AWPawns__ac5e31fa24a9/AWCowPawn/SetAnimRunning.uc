Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowPawn.SetAnimRunning'
simulated function SetAnimRunning()
{
	local name runanim;

	super(AnimalPawn).SetAnimRunning();
	AnimBlendParams(2, 1.0000000);
	SetFastRotationRate();
	// End:0x3E
	if(__NFUN_129__(bCharging))
	{
		GroundSpeed = default.GroundSpeed;
		runanim = GetAnimRun();		
	}
	else
	{
		GroundSpeed = ChargeGroundSpeed;
		runanim = GetAnimCharge();
	}
	__NFUN_260__(runanim, 4.0000000, 0.1500000, 2);
	return;
}
