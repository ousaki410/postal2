Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuReticle.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x27
		case 10:
			bDrag = true;
			// End:0x135
			break;
		// End:0x6E
		case 2:
			switch(C)
			{
				// End:0x44
				case BackChoice:
					GoBack();
					// End:0x6B
					break;
				// End:0x55
				case RestoreChoice:
					SetDefaultValues();
					// End:0x6B
					break;
				// End:0x68
				case CrosshairGroupCombo:
					bDrag = false;
					// End:0x6B
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x135
			break;
		// End:0x132
		case 1:
			switch(C)
			{
				// End:0x8B
				case ReticleTypeSlider:
					ReticleTypeSliderChanged();
					// End:0x12F
					break;
				// End:0x9C
				case ReticleAlphaSlider:
					ReticleAlphaSliderChanged();
					// End:0x12F
					break;
				// End:0xAD
				case ReticleEnabledCheckbox:
					ReticleEnabledCheckboxChanged();
					// End:0x12F
					break;
				// End:0xBE
				case HUDRenderCheckbox:
					HUDRenderCheckboxChanged();
					// End:0x12F
					break;
				// End:0xCF
				case NoCustomReticlesCheckbox:
					NoCustomReticlesCheckboxChanged();
					// End:0x12F
					break;
				// End:0xE0
				case ReticleRedSlider:
					ReticleRedSliderChanged();
					// End:0x12F
					break;
				// End:0xF1
				case ReticleGreenSlider:
					ReticleGreenSliderChanged();
					// End:0x12F
					break;
				// End:0x102
				case ReticleBlueSlider:
					ReticleBlueSliderChanged();
					// End:0x12F
					break;
				// End:0x113
				case ReticleSizeSlider:
					ReticleSizeSliderChanged();
					// End:0x12F
					break;
				// End:0x12C
				case CrosshairGroupCombo:
					bDrag = false;
					CrosshairGroupChanged();
					// End:0x12F
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x135
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
