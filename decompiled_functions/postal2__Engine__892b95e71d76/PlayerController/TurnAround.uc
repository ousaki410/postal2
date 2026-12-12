Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.TurnAround'
function TurnAround()
{
	// End:0x2F
	if(__NFUN_129__(bSetTurnRot))
	{
		TurnRot180 = Rotation;
		__NFUN_161__(TurnRot180.Yaw, 32768);
		bSetTurnRot = true;
	}
	DesiredRotation = TurnRot180;
	bRotateToDesired = __NFUN_155__(DesiredRotation.Yaw, Rotation.Yaw);
	return;
}
