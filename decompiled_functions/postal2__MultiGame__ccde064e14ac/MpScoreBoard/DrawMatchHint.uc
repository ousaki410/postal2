Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.DrawMatchHint'
function DrawMatchHint()
{
	local @NULL Canvas;

	// End:0x43A
	if(__NFUN_130__(__NFUN_119__(P2Player(PlayerOwner), none), P2Player(PlayerOwner).bMpHints))
	{
		GetMatchHint();
		// End:0x43A
		if(__NFUN_132__(__NFUN_123__(MatchHintText1, ""), __NFUN_123__(MatchHintText2, "")))
		{
			// End:0x69
			if(__NFUN_119__(PlayerOwner.GameReplicationInfo.Winner, none))
			{				
			}
			else
			{
				// End:0x188
				if(__NFUN_130__(__NFUN_114__(PlayerOwner.Pawn, none), __NFUN_129__(PlayerOwner.PlayerReplicationInfo.bOnlySpectator)))
				{
					// End:0x153
					if(__NFUN_130__(__NFUN_119__(GRI, none), GRI.bMatchHasBegun))
					{
						// End:0x114
						if(PlayerOwner.IsDead())
						{
							// End:0x101
							if(__NFUN_130__(__NFUN_119__(PlayerOwner.PlayerReplicationInfo, none), PlayerOwner.PlayerReplicationInfo.bOutOfLives))
							{								
							}
							else
							{
								bShowHint = true;
								bShowUseNextTip = true;
							}							
						}
						else
						{
							// End:0x150
							if(__NFUN_130__(__NFUN_119__(PlayerOwner.PlayerReplicationInfo, none), PlayerOwner.PlayerReplicationInfo.bWaitingPlayer))
							{
								bShowHint = true;								
							}
						}						
					}
					else
					{
						// End:0x16F
						if(bIncludeStartup)
						{
							bShowUseNextTip = true;
							bShowHint = true;							
						}
						else
						{
							// End:0x188
							if(bCriticalOnly)
							{
								bShowUseNextTip = true;
								bShowHint = true;
							}
						}
					}
				}
			}
			// End:0x352
			if(bShowHint)
			{
				Canvas.Style = 1;
				Canvas.bCenter = true;
				Canvas.Font = MyFont.GetFont(2, false, Canvas.ClipX);
				Canvas.DrawColor = GeneralTextColor;
				Canvas.__NFUN_464__(MatchHintText1, XL, YL);
				// End:0x239
				if(__NFUN_123__(MatchHintText2, ""))
				{
					Canvas.SetPos(0.0000000, Y);					
				}
				else
				{
					Canvas.SetPos(0.0000000, __NFUN_174__(Y, __NFUN_172__(YL, float(2))));
				}
				MyFont.TextColor = GeneralTextColor;
				MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_172__(Canvas.ClipX, float(2)), __NFUN_174__(Y, __NFUN_171__(YL, 0.4000000)), MatchHintText1, 2, false, 2);
				// End:0x352
				if(__NFUN_123__(MatchHintText2, ""))
				{
					Canvas.SetPos(0.0000000, __NFUN_174__(Y, YL));
					MyFont.TextColor = GeneralTextColor;
					MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_172__(Canvas.ClipX, float(2)), __NFUN_174__(Y, YL), MatchHintText2, 2, false, 2);
				}
			}
			// End:0x43A
			if(bShowUseNextTip)
			{
				Canvas.bCenter = true;
				Canvas.Font = MyFont.GetFont(0, false, Canvas.ClipX);
				Canvas.DrawColor = GeneralTextColor;
				Canvas.SetPos(0.0000000, __NFUN_174__(Y, __NFUN_171__(float(2), YL)));
				MyFont.TextColor = GeneralTextColor;
				MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_172__(Canvas.ClipX, float(2)), __NFUN_174__(Y, __NFUN_171__(2.5000000, YL)), ForNextText, 0, false, 2);
			}
		}
	}
	return;
}
