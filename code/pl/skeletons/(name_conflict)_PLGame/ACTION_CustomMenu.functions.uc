// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.ACTION_CustomMenu.InitActionFor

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
