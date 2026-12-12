Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CowerInABallShocked.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0x89
	if(__NFUN_154__(Channel, 0))
	{
		CurrentFloat = __NFUN_175__(CurrentFloat, float(1));
		// End:0x63
		if(__NFUN_177__(CurrentFloat, float(0)))
		{
			MyPawn.PlayCoweringInBallShockedAnim(__NFUN_174__(__NFUN_171__(__NFUN_195__(), CurrentFloat), 0.5000000), 0.1000000);			
		}
		else
		{
			MyPawn.ShouldCower(false);
			MyPawn.ChangeAnimation();
			__NFUN_113__('RestAfterBigHurt');
		}
	}
	return;
}
