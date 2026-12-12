Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.RemoveBindings'
function RemoveBindings()
{
	local byte Key;

	iBinding = 0;
	J0x07:

	// End:0x37 [Loop If]
	if(__NFUN_150__(iBinding, aBindings.Length))
	{
		RemoveBinding(aBindings[iBinding], Key);
		__NFUN_165__(iBinding);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
