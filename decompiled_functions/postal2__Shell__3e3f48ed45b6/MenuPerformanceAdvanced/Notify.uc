Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPerformanceAdvanced.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x221
		case 1:
			switch(C)
			{
				// End:0x34
				case InfiniteViewCheckbox:
					InfiniteViewCheckboxChanged();
					// End:0x21E
					break;
				// End:0x45
				case GenEndSlider:
					GenEndSliderChanged();
					// End:0x21E
					break;
				// End:0x56
				case SmokeSlider:
					SmokeSliderChanged();
					// End:0x21E
					break;
				// End:0x67
				case FireSlider:
					FireSliderChanged();
					// End:0x21E
					break;
				// End:0x78
				case BloodSpoutCheckbox:
					BloodSpoutCheckboxChanged();
					// End:0x21E
					break;
				// End:0x89
				case TextureDetailWorldSlider:
					TextureDetailWorldSliderChanged();
					// End:0x21E
					break;
				// End:0x9A
				case TextureDetailSkinSlider:
					TextureDetailSkinSliderChanged();
					// End:0x21E
					break;
				// End:0xAB
				case TextureDetailLightmapSlider:
					TextureDetailLightmapSliderChanged();
					// End:0x21E
					break;
				// End:0xBC
				case DecalSlider:
					DecalSliderChanged();
					// End:0x21E
					break;
				// End:0xCD
				case FluidSlider:
					FluidSliderChanged();
					// End:0x21E
					break;
				// End:0xDE
				case PawnSlider:
					PawnSliderChanged();
					// End:0x21E
					break;
				// End:0xEF
				case BodiesSlider:
					BodiesSliderChanged();
					// End:0x21E
					break;
				// End:0x100
				case RagdollSlider:
					RagdollSliderChanged();
					// End:0x21E
					break;
				// End:0x111
				case AnisotropyCombo:
					AnisotropyComboChanged();
					// End:0x21E
					break;
				// End:0x122
				case FOVSlider:
					FOVSliderChanged();
					// End:0x21E
					break;
				// End:0x133
				case DetailTextureCheckbox:
					DetailTextureCheckboxChanged();
					// End:0x21E
					break;
				// End:0x144
				case SimpleShadowsCheckbox:
					SimpleShadowsCheckboxChanged();
					// End:0x21E
					break;
				// End:0x155
				case DismembermentCheckbox:
					DismembermentCheckBoxChanged();
					// End:0x21E
					break;
				// End:0x166
				case DismembermentPCheckbox:
					DismembermentPCheckBoxChanged();
					// End:0x21E
					break;
				// End:0x177
				case BoltonCheckbox:
					BoltonCheckBoxChanged();
					// End:0x21E
					break;
				// End:0x1C1
				case BodiesLifetimeSlider:
					LifespanSliderChanged("Postal2Game.P2GameInfo BodiesLifetimeMax", BodiesLifetimeSlider.GetValue());
					// End:0x21E
					break;
				// End:0x20A
				case LimbsLifetimeSlider:
					LifespanSliderChanged("Postal2Game.P2GameInfo LimbsLifetimeMax", LimbsLifetimeSlider.GetValue());
					// End:0x21E
					break;
				// End:0x21B
				case ExplosionDismembermentCheckbox:
					ExplosionDismembermentCheckboxChanged();
					// End:0x21E
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x258
			break;
		// End:0x255
		case 2:
			switch(C)
			{
				// End:0x23E
				case BackChoice:
					GoBack();
					// End:0x252
					break;
				// End:0x24F
				case RestoreChoice:
					SetDefaultValues();
					// End:0x252
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x258
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
