// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLMenuPerformanceAdvanced.AnisotropyComboChanged

function AnisotropyComboChanged()
{
	local string SameRes;

	// End:0xAA
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.RenderDevice LevelOfAnisotropy"), AnisotropyCombo.GetValue()));
		SameRes = GetPlayerOwner().ConsoleCommand("GetCurrentRes");
		GetPlayerOwner().ConsoleCommand(__NFUN_112__("SetRes ", SameRes));
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.BloodSpoutCheckboxChanged

function BloodSpoutCheckboxChanged()
{
	local int val;

	// End:0x67
	if(bUpdate)
	{
		// End:0x22
		if(BloodSpoutCheckbox.bChecked)
		{
			val = 1;
		}
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo BloodSpouts"), string(val)));
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.BodiesSliderChanged

function BodiesSliderChanged()
{
	// End:0x5C
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo BodiesSliderMax"), string(BodiesSlider.GetValue())));
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.BoltonCheckBoxChanged

function BoltonCheckBoxChanged()
{
	// End:0x71
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "GameTypes.ChameleonPlus bUseExtendedBoltons"), string(BoltonCheckbox.bChecked)));
		ShowWarning(BoltonChangedWarningTitle, BoltonChangedWarningText);
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.CreateMenuContents

function CreateMenuContents()
{
	super(ShellMenuCW).CreateMenuContents();
	TitleAlign = 2;
	AddTitle(PerformanceTitleText, TitleFont, TitleAlign);
	ItemFont = 5;
	FireSlider = AddSlider(FireText, FireHelp, ItemFont, 0, 10);
	SmokeSlider = AddSlider(SmokeText, SmokeHelp, ItemFont, 0, 10);
	BloodSpoutCheckbox = AddCheckbox(BloodSpoutText, BloodSpoutHelp, ItemFont);
	DecalSlider = AddSlider(DecalText, DecalHelp, ItemFont, 0, 10);
	FluidSlider = AddSlider(FluidText, FluidHelp, ItemFont, 1, 11);
	bChangedPawnSlider = false;
	BodiesSlider = AddSlider(BodiesSliderText, BodiesSliderHelp, ItemFont, 0, 30);
	RagdollSlider = AddSlider(RagdollText, RagdollHelp, ItemFont, 0, 10);
	AnisotropyCombo = AddComboBox(AnisotropyText, AnisotropyHelp, ItemFont);
	FOVSlider = AddSlider(FOVText, FOVHelp, ItemFont, 80, 110);
	DetailTextureCheckbox = AddCheckbox(DetailTextureText, DetailTextureHelp, ItemFont);
	DismembermentCheckbox = AddCheckbox(DismembermentText, DismembermentHelp, ItemFont);
	DismembermentPCheckbox = AddCheckbox(DismembermentPText, DismembermentPHelp, ItemFont);
	BoltonCheckbox = AddCheckbox(BoltonText, BoltonHelp, ItemFont);
	RestoreChoice = AddChoice(RestoreText, RestoreHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	LoadValues();
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.DShadowCheckBoxChanged

function DShadowCheckBoxChanged()
{
	// End:0x7A
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.GameInfo bUseDynamicShadows"), string(DShadowCheckbox.bChecked)));
		// End:0x7A
		if(DShadowCheckbox.bChecked)
		{
			ShowWarning(PerformanceWarningTitle, PerformanceWarningText);
		}
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.DecalSliderChanged

function DecalSliderChanged()
{
	// End:0x58
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo SplatDetail"), string(DecalSlider.GetValue())));
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.DetailTextureCheckboxChanged

function DetailTextureCheckboxChanged()
{
	// End:0x63
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.RenderDevice DetailTextures"), string(DetailTextureCheckbox.bChecked)));
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.DismembermentCheckBoxChanged

function DismembermentCheckBoxChanged()
{
	// End:0x61
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bEnableDismemberment"), string(DismembermentCheckbox.bChecked)));
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.FOVSliderChanged

function FOVSliderChanged()
{
	// End:0x81
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.PlayerController DefaultFOV"), string(FOVSlider.GetValue())));
		GetPlayerOwner().ConsoleCommand(__NFUN_168__("fov", string(FOVSlider.GetValue())));
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.FireSliderChanged

function FireSliderChanged()
{
	// End:0x57
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo FireDetail"), string(FireSlider.GetValue())));
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.FluidSliderChanged

function FluidSliderChanged()
{
	// End:0x80
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo FluidDetail"), string(FluidSlider.GetValue())));
		// End:0x80
		if(__NFUN_180__(FluidSlider.GetValue(), float(11)))
		{
			ShowWarning(FluidSliderWarningTitle, FluidSliderWarningText);
		}
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.GenEndSliderChanged

function GenEndSliderChanged()
{
	local float fUnits;

	// End:0x1E8
	if(bUpdate)
	{
		fUnits = Meters2Units(GenEndSlider.GetValue());
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GeneralFogEnd"), string(fUnits)));
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GeneralFogStart"), string(__NFUN_171__(fUnits, 0.1500000))));
		fUnits = __NFUN_246__(__NFUN_171__(fUnits, 2.0000000), 8000.0000000, Meters2Units(200.0000000));
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo SniperFogEnd"), string(fUnits)));
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo SniperFogStart"), string(__NFUN_171__(fUnits, 0.1500000))));
		P2GameInfo(GetPlayerOwner().Level.Game).SetZoneFogPlanes();
		P2GameInfo(GetPlayerOwner().Level.Game).SetSniperZoneFog(GetPlayerOwner());
		bUpdate = false;
		InfiniteViewCheckbox.SetValue(false);
		bUpdate = true;
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.InfiniteViewCheckboxChanged

function InfiniteViewCheckboxChanged()
{
	// End:0x1C0
	if(bUpdate)
	{
		// End:0x1A0
		if(InfiniteViewCheckbox.bChecked)
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GeneralFogEnd"), string(50000.0000000)));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GeneralFogStart"), string(50000.0000000)));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo SniperFogEnd"), string(50000.0000000)));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo SniperFogStart"), string(50000.0000000)));
			ShowWarning(PerformanceWarningTitle, PerformanceWarningText);
			P2GameInfo(GetPlayerOwner().Level.Game).SetZoneFogPlanes();
			P2GameInfo(GetPlayerOwner().Level.Game).SetSniperZoneFog(GetPlayerOwner());			
		}
		else
		{
			GenEndSlider.SetValue(Units2Meters(8000.0000000));
			GenEndSliderChanged();
		}
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.LoadValues

function LoadValues()
{
	local int Index;

	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo GeneralFogStart";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo GeneralFogEnd";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo SniperFogStart";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo SniperFogEnd";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo SmokeDetail";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo FireDetail";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo BloodSpouts";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo SplatDetail";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo FluidDetail";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo SliderPawnGoal";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo BodiesSliderMax";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2Player RagdollMax";
	aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.RenderDevice LevelOfAnisotropy";
	aDefaultPaths[__NFUN_165__(iDef)] = "Engine.PlayerController DefaultFOV";
	aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.RenderDevice DetailTextures";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo bEnableDismemberment";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo bEnableDismembermentPhysics";
	aDefaultPaths[__NFUN_165__(iDef)] = "GameTypes.ChameleonPlus bUseExtendedBoltons";
	StoreDefaultValues();
	bUpdate = false;
	bAsk = false;
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo FireDetail")));
	FireSlider.SetValue(val);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo SmokeDetail")));
	SmokeSlider.SetValue(val);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo BloodSpouts")));
	BloodSpoutCheckbox.SetValue(__NFUN_181__(val, float(0)));
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo SplatDetail")));
	DecalSlider.SetValue(val);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo FluidDetail")));
	FluidSlider.SetValue(val);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo BodiesSliderMax")));
	BodiesSlider.SetValue(val);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player RagdollMax")));
	RagdollSlider.SetValue(val);
	AnisotropyCombo.Clear();
	Index = 0;
	J0x65E:

	// End:0x68E [Loop If]
	if(__NFUN_150__(Index, 5))
	{
		AnisotropyCombo.AddItem(AnisotropyLevel[Index]);
		__NFUN_165__(Index);
		// [Loop Continue]
		goto J0x65E;
	}
	AnisotropyCombo.SetValue(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.RenderDevice LevelOfAnisotropy")));
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController DefaultFOV")));
	FOVSlider.SetValue(val);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.RenderDevice DetailTextures")));
	DetailTextureCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo bEnableDismemberment")));
	DismembermentCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo bEnableDismembermentPhysics")));
	DismembermentPCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "GameTypes.ChameleonPlus bUseExtendedBoltons")));
	BoltonCheckbox.SetValue(flag);
	bUpdate = true;
	bAsk = true;
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.Meters2Units

function Meters2Units()
{
	local float fFogMeters;

	return __NFUN_171__(fFogMeters, 80.0000000);
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.Notify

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

// obj decompile PLShell.PLMenuPerformanceAdvanced.PawnSliderChanged

function PawnSliderChanged()
{
	// End:0x63
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo SliderPawnGoal"), string(PawnSlider.GetValue())));
		bChangedPawnSlider = true;
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.ProjectorsCheckboxChanged

function ProjectorsCheckboxChanged()
{
	local int val;

	// End:0x55
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.Projector bUseProjectors"), string(ProjectorsCheckbox.bChecked)));
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.RagdollSliderChanged

function RagdollSliderChanged()
{
	// End:0x55
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2Player RagdollMax"), string(RagdollSlider.GetValue())));
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.SmokeSliderChanged

function SmokeSliderChanged()
{
	// End:0x58
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo SmokeDetail"), string(SmokeSlider.GetValue())));
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.TextureDetailLightmapSliderChanged

function TextureDetailLightmapSliderChanged()
{
	local bool bDontSet;

	// End:0xF3
	if(bUpdate)
	{
		// End:0x66
		if(GetLevel().IsDemoBuild())
		{
			// End:0x66
			if(__NFUN_177__(TextureDetailLightmapSlider.GetValue(), float(2)))
			{
				MessageBox(LimitTexturesTitle, LimitTexturesText, 2, 3, 3);
				TextureDetailLightmapSlider.SetValue(2.0000000);
				bDontSet = true;
			}
		}
		// End:0xF3
		if(__NFUN_129__(bDontSet))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.ViewportManager TextureDetailLightmap"), DetailValToName(int(TextureDetailLightmapSlider.GetValue()))));
			GetPlayerOwner().ConsoleCommand("flush");
		}
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.TextureDetailSkinSliderChanged

function TextureDetailSkinSliderChanged()
{
	// End:0xEF
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.ViewportManager TextureDetailSkin"), DetailValToName(int(TextureDetailSkinSlider.GetValue()))));
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.ViewportManager TextureDetailWeapon"), DetailValToName(int(TextureDetailSkinSlider.GetValue()))));
		GetPlayerOwner().ConsoleCommand("flush");
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.TextureDetailWorldSliderChanged

function TextureDetailWorldSliderChanged()
{
	local bool bDontSet;

	// End:0x159
	if(bUpdate)
	{
		// End:0x66
		if(GetLevel().IsDemoBuild())
		{
			// End:0x66
			if(__NFUN_177__(TextureDetailWorldSlider.GetValue(), float(2)))
			{
				MessageBox(LimitTexturesTitle, LimitTexturesText, 2, 3, 3);
				TextureDetailWorldSlider.SetValue(2.0000000);
				bDontSet = true;
			}
		}
		// End:0x159
		if(__NFUN_129__(bDontSet))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.ViewportManager TextureDetailWorld"), DetailValToName(int(TextureDetailWorldSlider.GetValue()))));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.ViewportManager TextureDetailTerrain"), DetailValToName(int(TextureDetailWorldSlider.GetValue()))));
			GetPlayerOwner().ConsoleCommand("flush");
		}
	}
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.Units2Meters

function Units2Meters()
{
	local float fFogVal;

	return __NFUN_172__(fFogVal, 80.0000000);
	return;
}

// obj decompile PLShell.PLMenuPerformanceAdvanced.WorldDetailObjsCheckboxChanged

function WorldDetailObjsCheckboxChanged()
{
	// End:0x7A
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Engine.GameInfo bGameHighDetail"), string(WorldDetailObjsCheckbox.bChecked)));
		// End:0x7A
		if(__NFUN_242__(WorldDetailObjsCheckbox.bChecked, false))
		{
			ShowWarning(WorldDetailObjsWarningTitle, WorldDetailObjsWarningText);
		}
	}
	return;
}
