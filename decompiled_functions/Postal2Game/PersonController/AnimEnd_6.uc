Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CowerInABall.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0x62
	if(__NFUN_154__(Channel, 0))
	{
		CurrentDist = __NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location));
		// End:0x5B
		if(__NFUN_176__(CurrentDist, float(180)))
		{
			__NFUN_113__(__NFUN_284__());			
		}
		else
		{
			__NFUN_113__(MyOldState);
		}
	}
	return;
}
