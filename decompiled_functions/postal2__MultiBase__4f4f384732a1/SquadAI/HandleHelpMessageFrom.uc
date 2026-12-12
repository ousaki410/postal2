Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.HandleHelpMessageFrom'
function HandleHelpMessageFrom()
{
	local @NULL Other;

	// End:0xF1
	if(IsOnSquad(Other))
	{
		// End:0x1B
		if(__NFUN_154__(Size, 1))
		{
			return false;
		}
		B = SquadMembers;
		J0x26:

		// End:0xEF [Loop If]
		if(__NFUN_119__(B, none))
		{
			// End:0xD8
			if(__NFUN_119__(B, Other))
			{
				B.SendMessage(Other.PlayerReplicationInfo, 'Other', B.GetMessageIndex('ONMYWAY'), 10.0000000, 'Team');
				B.Enemy = Other.Enemy;
				FindNewEnemyFor(B, __NFUN_130__(__NFUN_119__(B.Enemy, none), B.__NFUN_514__(B.Enemy)));
			}
			B = B.NextSquadMember;
			// [Loop Continue]
			goto J0x26;
		}
		return true;
	}
	return false;
	return;
}
