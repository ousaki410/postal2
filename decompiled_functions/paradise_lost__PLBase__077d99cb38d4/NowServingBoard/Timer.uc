Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.NowServingBoard.Timer'
event Timer()
{
	// End:0x75
	if(__NFUN_130__(bTimerStarted, __NFUN_150__(GetValue(), DudeNumber)))
	{
		// End:0x42
		if(__NFUN_119__(TickSound, none))
		{
			__NFUN_264__(TickSound,,,,, __NFUN_174__(0.9600000, __NFUN_171__(__NFUN_195__(), 0.0800000)));
		}
		SetValue(__NFUN_146__(GetValue(), 1));
		// End:0x6C
		if(__NFUN_153__(GetValue(), DudeNumber))
		{
			bTimerStarted = false;			
		}
		else
		{
			UpdateTimer();
		}		
	}
	else
	{
		UpdateTimer();
	}
	return;
}
