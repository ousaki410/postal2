Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineTrigger.FindListEntryByClass'
function FindListEntryByClass()
{
	local Class TheClass;

	// End:0x11
	if(__NFUN_114__(TheClass, none))
	{
		return -1;
	}
	i = 0;
	J0x18:

	// End:0x52 [Loop If]
	if(__NFUN_150__(i, ItemList.Length))
	{
		// End:0x48
		if(__NFUN_114__(ItemList[i].ItemPickup, TheClass))
		{
			return i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x18;
	}
	return -1;
	return;
}
