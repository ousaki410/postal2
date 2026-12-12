Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.GetCurrentStage'
function GetCurrentStage()
{
	local int ReturnValue;

	// End:0x11
	if(__NFUN_114__(ObeseBitch, none))
	{
		return -1;
	}
	i = 0;
	J0x18:

	// End:0x56 [Loop If]
	if(__NFUN_150__(i, GrowStageScales.Length))
	{
		// End:0x4C
		if(__NFUN_180__(ObeseBitch.DrawScale, GrowStageScales[i]))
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
