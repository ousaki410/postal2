Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchMenuViewmodels.CreateMenuContents'
function CreateMenuContents()
{
	super(ShellMenuCW).CreateMenuContents();
	AddTitle(TitleText, TitleFont, TitleAlign);
	OverwriteCheckbox = AddCheckbox(OverwriteText, OverwriteHelp, ItemFont);
	WeaponBobSlider = AddSlider(WeaponBobText, WeaponBobSliderHelp, ItemFont, 0, 3);
	WeaponGlowSlider = AddSlider(WeaponGlowText, WeaponGlowHelp, ItemFont, 0, 8);
	WeaponFOVSlider = AddSlider(WeaponFOVText, WeaponFOVSliderHelp, ItemFont, -25, 25);
	WeaponOffsetSliderZ = AddSlider(WeaponOffsetTextZ, WeaponOffsetHelpZ, ItemFont, -30, 30);
	WeaponOffsetSliderX = AddSlider(WeaponOffsetTextX, WeaponOffsetHelpX, ItemFont, -30, 30);
	WeaponOffsetSliderY = AddSlider(WeaponOffsetTextY, WeaponOffsetHelpY, ItemFont, -30, 30);
	RestoreChoice = AddChoice(RestoreText, RestoreHelp, ItemFont, ItemAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	WeaponGlowSlider.bNoSlidingNotify = false;
	WeaponFOVSlider.bNoSlidingNotify = false;
	WeaponOffsetSliderZ.bNoSlidingNotify = false;
	WeaponOffsetSliderX.bNoSlidingNotify = false;
	WeaponOffsetSliderY.bNoSlidingNotify = false;
	P2Player(GetPlayerOwner()).bForceViewmodel = true;
	LoadValues();
	return;
}
