Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuInput.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0xB1
		case 1:
			switch(C)
			{
				// End:0x34
				case SenseInGameSlider:
					SenseInGameSliderChanged();
					// End:0xAE
					break;
				// End:0x45
				case AutoSlopeCheckbox:
					AutoSlopeCheckboxChanged();
					// End:0xAE
					break;
				// End:0x56
				case InvertMouseCheckbox:
					InvertMouseCheckboxChanged();
					// End:0xAE
					break;
				// End:0x67
				case MouseSmoothCheckbox:
					MouseSmoothCheckboxChanged();
					// End:0xAE
					break;
				// End:0x78
				case EnableJoystickCheckbox:
					EnableJoystickCheckboxChanged();
					// End:0xAE
					break;
				// End:0x89
				case EnableXJoystickCheckbox:
					EnableXJoystickCheckboxChanged();
					// End:0xAE
					break;
				// End:0x9A
				case EnableXJoystickCheckboxLinux:
					EnableXJoystickCheckboxChangedLinux();
					// End:0xAE
					break;
				// End:0xAB
				case JoystickTypeCombo:
					JoystickTypeComboChanged();
					// End:0xAE
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xE8
			break;
		// End:0xE5
		case 2:
			switch(C)
			{
				// End:0xCE
				case BackChoice:
					GoBack();
					// End:0xE2
					break;
				// End:0xDF
				case RestoreChoice:
					SetDefaultValues();
					// End:0xE2
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xE8
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
