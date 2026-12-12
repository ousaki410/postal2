Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuReticle.SetDefaultValues'
function SetDefaultValues()
{
	local string GetRender;

	GetRender = CrosshairGroupCombo.GetValue();
	ReticleTypeSlider.SetValue(2.0000000);
	ReticleAlphaSlider.SetValue(7.0000000);
	ReticleEnabledCheckbox.SetValue(true);
	HUDRenderCheckbox.SetValue(true);
	NoCustomReticlesCheckbox.SetValue(false);
	// End:0xD1
	if(__NFUN_122__(GetRender, CrosshairGroup[1]))
	{
		ReticleRedSlider.SetValue(8.0000000);
		ReticleGreenSlider.SetValue(15.0000000);
		ReticleBlueSlider.SetValue(8.0000000);
		ReticleSizeSlider.SetValue(4.0000000);		
	}
	else
	{
		ReticleRedSlider.SetValue(15.0000000);
		ReticleGreenSlider.SetValue(15.0000000);
		ReticleBlueSlider.SetValue(15.0000000);
		ReticleSizeSlider.SetValue(4.0000000);
	}
	return;
}
