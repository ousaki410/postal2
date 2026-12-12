Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamScoreBoard.DrawPlayerInfo'
function DrawPlayerInfo()
{
	local @NULL Canvas;

	PlayerOwner = PlayerController(Owner);
	Team = PRI.Team.TeamIndex;
	Canvas.Style = 5;
	Canvas.DrawColor = WhiteColor;
	Canvas.SetPos(X, Y);
	Canvas.__NFUN_466__(TeamWindow[Team], PlayerWindowW, PlayerWindowH, 0.0000000, 0.0000000, float(TeamWindow[Team].USize), float(TeamWindow[Team].VSize));
	Canvas.Style = 1;
	Canvas.bCenter = false;
	TextHeight = int(__NFUN_174__(PlayerFontLgYL, __NFUN_171__(PlayerFontSmYL, float(2))));
	// End:0x138
	if(__NFUN_132__(__NFUN_176__(PlayerClientH, float(TextHeight)), __NFUN_154__(BotCount, 0)))
	{
		TextHeight = int(__NFUN_174__(PlayerFontLgYL, PlayerFontSmYL));
		bSkipOrders = true;
	}
	TextY = __NFUN_174__(Y, __NFUN_172__(__NFUN_175__(PlayerWindowH, float(TextHeight)), float(2)));
	XOffset = __NFUN_174__(X, __NFUN_171__(PlayerNamePX, Canvas.ClipX));
	// End:0x1AA
	if(__NFUN_114__(PRI, PlayerOwner.PlayerReplicationInfo))
	{
		Canvas.DrawColor = LocalPlayerColorHigh;		
	}
	else
	{
		Canvas.DrawColor = OtherPlayerColorHigh;
	}
	Canvas.Font = PlayerFontLg;
	ReduceFontToFit(Canvas, PRI.PlayerName, __NFUN_171__(PlayerNamePW, Canvas.ClipX), XL, YL);
	Canvas.SetPos(XOffset, __NFUN_174__(TextY, __NFUN_172__(__NFUN_175__(PlayerFontLgYL, YL), float(2))));
	MyFont.DrawText(Canvas, PRI.PlayerName);
	// End:0x405
	if(__NFUN_114__(PRI.Team, Controller(Owner).PlayerReplicationInfo.Team))
	{
		Canvas.Font = PlayerFontSm;
		// End:0x2CB
		if(__NFUN_114__(PRI, PlayerOwner.PlayerReplicationInfo))
		{
			Canvas.DrawColor = LocalPlayerColorLow;			
		}
		else
		{
			Canvas.DrawColor = OtherPlayerColorLow;
		}
		// End:0x313
		if(__NFUN_130__(PRI.bIsSpectator, PRI.bWaitingPlayer))
		{
			Str = WaitingPlayerString;			
		}
		else
		{
			Str = PRI.GetLocationName();
		}
		Canvas.SetPos(XOffset, __NFUN_174__(TextY, PlayerFontLgYL));
		MyFont.DrawText(Canvas, Str);
		// End:0x405
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bSkipOrders), PRI.bBot), __NFUN_119__(PRI.Squad, none)))
		{
			Str = PRI.Squad.GetOrderStringFor(PRI);
			// End:0x405
			if(__NFUN_123__(Str, ""))
			{
				Canvas.SetPos(XOffset, __NFUN_174__(__NFUN_174__(TextY, PlayerFontLgYL), PlayerFontSmYL));
				MyFont.DrawText(Canvas, Str);
			}
		}
	}
	// End:0x434
	if(__NFUN_114__(PRI, PlayerOwner.PlayerReplicationInfo))
	{
		Canvas.DrawColor = LocalPlayerColorHigh;		
	}
	else
	{
		Canvas.DrawColor = OtherPlayerColorHigh;
	}
	Str = GetScoreOrStatus(PRI);
	Canvas.Font = PlayerFontLg;
	ReduceFontToFit(Canvas, Str, __NFUN_171__(PlayerScorePW, Canvas.ClipX), XL, YL);
	Canvas.SetPos(__NFUN_175__(__NFUN_174__(X, __NFUN_171__(PlayerScorePX, Canvas.ClipX)), __NFUN_172__(XL, float(2))), __NFUN_174__(Y, __NFUN_172__(__NFUN_175__(PlayerWindowH, YL), float(2))));
	MyFont.DrawText(Canvas, Str);
	Canvas.Font = PlayerFontMd;
	Str = __NFUN_112__(__NFUN_112__(string(PRI.Kills), "-"), string(int(PRI.Deaths)));
	Canvas.__NFUN_464__(Str, XL, YL);
	Canvas.SetPos(__NFUN_175__(__NFUN_174__(X, __NFUN_171__(PlayerKillsPX, Canvas.ClipX)), __NFUN_172__(XL, float(2))), __NFUN_174__(Y, __NFUN_172__(__NFUN_175__(PlayerWindowH, PlayerFontMdYL), float(2))));
	MyFont.DrawText(Canvas, Str);
	DrawPlayerNetInfo(Canvas, PRI, X, Y);
	return;
}
