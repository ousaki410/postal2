Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuPerformanceAdvanced.LoadValues'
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
