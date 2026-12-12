Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.GrappleGetUp.BeginState'
function BeginState()
{
	local float GetUpTime;

	LogDebug("Entered GrappleGetUp state...");
	EnableMovementChannels();
	// End:0x49
	if(bUseSuperAttacks)
	{
		GetUpTime = GrappleAttacks[1].GetUpTime;		
	}
	else
	{
		GetUpTime = GrappleAttacks[0].GetUpTime;
	}
	AddTimer(GetUpTime, 'GrappleGetUpFinished', false);
	PlayAnimByDuration(GrappleGetUpAnim, GetUpTime, GrappleBlendTime);
	return;
}
