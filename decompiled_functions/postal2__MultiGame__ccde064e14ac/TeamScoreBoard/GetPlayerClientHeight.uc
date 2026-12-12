Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamScoreBoard.GetPlayerClientHeight'
function GetPlayerClientHeight()
{
	local @NULL Canvas;

	// End:0x39
	if(__NFUN_154__(Size, 3))
	{
		MinH = __NFUN_174__(PlayerFontLgYL, __NFUN_171__(PlayerFontSmYL, float(2)));
		MaxH = __NFUN_174__(MinH, PlayerFontLgYL);		
	}
	else
	{
		MinH = __NFUN_174__(PlayerFontLgYL, __NFUN_171__(PlayerFontSmYL, float(1)));
		MaxH = __NFUN_174__(MinH, PlayerFontLgYL);
	}
	return;
}
