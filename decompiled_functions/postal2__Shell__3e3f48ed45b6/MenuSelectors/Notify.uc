Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuSelectors.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x8F
		case 1:
			switch(C)
			{
				// End:0x34
				case SelectorCheckbox:
					SelectorCheckboxChanged();
					// End:0x8F
					break;
				// End:0x45
				case InvSelectorCheckbox:
					InvSelectorCheckboxChanged();
					// End:0x8F
					break;
				// End:0x56
				case SelectorFullCheckbox:
					SelectorFullCheckboxChanged();
					// End:0x8F
					break;
				// End:0x67
				case SelectorSwitchCheckbox:
					SelectorSwitchCheckboxChanged();
					// End:0x8F
					break;
				// End:0x78
				case WSelectorCombo:
					WSelectorComboChanged();
					// End:0x8F
					break;
				// End:0x8C
				case ISelectorCombo:
					ISelectorComboChanged();
					// End:0x8F
					break;
					// End:0x8F
					break;
				// End:0xFFFF
				default:
					break;
			}
		// End:0xC3
		case 2:
			switch(C)
			{
				// End:0xAC
				case RestoreChoice:
					SetDefaultValues();
					// End:0xC0
					break;
				// End:0xBD
				case BackChoice:
					GoBack();
					// End:0xC0
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xC6
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
