Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuSeekrit.CreateMenuContents'
function CreateMenuContents()
{
	local int i;

	super(ShellMenuCW).CreateMenuContents();
	AddTitle(TitleText, 7, 0);
	ItemFont = 6;
	bUpdate = false;
	NPCDifficultySlider = AddSlider(NPCDifficultyText, NPCDifficultyHelp, ItemFont, 1, NPCDifficultySliderMax);
	NPCDifficultySlider.SetValue(5.0000000);
	ViolenceModeCombo = AddComboBox(ViolenceModeText, ViolenceModeHelp, ItemFont);
	ViolenceModeCombo.List.MaxVisible = ViolenceModes.Length;
	i = 0;
	J0x9A:

	// End:0xCE [Loop If]
	if(__NFUN_150__(i, ViolenceModes.Length))
	{
		ViolenceModeCombo.AddItem(ViolenceModes[i]);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x9A;
	}
	ViolenceModeCombo.SetValue(ViolenceModes[2]);
	ViolenceModeCombo.EditBoxWidth = __NFUN_171__(ViolenceModeCombo.WinWidth, 0.3500000);
	ItemFont = 5;
	ItemHeight = 23.0000000;
	TheyHateMeCheckbox = AddCheckbox(TheyHateMeText, TheyHateMeHelp, ItemFont);
	TheyHateMeCheckbox.SetValue(false);
	ExpertCheckbox = AddCheckbox(ExpertText, ExpertHelp, ItemFont);
	ExpertCheckbox.SetValue(false);
	VeteranCheckbox = AddCheckbox(VeteranText, VeteranHelp, ItemFont);
	VeteranCheckbox.SetValue(false);
	VeteranCheckbox.bDisabled = true;
	MasochistCheckbox = AddCheckbox(MasochistText, MasochistHelp, ItemFont);
	MasochistCheckbox.SetValue(false);
	HardLiebermodeCheckbox = AddCheckbox(HardLiebermodeText, HardLiebermodeHelp, ItemFont);
	HardLiebermodeCheckbox.SetValue(false);
	ItemFont = 6;
	ItemHeight = 32.0000000;
	StartMF = AddChoice(StartMFText, StartMFHelp, ItemFont, 0);
	StartWeekend = AddChoice(StartWeekendText, StartWeekendHelp, ItemFont, 0);
	StartAW7 = AddChoice(StartAW7Text, StartAW7Help, ItemFont, 0);
	StartWorkshop = AddChoice(StartWorkshopText, StartWorkshopHelp, ItemFont, 0);
	BackChoice = AddChoice(BackText, "", ItemFont, 0, true);
	bUpdate = true;
	return;
}
