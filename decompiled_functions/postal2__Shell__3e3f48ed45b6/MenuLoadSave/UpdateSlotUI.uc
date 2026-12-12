Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuLoadSave.UpdateSlotUI'
function UpdateSlotUI()
{
	local int iSlot;

	strLabel = "";
	strCheated = "*";
	// End:0x3A
	if(__NFUN_150__(aiSlotOrder[iSlot], 22))
	{
		strLabel = astrLabels[aiSlotOrder[iSlot]];
	}
	// End:0xB1
	if(IsSlotEmpty(iSlot))
	{
		SlotChoice[iSlot].SetText(__NFUN_112__(strLabel, strSlotEmpty));
		SlotChoice[iSlot].SetValue("");
		SlotChoice[iSlot].Align = 0;
		SlotChoice[iSlot].ValueAlign = 2;		
	}
	else
	{
		SlotChoice[iSlot].SetText(GetSlotTime(iSlot));
		SlotChoice[iSlot].SetValue(__NFUN_112__(strLabel, GetSlotName(iSlot)));
		SlotChoice[iSlot].Align = 1;
		SlotChoice[iSlot].ValueAlign = 0;
	}
	// End:0x1A5
	if(__NFUN_130__(__NFUN_129__(IsSlotEmpty(iSlot)), __NFUN_124__(__NFUN_128__(GetSlotName(iSlot), 1), strCheated)))
	{
		SlotChoice[iSlot].SetTextColor(CheatedColor);
		SlotChoice[iSlot].SetHighlightTextColor(CheatedColorHighlight);
		SlotChoice[iSlot].SetHelpText(__NFUN_112__(strSlotHelp, strCheatSlotHelp));
	}
	return;
}
