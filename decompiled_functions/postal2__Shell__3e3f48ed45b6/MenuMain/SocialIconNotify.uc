Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuMain.SocialIconNotify'
function SocialIconNotify()
{
	local @NULL C;

	switch(E)
	{
		// End:0x133
		case 2:
			switch(C)
			{
				// End:0x48
				case FacebookIcon:
					Error = GetPlayerOwner().Player.InteractionMaster.LaunchSocialNetwork(0);
					// End:0xF5
					break;
				// End:0x7D
				case TwitterIcon:
					Error = GetPlayerOwner().Player.InteractionMaster.LaunchSocialNetwork(1);
					// End:0xF5
					break;
				// End:0xB2
				case WebsiteIcon:
					Error = GetPlayerOwner().Player.InteractionMaster.LaunchSocialNetwork(2);
					// End:0xF5
					break;
				// End:0xD2
				case ParadiseLostIcon:
					GetLevel().SteamViewStorePage(360960);
					// End:0xF5
					break;
				// End:0xF2
				case Postal4Icon:
					GetLevel().SteamViewStorePage(707030);
					// End:0xF5
					break;
				// End:0xFFFF
				default:
					break;
			}
			ShellLookAndFeel(LookAndFeel).PlayThisLocalSound(self, ShellLookAndFeel(LookAndFeel).ClickSound, ShellLookAndFeel(LookAndFeel).ClickVolume);
			// End:0x233
			break;
		// End:0x208
		case 12:
			switch(C)
			{
				// End:0x155
				case FacebookIcon:
					HintText = FacebookText;
					// End:0x1B0
					break;
				// End:0x16B
				case TwitterIcon:
					HintText = TwitterText;
					// End:0x1B0
					break;
				// End:0x181
				case WebsiteIcon:
					HintText = WebsiteText;
					// End:0x1B0
					break;
				// End:0x197
				case ParadiseLostIcon:
					HintText = ParadiseLostText;
					// End:0x1B0
					break;
				// End:0x1AD
				case Postal4Icon:
					HintText = Postal4Text;
					// End:0x1B0
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x1EC
			if(__NFUN_130__(__NFUN_119__(HintItem, none), __NFUN_123__(HintText, "")))
			{
				HintItem.SetText(HintText);
				HintItem.ShowWindow();
			}
			ShellLookAndFeel(LookAndFeel).PlayEnterSound(C);
			// End:0x233
			break;
		// End:0x230
		case 9:
			HintItem.SetText("");
			HintItem.HideWindow();
			// End:0x233
			break;
		// End:0xFFFF
		default:
			break;
	}
	// End:0x25C
	if(__NFUN_123__(Error, ""))
	{
		MessageBox(SocialLaunchFailedTitle, __NFUN_168__(SocialLaunchFailedText, Error), 2, 3, 3);
	}
	return;
}
