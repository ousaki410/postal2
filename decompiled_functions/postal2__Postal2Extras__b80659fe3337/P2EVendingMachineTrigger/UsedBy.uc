Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineTrigger.UsedBy'
function UsedBy()
{
	local @NULL User;

	InitializeDayItemList();
	UpdateItemQuantities();
	i = 0;
	J0x13:

	// End:0xBB [Loop If]
	if(__NFUN_150__(i, ItemList.Length))
	{
		// End:0x6A
		if(__NFUN_114__(ItemList[i].ItemPickup, none))
		{
			ItemList[i].ItemPickup = Class<Pickup>(DynamicLoadObject(ItemList[i].ItemPickupName, Class'Core.Class'));
		}
		// End:0xB1
		if(__NFUN_114__(ItemList[i].ItemIcon, none))
		{
			ItemList[i].ItemIcon = Texture(DynamicLoadObject(ItemList[i].ItemIconName, Class'Engine.Texture'));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x13;
	}
	PC = PlayerController(User.Controller);
	// End:0x1E6
	if(__NFUN_119__(PC, none))
	{
		C = Class<P2EVendingMachineInteraction>(DynamicLoadObject(VendingMachineMenuClassName, Class'Core.Class'));
		// End:0x131
		if(__NFUN_114__(C, none))
		{
			__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "Invalid interaction class:"), VendingMachineMenuClassName));
			return;
		}
		VendingInteraction = new (PC.Player.InteractionMaster) C;
		PC.Player.LocalInteractions.Insert(0, 1);
		PC.Player.LocalInteractions[0] = VendingInteraction;
		VendingInteraction.ViewportOwner = Viewport(PC.Player);
		VendingInteraction.Initialize();
		VendingInteraction.Master = PC.Player.InteractionMaster;
	}
	// End:0x206
	if(__NFUN_119__(VendingInteraction, none))
	{
		VendingInteraction.InitializeMenu(User, self);
	}
	return;
}
