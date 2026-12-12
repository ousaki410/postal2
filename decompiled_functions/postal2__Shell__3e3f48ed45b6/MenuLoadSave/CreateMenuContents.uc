Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuLoadSave.CreateMenuContents'
function CreateMenuContents()
{
	local int i;

	super.CreateMenuContents();
	CurrentRes = GetPlayerOwner().ConsoleCommand("GETCURRENTRES");
	ScreenHeight = int(__NFUN_234__(CurrentRes, __NFUN_147__(__NFUN_147__(__NFUN_125__(CurrentRes), __NFUN_126__(CurrentRes, "x")), 1)));
	ScreenWidth = int(__NFUN_128__(CurrentRes, __NFUN_126__(CurrentRes, "x")));
	// End:0x9C
	if(__NFUN_150__(ScreenHeight, 768))
	{
		TitleSpacingY = 3.0000000;
		ItemHeight = 20.0000000;
		ItemSpacingY = 1.0000000;		
	}
	else
	{
		TitleSpacingY = default.TitleSpacingY;
		ItemHeight = default.ItemHeight;
		ItemSpacingY = default.ItemSpacingY;
	}
	// End:0xDA
	if(__NFUN_150__(ScreenWidth, 800))
	{
		MenuWidth = 600.0000000;		
	}
	else
	{
		MenuWidth = default.MenuWidth;
	}
	TitleAlign = 2;
	AddTitle(MenuTitleText, TitleFont, TitleAlign);
	ItemFont = 4;
	// End:0x2A5
	if(__NFUN_119__(GetGameSingle(), none))
	{
		iMaxSlot = GetGameSingle().MySlotInfoMgr.NumSlots();
		HorrorSortSlots(0, __NFUN_146__(2, 1), bSortSlotsAscending);
		HorrorSortSlots(__NFUN_146__(2, 1), __NFUN_147__(iMaxSlot, 2), bSortSlotsAscending);
		i = 0;
		J0x168:

		// End:0x2A5 [Loop If]
		if(__NFUN_150__(i, __NFUN_147__(iMaxSlot, __NFUN_144__(4, int(__NFUN_152__(ScreenHeight, 480))))))
		{
			SlotOrder = __NFUN_168__(SlotOrder, string(__NFUN_146__(aiSlotOrder[i], 1)));
			// End:0x1F0
			if(__NFUN_130__(__NFUN_154__(i, __NFUN_146__(2, 1)), __NFUN_151__(MenuItems.Length, 0)))
			{
				chSeparator = AddChoice("", "", ItemFont, ItemAlign);
				chSeparator.bActive = false;
			}
			switch(aiSlotOrder[i])
			{
				// End:0x22F
				case 21:
					bAddSlot = __NFUN_130__(__NFUN_130__(bShowSpecialSlots, __NFUN_129__(IsSlotEmpty(i))), IsAutoSaveEnabled());
					// End:0x269
					break;
				// End:0x234
				case 20:
				// End:0x25B
				case 19:
					bAddSlot = __NFUN_130__(bShowSpecialSlots, __NFUN_129__(IsSlotEmpty(i)));
					// End:0x269
					break;
				// End:0xFFFF
				default:
					bAddSlot = true;
					// End:0x269
					break;
					break;
			}
			// End:0x29B
			if(bAddSlot)
			{
				SlotChoice[i] = AddTextItem("", strSlotHelp, ItemFont);
				UpdateSlotUI(i);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x168;
		}
	}
	ItemFont = 5;
	BackChoice = AddChoice(BackText, "", ItemFont, 2, true);
	return;
}
