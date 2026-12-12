Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuAudio.SubtitlesLanguageChanged'
function SubtitlesLanguageChanged()
{
	local string NewSubtitlesLanguage;

	// End:0x130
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
				GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.PlayerController SubtitleLangIndex"), "3"));				
			}
			else
			{
				// End:0x130
				if(__NFUN_122__(NewSubtitlesLanguage, SubtitlesLanguages[2]))
				{
					GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.PlayerController SubtitleLangIndex"), "4"));
				}
			}
		}
	}
	return;
}
