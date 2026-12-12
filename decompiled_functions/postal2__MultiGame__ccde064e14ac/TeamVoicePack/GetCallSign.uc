Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamVoicePack.GetCallSign'
function GetCallSign()
{
	local @NULL P;

	// End:0x0E
	if(__NFUN_114__(P, none))
	{
		return "";
	}
	// End:0x5E
	if(__NFUN_130__(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)), __NFUN_154__(P.TeamID, 0)))
	{
		return LeaderSign[P.Team.TeamIndex];		
	}
	else
	{
		return P.PlayerName;
	}
	return;
}
