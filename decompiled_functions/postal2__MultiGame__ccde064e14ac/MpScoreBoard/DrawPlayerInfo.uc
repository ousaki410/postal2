Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.DrawPlayerInfo'
function DrawPlayerInfo()
{
	local @NULL Canvas;

	bLocalPlayer = __NFUN_114__(PRI, PlayerOwner.PlayerReplicationInfo);
	Canvas.Style = 5;
	Canvas.DrawColor = WhiteColor;
	Canvas.DrawColor.A = 100;
	Canvas.SetPos(__NFUN_172__(__NFUN_175__(Canvas.ClipX, PlayerWindowW), float(2)), Y);
	Canvas.__NFUN_466__(PlayerWindow, PlayerWindowW, PlayerWindowH, 0.0000000, 0.0000000, float(PlayerWindow.USize), float(PlayerWindow.VSize));
	// End:0xEB
	if(bLocalPlayer)
	{
		Canvas.DrawColor = LocalPlayerColorHigh;		
	}
	else
	{
		Canvas.DrawColor = OtherPlayerColorHigh;
	}
	Canvas.Style = 5;
	Canvas.bCenter = false;
	Canvas.Font = PlayerFontLg;
	ReduceFontToFit(Canvas, PRI.PlayerName, __NFUN_171__(PlayerNamePW, Canvas.ClipX), XL, YL);
	Canvas.SetPos(__NFUN_171__(Canvas.ClipX, PlayerNamePX), __NFUN_174__(Y, __NFUN_172__(__NFUN_175__(PlayerWindowH, YL), float(2))));
	MyFont.DrawText(Canvas, PRI.PlayerName);
	Str = GetScoreOrStatus(PRI);
	Canvas.Font = PlayerFontLg;
	ReduceFontToFit(Canvas, Str, __NFUN_171__(PlayerScorePW, Canvas.ClipX), XL, YL);
	TextY = __NFUN_174__(Y, __NFUN_172__(__NFUN_175__(PlayerWindowH, PlayerFontLgYL), float(2)));
	Canvas.SetPos(__NFUN_175__(__NFUN_171__(Canvas.ClipX, PlayerScorePX), __NFUN_172__(XL, float(2))), __NFUN_174__(Y, __NFUN_172__(__NFUN_175__(PlayerWindowH, YL), float(2))));
	MyFont.DrawText(Canvas, Str);
	Canvas.Font = PlayerFontMd;
	TextY = __NFUN_174__(Y, __NFUN_172__(__NFUN_175__(PlayerWindowH, PlayerFontMdYL), float(2)));
	Canvas.__NFUN_464__(string(PRI.Kills), XL, YL);
	Canvas.SetPos(__NFUN_175__(__NFUN_171__(Canvas.ClipX, PlayerKillsPX), __NFUN_172__(XL, float(2))), TextY);
	MyFont.DrawText(Canvas, string(PRI.Kills));
	Canvas.__NFUN_464__(string(int(PRI.Deaths)), XL, YL);
	Canvas.SetPos(__NFUN_175__(__NFUN_171__(Canvas.ClipX, PlayerDeathsPX), __NFUN_172__(XL, float(2))), TextY);
	MyFont.DrawText(Canvas, string(int(PRI.Deaths)));
	DrawPlayerNetInfo(Canvas, PRI, X, Y);
	return;
}
