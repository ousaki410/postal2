Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuGameSettings.CreateMenuContents'
function CreateMenuContents()
{
	super(ShellMenuCW).CreateMenuContents();
	AddTitle(GameSettingsTitleText, TitleFont, TitleAlign);
	ReticleChoice = AddChoice(ReticleText, ReticleHelp, ItemFont, ItemAlign);
	SelectorChoice = AddChoice(SelectorsText, SelectorsHelp, ItemFont, ItemAlign);
	WeaponsChoice = AddChoice(WeaponsText, WeaponsHelp, ItemFont, ItemAlign);
	AutoSaveCheckbox = AddCheckbox(AutoSaveText, AutoSaveHelp, ItemFont);
	GoreCheckbox = AddCheckbox(GoreText, GoreHelp, ItemFont);
	BloodCheckbox = AddCheckbox(BloodText, BloodHelp, ItemFont);
	InvHintsCheckbox = AddCheckbox(InvHintsText, InvHintsHelp, ItemFont);
	GameHintsCheckbox = AddCheckbox(GameHintsText, GameHintsHelp, ItemFont);
	WeaponBobCheckbox = AddCheckbox(WeaponBobText, WeaponBobHelp, ItemFont);
	CatnipCheckbox = AddCheckbox(CatnipText, CatnipHelp, ItemFont);
	FoodCheckbox = AddCheckbox(FoodText, FoodHelp, ItemFont);
	ItemSwitchCheckbox = AddCheckbox(ItemSwitchText, ItemSwitchHelp, ItemFont);
	AutoAimSlider = AddSlider(AutoAimText, AutoAimHelp, ItemFont, 0, 2);
	CrouchToggleCheckbox = AddCheckbox(CrouchToggleText, CrouchToggleHelp, ItemFont);
	DamageFlashSlider = AddSlider(DamageFlashText, DamageFlashHelp, ItemFont, 0, 255);
	TracersCheckbox = AddCheckbox(TracersText, TracersHelp, ItemFont);
	DrawTimeCheckbox = AddCheckbox(DrawTimeText, DrawTimeHelp, ItemFont);
	StrictTimeCheckbox = AddCheckbox(StrictTimeText, StrictTimeHelp, ItemFont);
	AchCheckbox = AddCheckbox(AchText, AchHelp, ItemFont);
	ClassicBackgroundCheckbox = AddCheckbox(ClassicBackgroundText, ClassicBackgroundHelp, ItemFont);
	RestoreChoice = AddChoice(RestoreText, RestoreHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	LoadValues();
	return;
}
