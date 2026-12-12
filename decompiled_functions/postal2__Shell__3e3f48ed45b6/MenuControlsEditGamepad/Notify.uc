Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEditGamepad.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x7A
		case 1:
			switch(C)
			{
				// End:0x2B
				case MouseYSpeedSlider:
				// End:0x3C
				case MouseYInvertCheckbox:
					MouseYSpeedSliderChanged();
					// End:0x7A
					break;
				// End:0x4D
				case MouseYDeadZoneSlider:
					MouseYDeadZoneSliderChanged();
					// End:0x7A
					break;
				// End:0x55
				case MouseXSpeedSlider:
				// End:0x66
				case MouseXInvertCheckbox:
					MouseXSpeedSliderChanged();
					// End:0x7A
					break;
				// End:0x77
				case MouseXDeadZoneSlider:
					MouseXDeadZoneSliderChanged();
					// End:0x7A
					break;
				// End:0xFFFF
				default:
					break;
			}
		// End:0xFFFF
		default:
			return;
			break;
	}
}
