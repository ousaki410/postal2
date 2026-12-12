Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuReticle.LoadValues'
function LoadValues()
{
	local int iVal;

	bUpdate = false;
	iVal = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player ReticleNum")));
	ReticleTypeSlider.SetValue(float(iVal));
	iVal = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player ReticleAlpha")));
	iVal = int(__NFUN_172__(__NFUN_171__(float(iVal), 10.0000000), 128.0000000));
	ReticleAlphaSlider.SetValue(float(iVal));
	bVal = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player bEnableReticle")));
	ReticleEnabledCheckbox.SetValue(bVal);
	bVal = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player bHUDCrosshair")));
	HUDRenderCheckbox.SetValue(bVal);
	bVal = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player bNoCustomCrosshairs")));
	NoCustomReticlesCheckbox.SetValue(bVal);
	CrosshairGroupCombo.Clear();
	iVal = 0;
	J0x1FB:

	// End:0x22B [Loop If]
	if(__NFUN_150__(iVal, 2))
	{
		CrosshairGroupCombo.AddItem(CrosshairGroup[iVal]);
		__NFUN_165__(iVal);
		// [Loop Continue]
		goto J0x1FB;
	}
	CrosshairGroupCombo.SetValue(CrosshairGroup[GroupVal]);
	iVal = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player ReticleRed")));
	iVal = int(__NFUN_172__(__NFUN_171__(float(iVal), 15.0000000), 255.0000000));
	ReticleRedSlider.SetValue(float(iVal));
	iVal = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player ReticleGreen")));
	iVal = int(__NFUN_172__(__NFUN_171__(float(iVal), 15.0000000), 255.0000000));
	ReticleGreenSlider.SetValue(float(iVal));
	iVal = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player ReticleBlue")));
	iVal = int(__NFUN_172__(__NFUN_171__(float(iVal), 15.0000000), 255.0000000));
	ReticleBlueSlider.SetValue(float(iVal));
	fVal = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player ReticleSize")));
	fVal = __NFUN_172__(__NFUN_171__(fVal, 8.0000000), 2.0000000);
	ReticleSizeSlider.SetValue(fVal);
	bUpdate = true;
	return;
}
