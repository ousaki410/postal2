Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.TriggerCounter.CountTriggers.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x4B
	if(bInitiallyActive)
	{
		__NFUN_165__(UseTimes);
		// End:0x4B
		if(__NFUN_153__(UseTimes, TimesTillTrigger))
		{
			TriggerEvent(Event, self, EventInstigator);
			// End:0x43
			if(bRepeatable)
			{
				UseTimes = 0;				
			}
			else
			{
				bInitiallyActive = false;
			}
		}
	}
	return;
}
