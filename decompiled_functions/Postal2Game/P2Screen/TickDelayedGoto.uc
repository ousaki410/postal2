Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.TickDelayedGoto'
function TickDelayedGoto()
{
	// End:0x42
	if(bDelayedGoto)
	{
		// End:0x42
		if(__NFUN_179__(ViewportOwner.Actor.Level.TimeSecondsAlways, DelayTime))
		{
			bDelayedGoto = false;
			__NFUN_113__(DelayedState);
		}
	}
	return;
}
