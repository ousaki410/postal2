Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.TeamInfo.AddToTeam'
function AddToTeam()
{
	local @NULL Other;

	// End:0x26
	if(__NFUN_114__(Other, none))
	{
		__NFUN_231__("Added none to team!!!");
		return false;
	}
	// End:0x38
	if(__NFUN_119__(MessagingSpectator(Other), none))
	{
		return false;
	}
	__NFUN_165__(Size);
	Other.PlayerReplicationInfo.Team = self;
	bSuccess = false;
	// End:0x90
	if(Other.__NFUN_303__('PlayerController'))
	{
		Other.PlayerReplicationInfo.TeamID = 0;		
	}
	else
	{
		Other.PlayerReplicationInfo.TeamID = 1;
	}
	J0xA9:

	// End:0x1C7 [Loop If]
	if(__NFUN_129__(bSuccess))
	{
		bSuccess = true;
		P = Level.ControllerList;
		J0xD0:

		// End:0x187 [Loop If]
		if(__NFUN_119__(P, none))
		{
			// End:0x170
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(P.bIsPlayer, __NFUN_119__(P, Other)), __NFUN_114__(P.PlayerReplicationInfo.Team, Other.PlayerReplicationInfo.Team)), __NFUN_154__(P.PlayerReplicationInfo.TeamID, Other.PlayerReplicationInfo.TeamID)))
			{
				bSuccess = false;
			}
			P = P.nextController;
			// [Loop Continue]
			goto J0xD0;
		}
		// End:0x1C4
		if(__NFUN_129__(bSuccess))
		{
			Other.PlayerReplicationInfo.TeamID = __NFUN_146__(Other.PlayerReplicationInfo.TeamID, 1);
		}
		// [Loop Continue]
		goto J0xA9;
	}
	return true;
	return;
}
