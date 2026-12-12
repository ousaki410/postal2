Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.OnCleanUp'
function OnCleanUp()
{
	local int iIter;

	iIter = 0;
	J0x07:

	// End:0x56 [Loop If]
	if(__NFUN_150__(iIter, MenuItems.Length))
	{
		Combo = UWindowComboControl(MenuItems[iIter].Window);
		// End:0x4C
		if(__NFUN_119__(Combo, none))
		{
			Combo.CloseUp();
		}
		__NFUN_165__(iIter);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
