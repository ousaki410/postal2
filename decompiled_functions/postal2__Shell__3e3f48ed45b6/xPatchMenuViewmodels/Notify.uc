Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchMenuViewmodels.Notify'
function Notify()
{
	local @NULL C;

	super(MenuPerformanceAdvanced).Notify(C, E);
	switch(E)
	{
		// End:0xAF
		case 1:
			switch(C)
			{
				// End:0x34
				case OverwriteCheckbox:
					OverwriteCheckboxChanged();
					// End:0xAC
					break;
				// End:0x45
				case WeaponBobSlider:
					WeaponBobSliderChanged();
					// End:0xAC
					break;
				// End:0x56
				case WeaponGlowSlider:
					WeaponGlowSliderChanged();
					// End:0xAC
					break;
				// End:0x67
				case WeaponFOVSlider:
					WeaponFOVSliderChanged();
					// End:0xAC
					break;
				// End:0x7D
				case WeaponOffsetSliderX:
					WeaponOffsetSliderChanged('X');
					// End:0xAC
					break;
				// End:0x93
				case WeaponOffsetSliderY:
					WeaponOffsetSliderChanged('Y');
					// End:0xAC
					break;
				// End:0xA9
				case WeaponOffsetSliderZ:
					WeaponOffsetSliderChanged('Z');
					// End:0xAC
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xB2
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
