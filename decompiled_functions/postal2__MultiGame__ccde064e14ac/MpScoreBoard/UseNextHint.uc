Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.UseNextHint'
function UseNextHint()
{
	__NFUN_161__(CurrentUserHint, 2);
	// End:0x20
	if(__NFUN_153__(CurrentUserHint, AllHints.Length))
	{
		CurrentUserHint = 0;
	}
	CurrentHint = CurrentUserHint;
	return;
}
