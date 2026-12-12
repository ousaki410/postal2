Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.GenerateMapListSelect'
function GenerateMapListSelect()
{
	local @NULL MapList;

	// End:0x34
	if(__NFUN_114__(MapList, none))
	{
		return "<option value=\"\">*** None ***</option>";
	}
	TempItem = MapList;
	J0x3F:

	// End:0x102 [Loop If]
	if(__NFUN_119__(TempItem, none))
	{
		SelectedStr = "";
		// End:0x8F
		if(__NFUN_132__(__NFUN_124__(TempItem.Data, SelectedItem), TempItem.bJustMoved))
		{
			SelectedStr = " selected";
		}
		ResponseStr = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(ResponseStr, "<option value=\""), TempItem.Data), "\""), SelectedStr), ">"), TempItem.Tag), "</option>");
		TempItem = TempItem.Next;
		// [Loop Continue]
		goto J0x3F;
	}
	return ResponseStr;
	return;
}
