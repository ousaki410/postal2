Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEditGamepad2.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0xD1
		case 1:
			switch(C)
			{
				// End:0x2B
				case MoveSpeedSlider:
				// End:0x33
				case MoveSenseSlider:
				// End:0x3B
				case MoveDeadZoneSlider:
				// End:0x4D
				case MoveInvertCheckbox:
					SliderChanged(0);
					// End:0xD1
					break;
				// End:0x55
				case StrafeSpeedSlider:
				// End:0x5D
				case StrafeDeadZoneSlider:
				// End:0x6F
				case StrafeInvertCheckbox:
					SliderChanged(1);
					// End:0xD1
					break;
				// End:0x77
				case LookYSpeedSlider:
				// End:0x7F
				case LookYDeadZoneSlider:
				// End:0x92
				case LookYInvertCheckbox:
					SliderChanged(2);
					// End:0xD1
					break;
				// End:0x9A
				case LookXSpeedSlider:
				// End:0xA2
				case LookXDeadZoneSlider:
				// End:0xB5
				case LookXInvertCheckbox:
					SliderChanged(3);
					// End:0xD1
					break;
				// End:0xBD
				case ResponsivenessSliderX:
				// End:0xCE
				case ResponsivenessSliderY:
					ResponsivenessSliderChanged();
					// End:0xD1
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
