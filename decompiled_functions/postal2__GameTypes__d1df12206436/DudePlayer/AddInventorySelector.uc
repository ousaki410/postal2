Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.AddInventorySelector'
function AddInventorySelector()
{
	local int i;

	// End:0x33
	if(__NFUN_130__(__NFUN_123__(CustomInventorySelectorClassName, ""), __NFUN_255__(CustomInventorySelectorName, 'None')))
	{
		InventorySelectorClassName = CustomInventorySelectorClassName;
		InventorySelectorName = CustomInventorySelectorName;
	}
	assert(__NFUN_119__(DynamicLoadObject(InventorySelectorClassName, Class'Core.Class'), none));
	i = 0;
	J0x50:

	// End:0xC8 [Loop If]
	if(__NFUN_150__(i, Player.LocalInteractions.Length))
	{
		// End:0xBE
		if(Player.LocalInteractions[i].__NFUN_303__(InventorySelectorName))
		{
			InventorySelector = P2InventorySelector(Player.LocalInteractions[i]);
			InventorySelector.bReady = false;
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x50;
	}
	// End:0x100
	if(__NFUN_114__(InventorySelector, none))
	{
		InventorySelector = P2InventorySelector(Player.InteractionMaster.AddInteraction(InventorySelectorClassName, Player));
	}
	// End:0x11C
	if(__NFUN_119__(InventorySelector, none))
	{
		InventorySelector.bReady = false;
	}
	return;
}
