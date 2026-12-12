Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPerformanceAdvanced.CreateMenuContents'
function CreateMenuContents()
{
	super.CreateMenuContents();
	TitleAlign = 2;
	AddTitle(PerformanceTitleText, TitleFont, TitleAlign);
	ItemFont = 5;
	GenEndSlider = AddSlider(GenEndText, GenEndHelp, ItemFont, 0, 1);
	GenEndSlider.SetRange(40.0000000, 200.0000000, 5);
	InfiniteViewCheckbox = AddCheckbox(InfiniteViewText, InfiniteViewHelp, ItemFont);
	TextureDetailWorldSlider = AddSlider(TextureDetailWorldText, TextureDetailWorldHelp, ItemFont, 1, 3);
	TextureDetailWorldSlider.SetVals(astrDetailVals4);
	TextureDetailSkinSlider = AddSlider(TextureDetailSkinText, TextureDetailSkinHelp, ItemFont, 1, 3);
	TextureDetailSkinSlider.SetVals(astrDetailVals4);
	TextureDetailLightmapSlider = AddSlider(TextureDetailLightmapText, TextureDetailLightmapHelp, ItemFont, 1, 3);
	TextureDetailLightmapSlider.SetVals(astrDetailVals4);
	FireSlider = AddSlider(FireText, FireHelp, ItemFont, 0, 10);
	SmokeSlider = AddSlider(SmokeText, SmokeHelp, ItemFont, 0, 10);
	BloodSpoutCheckbox = AddCheckbox(BloodSpoutText, BloodSpoutHelp, ItemFont);
	DecalSlider = AddSlider(DecalText, DecalHelp, ItemFont, 0, 10);
	FluidSlider = AddSlider(FluidText, FluidHelp, ItemFont, 1, 11);
	ProjectorsCheckbox = AddCheckbox(ProjectorsText, ProjectorsHelp, ItemFont);
	PawnSlider = AddSlider(PawnText, PawnHelp, ItemFont, 0, 30);
	bChangedPawnSlider = false;
	BodiesSlider = AddSlider(BodiesSliderText, BodiesSliderHelp, ItemFont, 0, 30);
	BodiesLifetimeSlider = AddSlider(BodiesLifetimeText, BodiesLifetimeHelp, ItemFont, 0, 120);
	LimbsLifetimeSlider = AddSlider(LimbsLifetimeText, LimbsLifetimeHelp, ItemFont, 5, 60);
	RagdollSlider = AddSlider(RagdollText, RagdollHelp, ItemFont, 0, 10);
	AnisotropyCombo = AddComboBox(AnisotropyText, AnisotropyHelp, ItemFont);
	FOVSlider = AddSlider(FOVText, FOVHelp, ItemFont, 80, 110);
	DetailTextureCheckbox = AddCheckbox(DetailTextureText, DetailTextureHelp, ItemFont);
	DismembermentCheckbox = AddCheckbox(DismembermentText, DismembermentHelp, ItemFont);
	ExplosionDismembermentCheckbox = AddCheckbox(ExplosionDismembermentText, ExplosionDismembermentHelp, ItemFont);
	DismembermentPCheckbox = AddCheckbox(DismembermentPText, DismembermentPHelp, ItemFont);
	BoltonCheckbox = AddCheckbox(BoltonText, BoltonHelp, ItemFont);
	// End:0x355
	if(FPSPlayer(GetPlayerOwner()).bEnableDebugMenu)
	{
		SimpleShadowsCheckbox = AddCheckbox(SimpleShadowsText, SimpleShadowsHelp, ItemFont);
	}
	RestoreChoice = AddChoice(RestoreText, RestoreHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	LoadValues();
	return;
}
