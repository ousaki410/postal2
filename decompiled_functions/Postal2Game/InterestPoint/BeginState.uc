Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.InterestPoint.Init.BeginState'
function BeginState()
{
	// End:0x44
	if(__NFUN_151__(WaitTimeMin, WaitTimeMax))
	{
		__NFUN_231__(__NFUN_112__(string(self), "ERROR: wait time min is greater than the max"));
	}
	UseTagToNearestActor(InterestTag, MyInterest, 1.0000000, false);
	UseTagToNearestActor(LinkToTag, LinkToActor, 1.0000000, false);
	return;
}
