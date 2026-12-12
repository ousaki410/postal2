Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.GenerateGameTypeOptions'
function GenerateGameTypeOptions()
{
	local string CurrentGameType;

	TempItem = GameTypeList;
	J0x0B:

	// End:0xBD [Loop If]
	if(__NFUN_119__(TempItem, none))
	{
		// End:0x42
		if(__NFUN_124__(CurrentGameType, TempItem.Data))
		{
			SelectedStr = " selected";			
		}
		else
		{
			SelectedStr = "";
		}
		OptionStr = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(OptionStr, "<option value=\""), TempItem.Data), "\""), SelectedStr), ">"), TempItem.Tag), "</option>");
		TempItem = TempItem.Next;
		// [Loop Continue]
		goto J0x0B;
	}
	return OptionStr;
	return;
}
