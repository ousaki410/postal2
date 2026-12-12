Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.DashSlashEnd.BeginState'
function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	// End:0x7B
	if(bEndDashWithSlash)
	{
		__NFUN_182__(Pawn.GroundSpeed, DashSlashHitDampFactor);
		InterpolateSpeed(DashSlashTime, 0.0000000, 1);
		PlayAnimByDuration(DashHitAnim, DashSlashTime, AnimBlendTime);
		__NFUN_280__(DashSlashTime, false);		
	}
	else
	{
		__NFUN_182__(Pawn.GroundSpeed, DashSlashMissDampFactor);
		InterpolateSpeed(DashSlashStopTime, 0.0000000, 1);
		PlayAnimByDuration(DashMissAnim, DashSlashEndTime, AnimBlendTime);
		__NFUN_280__(DashSlashEndTime, false);
	}
	return;
}
