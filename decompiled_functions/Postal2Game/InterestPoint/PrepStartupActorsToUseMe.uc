Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.InterestPoint.PrepStartupActorsToUseMe'
function PrepStartupActorsToUseMe()
{
	local @NULL Other;

	p2p = P2Pawn(Other);
	personc = PersonController(p2p.Controller);
	// End:0x89
	if(__NFUN_119__(personc, none))
	{
		// End:0x65
		if(__NFUN_119__(personc.CurrentInterestPoint, none))
		{
			personc.LastInterestPoint = personc.CurrentInterestPoint;
		}
		personc.CurrentInterestPoint = self;
		personc.SetNextState('EnterQPointStatic');
	}
	return;
}
