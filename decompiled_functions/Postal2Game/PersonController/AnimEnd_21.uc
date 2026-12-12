Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.BeingShocked.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0x49
	if(__NFUN_154__(Channel, 0))
	{
		// End:0x33
		if(__NFUN_154__(StateCount, 0))
		{
			EndingGettingShocked();			
		}
		else
		{
			MyPawn.PlayShockedAnim();
			StateCount = 0;
		}
	}
	return;
}
