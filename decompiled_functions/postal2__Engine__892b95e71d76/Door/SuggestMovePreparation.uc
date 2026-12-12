Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Door.SuggestMovePreparation'
event SuggestMovePreparation()
{
	local @NULL Other;

	// End:0x0B
	if(bDoorOpen)
	{
		return false;
	}
	// End:0x50
	if(__NFUN_132__(MyDoor.bOpening, MyDoor.bDelaying))
	{
		Other.Controller.WaitForMover(MyDoor);
		return true;
	}
	// End:0xAE
	if(MyDoor.bDamageTriggered)
	{
		Other.ShootSpecial(MyDoor);
		MyDoor.Trigger(Other, Other);
		Other.Controller.WaitForMover(MyDoor);
		return true;
	}
	return false;
	return;
}
