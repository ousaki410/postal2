Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPerformanceAdvanced.LoadValues'
function LoadValues()
{
	local int Index;

	// End:0x620
	if(__NFUN_129__(bDefaultsStored))
	{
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
		aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.ViewportManager TextureDetailWorld";
		aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.ViewportManager TextureDetailTerrain";
		aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.ViewportManager TextureDetailSkin";
		aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.ViewportManager TextureDetailWeapon";
		aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.ViewportManager TextureDetailLightmap";
		aDefaultPaths[__NFUN_165__(iDef)] = "Engine.Projector bUseProjectors";
		aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo BodiesLifetimeMax";
		aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo LimbsLifetimeMax";
		aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo bEnableExplosionDismemberment";
		StoreDefaultValues();
		bDefaultsStored = true;
	}
	bUpdate = false;
	bAsk = false;
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo GeneralFogEnd")));
	GenEndSlider.SetValue(Units2Meters(val));
	InfiniteViewCheckbox.SetValue(__NFUN_180__(val, 50000.0000000));
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo FireDetail")));
	FireSlider.SetValue(val);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo SmokeDetail")));
	SmokeSlider.SetValue(val);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo BloodSpouts")));
	BloodSpoutCheckbox.SetValue(flag);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo SplatDetail")));
	DecalSlider.SetValue(val);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo FluidDetail")));
	FluidSlider.SetValue(val);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo SliderPawnGoal")));
	PawnSlider.SetValue(val);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo BodiesSliderMax")));
	BodiesSlider.SetValue(val);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player RagdollMax")));
	RagdollSlider.SetValue(val);
	AnisotropyCombo.Clear();
	Index = 0;
	J0x97D:

	// End:0x9AD [Loop If]
	if(__NFUN_150__(Index, 5))
	{
		AnisotropyCombo.AddItem(AnisotropyLevel[Index]);
		__NFUN_165__(Index);
		// [Loop Continue]
		goto J0x97D;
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
	Detail = GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.ViewportManager TextureDetailWorld"));
	val = float(DetailNameToVal(Detail));
	TextureDetailWorldSlider.SetValue(val);
	Detail = GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.ViewportManager TextureDetailSkin"));
	val = float(DetailNameToVal(Detail));
	TextureDetailSkinSlider.SetValue(val);
	Detail = GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.ViewportManager TextureDetailLightmap"));
	val = float(DetailNameToVal(Detail));
	TextureDetailLightmapSlider.SetValue(val);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.Projector bUseProjectors")));
	ProjectorsCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo bSimpleShadows")));
	SimpleShadowsCheckbox.SetValue(flag);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo BodiesLifetimeMax")));
	BodiesLifetimeSlider.SetValue(val);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo LimbsLifetimeMax")));
	LimbsLifetimeSlider.SetValue(val);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo bEnableExplosionDismemberment")));
	ExplosionDismembermentCheckbox.SetValue(flag);
	bUpdate = true;
	bAsk = true;
	return;
}
