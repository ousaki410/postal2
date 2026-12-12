Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamScoreBoard.DrawPlayerSectionBody'
function DrawPlayerSectionBody()
{
	local @NULL Canvas;

	i = 0;
	J0x07:

	// End:0xD8 [Loop If]
	if(__NFUN_150__(i, PlayerCount))
	{
		// End:0xCE
		if(__NFUN_119__(PlayerList[i].Team, none))
		{
			Team = PlayerList[i].Team.TeamIndex;
			// End:0xCE
			if(__NFUN_150__(TeamRow[Team], PlayerRows))
			{
				DrawPlayerInfo(Canvas, PlayerList[i], __NFUN_171__(__NFUN_175__(ColumnCenterPX[Team], __NFUN_172__(PlayerWindowPW, float(2))), Canvas.ClipX), __NFUN_174__(Y, __NFUN_171__(float(TeamRow[Team]), PlayerRowH)));
				__NFUN_165__(TeamRow[Team]);
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	Team = 0;
	J0xDF:

	// End:0x1E5 [Loop If]
	if(__NFUN_150__(Team, 2))
	{
		// End:0x1DB
		if(__NFUN_151__(PlayerTeamCount[Team], PlayerRows))
		{
			Canvas.Style = 1;
			Canvas.bCenter = false;
			Canvas.DrawColor = WhiteColor;
			Canvas.Font = PlayerFontLg;
			Msg = __NFUN_112__(__NFUN_112__(SomePlayersNotShownPrefix, string(__NFUN_147__(PlayerTeamCount[Team], PlayerRows))), SomePlayersNotShownSuffix);
			Canvas.__NFUN_464__(Msg, XL, YL);
			Canvas.SetPos(__NFUN_175__(ColumnCenterPX[Team], __NFUN_172__(XL, float(2))), __NFUN_171__(float(PlayerRows), PlayerRowH));
			MyFont.DrawText(Canvas, Msg);
		}
		__NFUN_165__(Team);
		// [Loop Continue]
		goto J0xDF;
	}
	return;
}
