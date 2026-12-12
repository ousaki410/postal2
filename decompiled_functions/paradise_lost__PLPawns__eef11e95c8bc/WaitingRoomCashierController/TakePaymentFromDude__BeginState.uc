Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.WaitingRoomCashierController.TakePaymentFromDude.BeginState'
event BeginState()
{
	super(TalkingWithSomeoneMaster).BeginState();
	// End:0x40
	if(__NFUN_119__(MyBoard, none))
	{
		CustomerPawn.DeleteInventory(CustomerPawn.FindInventoryType(MyBoard.RequiredInventoryClass));		
	}
	else
	{
		__NFUN_232__(__NFUN_168__(string(self), "tried to delete the dude's ticket without Waiting Board being set!!!"));
	}
	return;
}
