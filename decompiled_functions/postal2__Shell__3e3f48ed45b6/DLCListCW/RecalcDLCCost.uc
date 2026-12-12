Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.DLCListCW.RecalcDLCCost'
function RecalcDLCCost()
{
	local @NULL item;

	Total = 0.0000000;
	item = Include.Items;
	J0x1F:

	// End:0x6B [Loop If]
	if(__NFUN_119__(item, none))
	{
		// End:0x54
		if(__NFUN_119__(DLCList(item), none))
		{
			__NFUN_184__(Total, DLCList(item).cost);
		}
		item = item.Next;
		// [Loop Continue]
		goto J0x1F;
	}
	DLCMainCW(BotmatchParent).UpdateMoneyWasted(Total);
	return;
}
