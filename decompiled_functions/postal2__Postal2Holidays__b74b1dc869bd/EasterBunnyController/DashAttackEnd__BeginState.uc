Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.DashAttackEnd.BeginState'
function BeginState()
{
	local float EndTime;

	LogDebug("Entered DashAttackEnd state...");
	// End:0x44
	if(bUseSuperAttacks)
	{
		EndTime = DashAttacks[1].EndTime;		
	}
	else
	{
		EndTime = DashAttacks[0].EndTime;
	}
	InterpolateSpeed(EndTime, 0.0000000, 0);
	AddTimer(EndTime, 'DashEndFinished', false);
	PlayAnimByDuration(DashAttackEndAnims[DashAttackAnim], EndTime, DashAttackBlendTime);
	return;
}
