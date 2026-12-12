Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.CallSubtitle'
event CallSubtitle()
{
	local @NULL Sound;

	// End:0x49C
	if(__NFUN_130__(__NFUN_130__(bAllowSubs, bEnableSubtitles), __NFUN_119__(SubtitleManager, none)))
	{
		lang = SubtitleLangIndex;
		ActorName = "";
		NameColor = SubtitleManager.DefaultNameColor;
		Priority = SubtitleManager.Priority[Index];
		SpeakerState = CheckSpeakerState(A);
		TextColor = SubtitleManager.DefaultColor;
		// End:0xA9
		if(__NFUN_154__(SpeakerState, 1))
		{
			TextColor = SubtitleManager.AppealForPlayerColor;			
		}
		else
		{
			// End:0xCC
			if(__NFUN_154__(SpeakerState, 2))
			{
				TextColor = SubtitleManager.EnemyColor;				
			}
			else
			{
				// End:0xEE
				if(__NFUN_154__(SpeakerState, 3))
				{
					// End:0xEB
					if(__NFUN_155__(Priority, 0))
					{
						Priority = 3;
					}					
				}
				else
				{
					// End:0x10A
					if(__NFUN_154__(SpeakerState, 4))
					{
						// End:0x107
						if(__NFUN_155__(Priority, 0))
						{
							return;
						}						
					}
					else
					{
						// End:0x12A
						if(__NFUN_154__(SpeakerState, 5))
						{
							TextColor = SubtitleManager.PlayerColor;
						}
					}
				}
			}
		}
		// End:0x173
		if(__NFUN_151__(SubtitleManager.Subtitle[Index].Text.Length, lang))
		{
			Text = SubtitleManager.Subtitle[Index].Text[lang];
		}
		// End:0x1E8
		if(__NFUN_130__(__NFUN_151__(SubtitleManager.DisplayTime[Index].Time.Length, lang), __NFUN_155__(SubtitleManager.DisplayTime[Index].Time[lang], 0)))
		{
			DisplayTime = float(SubtitleManager.DisplayTime[Index].Time[lang]);			
		}
		else
		{
			// End:0x22F
			if(__NFUN_155__(SubtitleManager.DisplayTime[Index].Time[0], 0))
			{
				DisplayTime = float(SubtitleManager.DisplayTime[Index].Time[0]);				
			}
			else
			{
				DisplayTime = __NFUN_174__(GetSoundDuration(Sound), float(2));
				// End:0x25F
				if(__NFUN_176__(DisplayTime, float(2)))
				{
					DisplayTime = 2.0000000;
				}
			}
		}
		// End:0x2AE
		if(__NFUN_130__(__NFUN_155__(Actorindex, -1), SubtitleManager.ActorTextColor[Actorindex] != nullColor))
		{
			TextColor = SubtitleManager.ActorTextColor[Actorindex];			
		}
		else
		{
			// End:0x2E9
			if(SubtitleManager.TextColor[Index] != nullColor)
			{
				TextColor = SubtitleManager.TextColor[Index];
			}
		}
		// End:0x338
		if(__NFUN_130__(__NFUN_155__(Actorindex, -1), SubtitleManager.ActorNameColor[Actorindex] != nullColor))
		{
			NameColor = SubtitleManager.ActorNameColor[Actorindex];			
		}
		else
		{
			// End:0x373
			if(SubtitleManager.NameColor[Index] != nullColor)
			{
				NameColor = SubtitleManager.NameColor[Index];
			}
		}
		// End:0x3D0
		if(__NFUN_130__(__NFUN_155__(Actorindex, -1), __NFUN_151__(SubtitleManager.ActorName[Actorindex].Text.Length, lang)))
		{
			ActorName = SubtitleManager.ActorName[Actorindex].Text[lang];			
		}
		else
		{
			// End:0x441
			if(__NFUN_130__(__NFUN_151__(SubtitleManager.SpeakerName[Index].Text.Length, lang), __NFUN_123__(SubtitleManager.SpeakerName[Index].Text[lang], "")))
			{
				ActorName = SubtitleManager.SpeakerName[Index].Text[lang];
			}
		}
		H = P2HUD(myHUD);
		// End:0x49C
		if(__NFUN_130__(__NFUN_119__(H, none), __NFUN_123__(Text, "")))
		{
			H.AddSubtitles(ActorName, Text, DisplayTime, NameColor, TextColor, Priority, lang);
		}
	}
	return;
}
