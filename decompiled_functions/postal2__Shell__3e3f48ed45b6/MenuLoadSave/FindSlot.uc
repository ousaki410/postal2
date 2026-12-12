Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuLoadSave.FindSlot'
function FindSlot()
{
	local @NULL C;

	i = 0;
	J0x07:

	// End:0x3C [Loop If]
	if(__NFUN_150__(i, SlotChoice.Length))
	{
		// End:0x32
		if(__NFUN_114__(C, SlotChoice[i]))
		{
			return i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return -1;
	return;
}
