Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineTrigger.RemoveItemListEntry'
function RemoveItemListEntry()
{
	local Class TheClass;

	// End:0x0D
	if(__NFUN_114__(TheClass, none))
	{
		return false;
	}
	i = FindListEntryByClass(TheClass);
	// End:0x3B
	if(__NFUN_155__(i, -1))
	{
		ItemList.Remove(i, 1);
		return true;
	}
	return false;
	return;
}
