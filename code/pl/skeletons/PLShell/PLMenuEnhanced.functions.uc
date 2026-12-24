// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLMenuEnhanced.Notify

function Notify()
{
	local @NULL C;

	super(ShellMenuCW).Notify(C, E);
	switch(E)
	{
		// End:0x69
		case 2:
			switch(C)
			{
				// End:0x34
				case BackChoice:
					GoBack();
					// End:0x66
					break;
				// End:0x63
				case StartChoice:
					// End:0x55
					if(__NFUN_119__(PickStartMenu, none))
					{
						JumpToMenu(PickStartMenu);						
					}
					else
					{
						JumpToMenu(Class'PLShell.PLMenuStart');
					}
					// End:0x66
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x6C
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
