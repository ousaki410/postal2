Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.DrawScoreboard'
simulated function DrawScoreboard()
{
	local @NULL Canvas;

	UpdatePlayerList();
	DrawMatchTitle(Canvas, __NFUN_171__(MatchTitlePY, Canvas.ClipY));
	DrawServerName(Canvas, __NFUN_171__(ServerNamePY, Canvas.ClipY));
	DrawMatchStatus(Canvas, __NFUN_171__(MatchStatusPY, Canvas.ClipY));
	LayoutPlayerSection(Canvas, __NFUN_171__(__NFUN_175__(PlayerSectionBottomPY, PlayerSectionBodyPY), Canvas.ClipY));
	DrawPlayerSectionHeader(Canvas, __NFUN_171__(PlayerSectionHeaderPY, Canvas.ClipY));
	DrawPlayerSectionBody(Canvas, __NFUN_171__(PlayerSectionBodyPY, Canvas.ClipY));
	return;
}
