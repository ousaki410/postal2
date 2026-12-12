Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.DrawPlayerSectionBody'
function DrawPlayerSectionBody()
{
	local @NULL Canvas;

	i = 0;
	J0x07:

	// End:0x50 [Loop If]
	if(__NFUN_150__(i, PlayerRows))
	{
		DrawPlayerInfo(Canvas, PlayerList[i], 0.0000000, __NFUN_174__(Y, __NFUN_171__(float(i), PlayerRowH)));
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	// End:0xFB
	if(__NFUN_150__(PlayerRows, DesiredPlayerRows))
	{
		Canvas.Style = 1;
		Canvas.bCenter = true;
		Canvas.DrawColor = GeneralTextColor;
		Canvas.Font = PlayerFontLg;
		Canvas.SetPos(0.0000000, __NFUN_171__(float(PlayerRows), PlayerRowH));
		MyFont.DrawText(Canvas, __NFUN_112__(__NFUN_112__(SomePlayersNotShownPrefix, string(__NFUN_147__(DesiredPlayerRows, PlayerRows))), SomePlayersNotShownSuffix));
	}
	return;
}
