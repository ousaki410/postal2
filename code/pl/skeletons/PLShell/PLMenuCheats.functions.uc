// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLMenuCheats.CreateMenuContents

function CreateMenuContents()
{
	local int i;

	super.CreateMenuContents();
	ItemFont = 5;
	ItemAlign = 2;
	AddTitle(CheatsTitleText, TitleFont, TitleAlign);
	CheatsExplainChoice = AddChoice(CheatsExplainText, "", ItemFont, TitleAlign);
	CheatsExplainChoice.bActive = false;
	CheatsExplainChoice2 = AddChoice(CheatsExplainText2, "", ItemFont, TitleAlign);
	CheatsExplainChoice2.bActive = false;
	i = 0;
	J0x8E:

	// End:0xD6 [Loop If]
	if(__NFUN_150__(i, 22))
	{
		CheatsChoice[i] = AddChoice(CheatsText[i], CheatsHelp[i], ItemFont, ItemAlign);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x8E;
	}
	NextChoice = AddChoice(NextText, "", ItemFont, TitleAlign);
	BackChoice = AddChoice(BackText, "", ItemFont, TitleAlign, true);
	GetPlayerOwner().ConsoleCommand("ForceSissy");
	return;
}

// obj decompile PLShell.PLMenuCheats.Notify

function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	// End:0xAB
	if(__NFUN_154__(int(E), 2))
	{
		// End:0xAB
		if(__NFUN_119__(C, none))
		{
			i = 0;
			J0x30:

			// End:0x7A [Loop If]
			if(__NFUN_150__(i, 22))
			{
				// End:0x70
				if(__NFUN_114__(C, CheatsChoice[i]))
				{
					GetPlayerOwner().ConsoleCommand(CheatsText[i]);
					// [Explicit Break]
					goto J0x7A;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x30;
			}
			J0x7A:

			switch(C)
			{
				// End:0x97
				case NextChoice:
					GoToMenu(Class'PLShell.PLMenuCheatsMore');
					// End:0xAB
					break;
				// End:0xA8
				case BackChoice:
					GoBack();
					// End:0xAB
					break;
				// End:0xFFFF
				default:
					break;
			}
		}
		else
		{
		}/* !MISMATCHING REMOVE, tried If got Type:Else Position:0x0AB! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:If Position:0x010! */
}
