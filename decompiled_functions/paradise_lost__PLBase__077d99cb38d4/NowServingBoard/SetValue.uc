Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.NowServingBoard.SetValue'
function SetValue()
{
	local int NewValue;

	super.SetValue(NewValue);
	// End:0x2B
	if(__NFUN_255__(Event, 'None'))
	{
		TriggerEvent(Event, self, Instigator);
	}
	i = 0;
	J0x32:

	// End:0x9E [Loop If]
	if(__NFUN_150__(i, NumberEvents.Length))
	{
		// End:0x94
		if(__NFUN_130__(__NFUN_154__(NumberEvents[i].TriggerNumber, NewValue), __NFUN_255__(NumberEvents[i].TriggerEvent, 'None')))
		{
			TriggerEvent(NumberEvents[i].TriggerEvent, self, Instigator);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x32;
	}
	return;
}
