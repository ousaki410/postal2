Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamHUD.DrawMatchScore'
simulated function DrawMatchScore()
{
	local @NULL Canvas;

	i = 0;
	J0x07:

	// End:0x4A [Loop If]
	if(__NFUN_150__(i, 2))
	{
		DrawTeamGameWindow(Canvas, PlayerOwner.GameReplicationInfo.Teams[i], Y);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
