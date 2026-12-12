Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerPawn_Pisstrap.SetAnimWalking'
simulated function SetAnimWalking()
{
	local byte hold;

	WalkingPct = GetDefaultWalkingPct();
	MovementPct = GetDefaultMovementPct();
	// End:0x48
	if(__NFUN_132__(__NFUN_154__(int(mood), int(2)), __NFUN_154__(int(mood), int(1))))
	{
		RotationRate = CombatRotationRate;		
	}
	else
	{
		RotationRate = default.RotationRate;
	}
	TurnLeftAnim = 'None';
	TurnRightAnim = 'None';
	MovementAnims[0] = 'Run';
	MovementAnims[1] = 'Run';
	MovementAnims[2] = 'Strafe_Left';
	MovementAnims[3] = 'Strafe_Right';
	AmbientSound = WalkSound;
	return;
}
