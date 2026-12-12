Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.ListItem.AddElement'
function AddElement()
{
	local @NULL NewElement;

	TempItem = self;
	J0x07:

	// End:0x32 [Loop If]
	if(__NFUN_119__(TempItem.Next, none))
	{
		TempItem = TempItem.Next;
		// [Loop Continue]
		goto J0x07;
	}
	TempItem.Next = NewElement;
	NewElement.Prev = TempItem;
	NewElement.Next = none;
	return;
}
