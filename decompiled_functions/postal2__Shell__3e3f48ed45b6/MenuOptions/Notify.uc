Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuOptions.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x144
		case 2:
			// End:0x141
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x3F
					case BackChoice:
						GoBack();
						// End:0x141
						break;
					// End:0x55
					case VideoChoice:
						GoToMenu(Class'Shell.MenuVideo');
						// End:0x141
						break;
					// End:0x6B
					case AudioChoice:
						GoToMenu(Class'Shell.MenuAudio');
						// End:0x141
						break;
					// End:0x81
					case ControlsChoice:
						GoToMenu(Class'Shell.MenuControls');
						// End:0x141
						break;
					// End:0x97
					case GameChoice:
						GoToMenu(Class'Shell.MenuGameSettings');
						// End:0x141
						break;
					// End:0xAD
					case AchChoice:
						GoToMenu(Class'Shell.MenuAchievementList');
						// End:0x141
						break;
					// End:0xE8
					case ClassicChoice:
						GoToWindow(Root.CreateWindow(Class'Shell.xPatchWindow', 0.0000000, 0.0000000, 1.0000000, 1.0000000, self, true));
						// End:0x141
						break;
					// End:0xFE
					case PerformanceChoice:
						GoToMenu(Class'Shell.MenuPerformanceAdvanced');
						// End:0x141
						break;
					// End:0x10F
					case CreditsChoice:
						RollCredits();
						// End:0x141
						break;
					// End:0x125
					case UnlockedChoice:
						GoToMenu(Class'Shell.MenuHolidays');
						// End:0x141
						break;
					// End:0x13E
					case PurgeChoice:
						GoToMenu(Class'Shell.MenuPurgeWorkshopConfirmation');
						// End:0x141
						break;
						// End:0x141
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0x147
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x141! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
