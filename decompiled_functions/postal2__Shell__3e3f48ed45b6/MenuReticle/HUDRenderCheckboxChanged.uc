Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuReticle.HUDRenderCheckboxChanged'
function HUDRenderCheckboxChanged()
{
	// End:0xD2
	if(bUpdate)
	{
		// End:0x42
		if(__NFUN_129__(HUDRenderCheckbox.bChecked))
		{
			NoCustomReticlesCheckbox.bDisabled = true;
			NoCustomReticlesCheckbox.bChecked = false;			
		}
		else
		{
			NoCustomReticlesCheckbox.bDisabled = false;
			NoCustomReticlesCheckbox.bChecked = P2Player(GetPlayerOwner()).bNoCustomCrosshairs;
		}
		P2Player(GetPlayerOwner()).default.bHUDCrosshair = HUDRenderCheckbox.GetValue();
		P2Player(GetPlayerOwner()).bHUDCrosshair = HUDRenderCheckbox.GetValue();
		GetPlayerOwner().StaticSaveConfig();
	}
	UpdateReticleImage();
	return;
}
