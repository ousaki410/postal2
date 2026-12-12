Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHSliderControl.GetValText'
function GetValText()
{
	local string ReturnValue;

	// End:0x32
	if(__NFUN_130__(__NFUN_179__(Value, float(0)), __NFUN_176__(Value, float(astrVals.Length))))
	{
		return astrVals[int(Value)];		
	}
	else
	{
		// End:0x4C
		if(__NFUN_154__(Step, 0))
		{
			return __NFUN_112__("", string(Value));			
		}
		else
		{
			return __NFUN_112__("", string(int(Value)));
		}
	}
	return;
}
