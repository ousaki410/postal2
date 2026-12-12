Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.DelayedGotoState'
function DelayedGotoState()
{
	local float Time;

	// End:0x5A
	if(__NFUN_177__(Time, 0.0000000))
	{
		bDelayedGoto = false;
		DelayTime = __NFUN_174__(ViewportOwner.Actor.Level.TimeSecondsAlways, Time);
		DelayedState = NextState;
		bDelayedGoto = true;		
	}
	else
	{
		__NFUN_113__(NextState);
	}
	return;
}
