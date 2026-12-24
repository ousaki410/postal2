// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLMenuGameModeToo.CreateMenuContents

function CreateMenuContents()
{
	super(ShellMenuCW).CreateMenuContents();
	AddTitle(TitleText, 7, ItemAlign);
	ItemHeight = 20.0000000;
	ItemFont = 5;
	// End:0x60
	if(FPSPlayer(GetPlayerOwner()).bEnableDebugMenu)
	{
		OldStartChoice = AddChoice(OldStartText, "", ItemFont, ItemAlign);
	}
	ItemHeight = 32.0000000;
	ItemFont = 6;
	P2Choice = AddChoice(StartMFText, StartMFHelp, ItemFont, ItemAlign);
	AWChoice = AddChoice(StartWeekendText, StartWeekendHelp, ItemFont, ItemAlign);
	AWPChoice = AddChoice(StartAW7Text, StartAW7Help, ItemFont, ItemAlign);
	// End:0xF9
	if(SeekritOptionAllowed())
	{
		CustomDifficultyChoice = AddChoice(CustomDifficultyText, "", ItemFont, ItemAlign);
	}
	BackChoice = AddChoice(BackText, "", ItemFont, 0, true);
	return;
}
