Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2TriggerVolume.GameInfoIsNowValid'
function GameInfoIsNowValid()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x67 [Loop If]
	if(__NFUN_150__(i, DayEvents.Length))
	{
		// End:0x5D
		if(P2GameInfoSingle(Level.Game).IsDay(DayEvents[i].DayName))
		{
			Event = DayEvents[i].Event;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
