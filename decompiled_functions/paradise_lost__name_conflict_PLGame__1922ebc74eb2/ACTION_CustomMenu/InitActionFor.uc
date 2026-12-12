Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.ACTION_CustomMenu.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	P = GetPlayer(C);
	Menu = KaraokeMenu(P.Player.InteractionMaster.AddInteraction("PLGame.KaraokeMenu", P.Player));
	// End:0x1E2
	if(__NFUN_119__(Menu, none))
	{
		Menu.Buttons.Length = __NFUN_146__(Buttons.Length, 1);
		Menu.SongInfos.Length = ButtonEvents.Length;
		i = 0;
		J0xA0:

		// End:0x162 [Loop If]
		if(__NFUN_150__(i, Buttons.Length))
		{
			Menu.Buttons[i] = Buttons[i];
			Menu.SongInfos[i].EventName = ButtonEvents[i];
			// End:0x158
			if(__NFUN_150__(i, ButtonConditions.Length))
			{
				// End:0x157
				foreach C.__NFUN_313__(Class'FPSGame.TriggeredCondition', t, ButtonConditions[i])
				{
					Menu.SongInfos[i].SongDisabled = t.bEnabled;
					// End:0x157
					break;					
				}				
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xA0;
		}
		Menu.Buttons[i] = CancelButton;
		// End:0x1DF
		if(__NFUN_151__(DisableSound.Length, 0))
		{
			Menu.DisabledSound.Length = DisableSound.Length;
			i = 0;
			J0x1A5:

			// End:0x1DF [Loop If]
			if(__NFUN_150__(i, DisableSound.Length))
			{
				Menu.DisabledSound[i] = DisableSound[i];
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x1A5;
			}
		}		
	}
	else
	{
		__NFUN_232__(__NFUN_168__(string(self), "Failed to initialize karaoke menu!"));
	}
	return false;
	return;
}
