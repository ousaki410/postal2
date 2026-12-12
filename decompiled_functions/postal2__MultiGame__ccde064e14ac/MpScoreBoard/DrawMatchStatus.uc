Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.DrawMatchStatus'
function DrawMatchStatus()
{
	local @NULL Canvas;

	// End:0x5C
	if(__NFUN_130__(__NFUN_119__(PlayerOwner.GameReplicationInfo.Winner, none), PlayerOwner.GameReplicationInfo.Winner.bDeleteMe))
	{
		PlayerOwner.GameReplicationInfo.Winner = none;
	}
	// End:0x8C
	if(__NFUN_119__(PlayerOwner.GameReplicationInfo.Winner, none))
	{
		DrawWinner(Canvas, Y);		
	}
	else
	{
		// End:0x406
		if(__NFUN_130__(__NFUN_114__(PlayerOwner.Pawn, none), __NFUN_129__(PlayerOwner.PlayerReplicationInfo.bOnlySpectator)))
		{
			// End:0x1BB
			if(__NFUN_130__(__NFUN_119__(GRI, none), GRI.bMatchHasBegun))
			{
				// End:0x16E
				if(PlayerOwner.IsDead())
				{
					// End:0x12F
					if(__NFUN_130__(__NFUN_119__(PlayerOwner.PlayerReplicationInfo, none), PlayerOwner.PlayerReplicationInfo.bOutOfLives))
					{
						Str = OutFireText;						
					}
					else
					{
						Str = DeadFireText;
						// End:0x16B
						if(__NFUN_130__(__NFUN_119__(P2Player(PlayerOwner), none), P2Player(PlayerOwner).bMpHints))
						{
							bShowToggleTip = true;
						}
					}					
				}
				else
				{
					// End:0x1AD
					if(__NFUN_130__(__NFUN_119__(PlayerOwner.PlayerReplicationInfo, none), PlayerOwner.PlayerReplicationInfo.bWaitingPlayer))
					{
						Str = WaitingToSpawn;						
					}
					else
					{
						Str = InitialViewingString;
					}
				}				
			}
			else
			{
				// End:0x22F
				if(bIncludeStartup)
				{
					// End:0x224
					if(__NFUN_152__(int(MpPlayer(PlayerOwner).MostRecentStartupStage), 1))
					{
						Str = Class'MultiBase.StartupMessage'.static.GetString(PlayerOwner, int(MpPlayer(PlayerOwner).MostRecentStartupStage), MpPlayer(PlayerOwner).PlayerReplicationInfo);						
					}
					else
					{
						Str = StartFireText;
					}
				}
			}
			Canvas.Style = 1;
			Canvas.bCenter = true;
			Canvas.Font = MyFont.GetFont(2, false, Canvas.ClipX);
			Canvas.DrawColor = GeneralTextColor;
			Canvas.__NFUN_464__(Str, XL, YL);
			Canvas.SetPos(0.0000000, Y);
			MyFont.TextColor = GeneralTextColor;
			MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_172__(Canvas.ClipX, float(2)), Y, Str, 2, false, 2);
			// End:0x403
			if(bShowToggleTip)
			{
				Canvas.bCenter = true;
				Canvas.Font = MyFont.GetFont(0, false, Canvas.ClipX);
				Canvas.DrawColor = GeneralTextColor;
				Canvas.SetPos(0.0000000, __NFUN_174__(Y, YL));
				MyFont.TextColor = GeneralTextColor;
				MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_172__(Canvas.ClipX, float(2)), __NFUN_174__(Y, __NFUN_171__(YL, 1.2500000)), Str, 0, false, 2);
			}			
		}
		else
		{
			// End:0x421
			if(__NFUN_129__(bCriticalOnly))
			{
				DrawVictoryConditions(Canvas, Y);
			}
		}
	}
	return;
}
