Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.DrawPlayerSectionHeader'
function DrawPlayerSectionHeader()
{
	local @NULL Canvas;

	Canvas.Style = 1;
	Canvas.bCenter = false;
	Canvas.Font = MyFont.GetFont(3, true, Canvas.ClipX);
	Canvas.DrawColor = GeneralTextColor;
	Canvas.SetPos(__NFUN_171__(Canvas.ClipX, PlayerNamePX), Y);
	MyFont.DrawText(Canvas, PlayerString);
	Canvas.__NFUN_464__(ScoreString, XL, YL);
	Canvas.SetPos(__NFUN_175__(__NFUN_171__(Canvas.ClipX, PlayerScorePX), __NFUN_172__(XL, float(2))), Y);
	MyFont.DrawText(Canvas, ScoreString);
	Y = __NFUN_174__(Y, __NFUN_172__(YL, float(2)));
	Canvas.Font = MyFont.GetFont(2, true, Canvas.ClipX);
	Canvas.__NFUN_464__(FragsString, XL, YL);
	Canvas.SetPos(__NFUN_175__(__NFUN_171__(Canvas.ClipX, PlayerKillsPX), __NFUN_172__(XL, float(2))), __NFUN_175__(Y, __NFUN_172__(YL, float(2))));
	MyFont.DrawText(Canvas, FragsString);
	Canvas.__NFUN_464__(DeathsString, XL, YL);
	Canvas.SetPos(__NFUN_175__(__NFUN_171__(Canvas.ClipX, PlayerDeathsPX), __NFUN_172__(XL, float(2))), __NFUN_175__(Y, __NFUN_172__(YL, float(2))));
	MyFont.DrawText(Canvas, DeathsString);
	// End:0x2AE
	if(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)))
	{
		Canvas.SetPos(__NFUN_171__(Canvas.ClipX, PlayerNetPX), __NFUN_175__(Y, __NFUN_172__(YL, float(2))));
		MyFont.DrawText(Canvas, NetString);
	}
	return;
}
