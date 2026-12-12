Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWTrigger.CountTriggers.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x1C
	if(__NFUN_130__(bUniqueActorsOnly, __NFUN_114__(LastTriggerActor, Other)))
	{
		return;
	}
	LastTriggerActor = Other;
	__NFUN_165__(UseTimes);
	__NFUN_264__(TriggeredSound,, TransientSoundVolume,, TransientSoundRadius, float(SoundPitch));
	// End:0x92
	if(__NFUN_153__(UseTimes, TimesTillTrigger))
	{
		TriggerEvent(Event, self, EventInstigator);
		// End:0x8F
		if(__NFUN_119__(PlayerWatch, none))
		{
			PlayerWatch.FinishKillCount(Tag);
			PlayerWatch = none;
		}
		__NFUN_279__();
	}
	return;
}
