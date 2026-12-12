Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuReticle.CreateMenuContents'
function CreateMenuContents()
{
	GroupVal = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player ReticleGroup")));
	CustomIsNotNone = P2Player(GetPlayerOwner()).IsCustomReticle();
	super.CreateMenuContents();
	ReticleEnabledCheckbox = AddCheckbox(ReticleEnabledText, ReticleEnabledHelp, ItemFont);
	HUDRenderCheckbox = AddCheckbox(HUDRenderText, HUDRenderHelp, ItemFont);
	NoCustomReticlesCheckbox = AddCheckbox(NoCustomReticlesText, NoCustomReticlesHelp, ItemFont);
	CrosshairGroupCombo = AddComboBox(CrosshairGroupText, CrosshairGroupHelp, ItemFont);
	// End:0xFF
	if(__NFUN_154__(GroupVal, 0))
	{
		ReticleTypeSlider = AddSlider(ReticleTypeText, ReticleTypeHelp, ItemFont, 0, __NFUN_147__(9, 1));		
	}
	else
	{
		ReticleTypeSlider = AddSlider(ReticleTypeText, ReticleTypeHelp, ItemFont, 0, __NFUN_147__(8, 1));
	}
	ReticleAlphaSlider = AddSlider(ReticleAlphaText, ReticleAlphaHelp, ItemFont, 1, 10);
	ReticleSizeSlider = AddSlider(ReticleSizeText, ReticleSizeHelp, ItemFont, 1, 8);
	// End:0x1C1
	if(__NFUN_151__(GroupVal, 0))
	{
		ReticleRedSlider = AddSlider(ReticleRedText, ReticleColorHelp, ItemFont, 1, 15);
		ReticleGreenSlider = AddSlider(ReticleGreenText, ReticleColorHelp, ItemFont, 1, 15);
		ReticleBlueSlider = AddSlider(ReticleBlueText, ReticleColorHelp, ItemFont, 1, 15);
	}
	RestoreChoice = AddChoice(RestoreText, RestoreHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	ReticleTypeSlider.bDisplayVal = false;
	ReticleTypeSlider.bNoSlidingNotify = false;
	ReticleAlphaSlider.bNoSlidingNotify = false;
	ReticleSizeSlider.bNoSlidingNotify = false;
	ReticleRedSlider.bNoSlidingNotify = false;
	ReticleGreenSlider.bNoSlidingNotify = false;
	ReticleBlueSlider.bNoSlidingNotify = false;
	return;
}
