Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.DashAttackCancel.BeginState'
function BeginState()
{
	local float CancelTime;

	LogDebug("Entered DashAttackCancel state...");
	// End:0x47
	if(bUseSuperAttacks)
	{
		CancelTime = DashAttacks[1].CancelTime;		
	}
	else
	{
		CancelTime = DashAttacks[0].CancelTime;
	}
	AddTimer(CancelTime, 'DashCancelFinished', false);
	PlayAnimByDuration(DashAttackCancelAnims[DashAttackAnim], CancelTime, DashAttackBlendTime);
	return;
}
