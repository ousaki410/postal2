Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.NowServingBoard.UpdateTimer'
function UpdateTimer()
{
	// End:0x58
	if(__NFUN_130__(__NFUN_119__(DudeWaiting, none), __NFUN_119__(DudeWaiting.FindInventoryType(RequiredInventoryClass), none)))
	{
		bTimerStarted = true;
		__NFUN_280__(__NFUN_171__(TimeBetweenTicks, __NFUN_175__(__NFUN_174__(float(1), __NFUN_171__(__NFUN_171__(__NFUN_195__(), TimeVariance), float(2))), TimeVariance)), false);		
	}
	else
	{
		bTimerStarted = false;
		__NFUN_280__(1.0000000, false);
	}
	return;
}
