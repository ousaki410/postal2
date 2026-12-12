Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuSeekrit.CreateMenuContents'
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
	ViolenceModeCombo.SetValue(ViolenceModes[1]);
	ViolenceModeCombo.EditBoxWidth = __NFUN_171__(ViolenceModeCombo.WinWidth, 0.3000000);
	TheyHateMeCheckbox = AddCheckbox(TheyHateMeText, TheyHateMeHelp, ItemFont);
	TheyHateMeCheckbox.SetValue(false);
	ExpertCheckbox = AddCheckbox(ExpertText, ExpertHelp, ItemFont);
	ExpertCheckbox.SetValue(false);
	// End:0x19C
	if(GetGameSingle().SeqTimeVerified())
	{
		EnhancedCheckbox = AddCheckbox(EnhancedText, EnhancedHelp, ItemFont);
		EnhancedCheckbox.SetValue(false);
	}
	StartChoice = AddChoice(StartText, "", ItemFont, 0);
	StartWorkshop = AddChoice(StartWorkshopText, StartWorkshopHelp, ItemFont, 0);
	BackChoice = AddChoice(BackText, "", ItemFont, 0, true);
	bUpdate = true;
	return;
}
