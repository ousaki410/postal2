Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPHud.DoCoreyHeadInjury'
function DoCoreyHeadInjury()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x38 [Loop If]
	if(__NFUN_150__(i, coreyinjuries.Length))
	{
		coreyinjuries[i] = default.coreyinjuries[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	CoreyActive = 1;
	StopSwirlOnAlpha(startinjuries, true);
	StartActive = 0;
	return;
}
