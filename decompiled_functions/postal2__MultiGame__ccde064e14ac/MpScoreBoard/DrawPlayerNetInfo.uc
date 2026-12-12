Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.DrawPlayerNetInfo'
function DrawPlayerNetInfo()
{
	local @NULL Canvas;

	// End:0x26F
	if(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)))
	{
		// End:0x48
		if(__NFUN_114__(PRI, PlayerOwner.PlayerReplicationInfo))
		{
			Canvas.DrawColor = LocalPlayerColorLow;			
		}
		else
		{
			Canvas.DrawColor = OtherPlayerColorLow;
		}
		Canvas.Style = 5;
		Canvas.bCenter = false;
		Canvas.Font = PlayerFontSm;
		NetRows = __NFUN_249__(int(__NFUN_172__(PlayerClientH, PlayerFontSmYL)), 2);
		CenterY = __NFUN_174__(Y, __NFUN_172__(__NFUN_175__(PlayerWindowH, __NFUN_171__(float(NetRows), PlayerFontSmYL)), float(2)));
		Canvas.SetPos(__NFUN_174__(X, __NFUN_171__(Canvas.ClipX, PlayerNetPX)), CenterY);
		// End:0x12F
		if(__NFUN_129__(PRI.bBot))
		{
			Str = string(PRI.Ping);			
		}
		else
		{
			Str = "--";
		}
		MyFont.DrawText(Canvas, __NFUN_168__(PingString, Str));
		__NFUN_184__(CenterY, PlayerFontSmYL);
		// End:0x26F
		if(__NFUN_151__(NetRows, 1))
		{
			Seconds = int(__NFUN_175__(__NFUN_174__(Level.TimeSeconds, float(PlayerOwner.PlayerReplicationInfo.StartTime)), float(PRI.StartTime)));
			Hours = __NFUN_145__(Seconds, 3600);
			__NFUN_162__(Seconds, __NFUN_144__(Hours, 3600));
			Minutes = __NFUN_145__(Seconds, 60);
			__NFUN_162__(Seconds, __NFUN_144__(Minutes, 60));
			Str = __NFUN_112__(__NFUN_112__(TwoDigitString(Minutes), ":"), TwoDigitString(Seconds));
			Canvas.SetPos(__NFUN_174__(X, __NFUN_171__(Canvas.ClipX, PlayerNetPX)), CenterY);
			MyFont.DrawText(Canvas, Str);
			__NFUN_184__(CenterY, PlayerFontSmYL);
		}
	}
	return;
}
