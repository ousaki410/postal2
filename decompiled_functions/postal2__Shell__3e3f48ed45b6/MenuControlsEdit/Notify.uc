Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x5E
		case 2:
			switch(C)
			{
				// End:0x34
				case BackChoice:
					GoBack();
					// End:0x5B
					break;
				// End:0x45
				case RestoreChoice:
					SetDefaultValues();
					// End:0x5B
					break;
				// End:0xFFFF
				default:
					SetNewBindingTarget(ShellInputControl(C));
					// End:0x5B
					break;
					break;
			}
			// End:0xE8
			break;
		// End:0x98
		case 6:
			// End:0x95
			if(__NFUN_114__(winFocused, none))
			{
				SetNewBindingTarget(ShellInputControl(C));
				SetNewBindingTarget(none);
				RemoveBindingForWidget(ShellInputControl(C));
			}
			// End:0xE8
			break;
		// End:0xC7
		case 9:
			switch(C)
			{
				// End:0xAC
				case BackChoice:
				// End:0xB7
				case RestoreChoice:
					// End:0xC4
					break;
				// End:0xFFFF
				default:
					SetNewBindingTarget(none);
					// End:0xC4
					break;
					break;
			}
			// End:0xE8
			break;
		// End:0xE5
		case 12:
			// End:0xE2
			if(__NFUN_119__(C, winFocused))
			{
				SetNewBindingTarget(none);
			}
			// End:0xE8
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
