Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuPerformanceAdvanced.Notify'
function Notify()
{
	local @NULL C;

	super(ShellMenuCW).Notify(C, E);
	switch(E)
	{
		// End:0x17D
		case 1:
			switch(C)
			{
				// End:0x34
				case InfiniteViewCheckbox:
					InfiniteViewCheckboxChanged();
					// End:0x17A
					break;
				// End:0x45
				case GenEndSlider:
					GenEndSliderChanged();
					// End:0x17A
					break;
				// End:0x56
				case SmokeSlider:
					SmokeSliderChanged();
					// End:0x17A
					break;
				// End:0x67
				case FireSlider:
					FireSliderChanged();
					// End:0x17A
					break;
				// End:0x78
				case BloodSpoutCheckbox:
					BloodSpoutCheckboxChanged();
					// End:0x17A
					break;
				// End:0x89
				case TextureDetailWorldSlider:
					TextureDetailWorldSliderChanged();
					// End:0x17A
					break;
				// End:0x9A
				case TextureDetailSkinSlider:
					TextureDetailSkinSliderChanged();
					// End:0x17A
					break;
				// End:0xAB
				case TextureDetailLightmapSlider:
					TextureDetailLightmapSliderChanged();
					// End:0x17A
					break;
				// End:0xBC
				case DecalSlider:
					DecalSliderChanged();
					// End:0x17A
					break;
				// End:0xCD
				case FluidSlider:
					FluidSliderChanged();
					// End:0x17A
					break;
				// End:0xDE
				case PawnSlider:
					PawnSliderChanged();
					// End:0x17A
					break;
				// End:0xEF
				case BodiesSlider:
					BodiesSliderChanged();
					// End:0x17A
					break;
				// End:0x100
				case RagdollSlider:
					RagdollSliderChanged();
					// End:0x17A
					break;
				// End:0x111
				case AnisotropyCombo:
					AnisotropyComboChanged();
					// End:0x17A
					break;
				// End:0x122
				case FOVSlider:
					FOVSliderChanged();
					// End:0x17A
					break;
				// End:0x133
				case DetailTextureCheckbox:
					DetailTextureCheckboxChanged();
					// End:0x17A
					break;
				// End:0x144
				case DismembermentCheckbox:
					DismembermentCheckBoxChanged();
					// End:0x17A
					break;
				// End:0x155
				case DismembermentPCheckbox:
					DismembermentPCheckBoxChanged();
					// End:0x17A
					break;
				// End:0x166
				case BoltonCheckbox:
					BoltonCheckBoxChanged();
					// End:0x17A
					break;
				// End:0x177
				case SimpleShadowsCheckbox:
					SimpleShadowsCheckboxChanged();
					// End:0x17A
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x1B4
			break;
		// End:0x1B1
		case 2:
			switch(C)
			{
				// End:0x19A
				case BackChoice:
					GoBack();
					// End:0x1AE
					break;
				// End:0x1AB
				case RestoreChoice:
					SetDefaultValues();
					// End:0x1AE
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x1B4
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
