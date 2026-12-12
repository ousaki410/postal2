Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuStart_TwoWeeks.Notify'
function Notify()
{
	local @NULL C;

	bUseSuper = true;
	switch(E)
	{
		// End:0x172
		case 2:
			switch(C)
			{
				// End:0x16C
				case StartChoice:
					StartURL = Class'PLGame.TWPGameInfo'.static.GetStartURL(true, SkipCheckbox.bChecked);
					StartGameInfo = Class'PLGame.TWPGameInfo';
					// End:0xB4
					if(__NFUN_132__(GetGameSingle().FinallyOver(), __NFUN_119__(DayCombo, none)))
					{
						StartGameURL = StartURL;
						bShouldForceMap = true;
						StartGame2(EnhancedCheckbox.GetValue());
						ShellRootWindow(Root).bLaunchedMultiplayer = false;						
					}
					else
					{
						ShellRootWindow(Root).bEnhancedMode = EnhancedCheckbox.GetValue();
						ShellRootWindow(Root).StartGameURL = StartURL;
						ShellRootWindow(Root).bNoEDWeapons = ClassicGameCheckbox.GetValue();
						ShellRootWindow(Root).bForceMap = SkipCheckbox.bChecked;
						SetDiff();
						// End:0x156
						if(PlatformIsSteamDeck())
						{
							GoToMenu(Class'shell.MenuImageKeys_SteamDeck');							
						}
						else
						{
							GoToMenu(Class'shell.MenuImageKeys');
						}
					}
					bUseSuper = false;
					// End:0x16F
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x175
			break;
		// End:0xFFFF
		default:
			break;
	}
	// End:0x18E
	if(bUseSuper)
	{
		super.Notify(C, E);
	}
	return;
}
