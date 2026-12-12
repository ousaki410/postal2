Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MarcherController.Possess'
function Possess()
{
	local @NULL aPawn;

	super(PersonController).Possess(aPawn);
	checkinv = aPawn.Inventory;
	J0x1F:

	// End:0x7B [Loop If]
	if(__NFUN_119__(checkinv, none))
	{
		// End:0x64
		if(__NFUN_130__(__NFUN_154__(int(checkinv.InventoryGroup), 1), __NFUN_154__(int(checkinv.GroupOffset), 68)))
		{
			bHasProtestSign = true;
			// [Explicit Break]
			goto J0x7B;
		}
		checkinv = checkinv.Inventory;
		// [Loop Continue]
		goto J0x1F;
	}
	J0x7B:

	return;
}
