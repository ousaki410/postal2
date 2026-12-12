Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAudio.SubtitlesLanguageChanged'
function SubtitlesLanguageChanged()
{
	local string NewSubtitlesLanguage;

	// End:0x301
	if(bUpdate)
	{
		NewSubtitlesLanguage = SubtitlesLanguageCombo.GetValue();
		// End:0x7A
		if(__NFUN_122__(NewSubtitlesLanguage, SubtitlesLanguages[0]))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.PlayerController SubtitleLangIndex"), "0"));			
		}
		else
		{
			// End:0xD6
			if(__NFUN_122__(NewSubtitlesLanguage, SubtitlesLanguages[1]))
			{
				GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.PlayerController SubtitleLangIndex"), "1"));				
			}
			else
			{
				// End:0x133
				if(__NFUN_122__(NewSubtitlesLanguage, SubtitlesLanguages[2]))
				{
					GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.PlayerController SubtitleLangIndex"), "2"));					
				}
				else
				{
					// End:0x190
					if(__NFUN_122__(NewSubtitlesLanguage, SubtitlesLanguages[3]))
					{
						GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.PlayerController SubtitleLangIndex"), "3"));						
					}
					else
					{
						// End:0x1ED
						if(__NFUN_122__(NewSubtitlesLanguage, SubtitlesLanguages[4]))
						{
							GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.PlayerController SubtitleLangIndex"), "4"));							
						}
						else
						{
							// End:0x24A
							if(__NFUN_122__(NewSubtitlesLanguage, SubtitlesLanguages[5]))
							{
								GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.PlayerController SubtitleLangIndex"), "5"));								
							}
							else
							{
								// End:0x2A7
								if(__NFUN_122__(NewSubtitlesLanguage, SubtitlesLanguages[6]))
								{
									GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.PlayerController SubtitleLangIndex"), "6"));									
								}
								else
								{
									// End:0x301
									if(__NFUN_122__(NewSubtitlesLanguage, SubtitlesLanguages[7]))
									{
										GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.PlayerController SubtitleLangIndex"), "7"));
									}
								}
							}
						}
					}
				}
			}
		}
	}
	return;
}
