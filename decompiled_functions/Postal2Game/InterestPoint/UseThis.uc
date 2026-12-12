Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.InterestPoint.UseThis'
function UseThis()
{
	local @NULL Other;

	thispawn = P2Pawn(Other);
	// End:0x34
	if(__NFUN_119__(thispawn, none))
	{
		personc = PersonController(thispawn.Controller);
	}
	// End:0x50
	if(__NFUN_129__(CheckToAllow(Other, thispawn, personc)))
	{
		return;
	}
	// End:0x62
	if(__NFUN_129__(CheckInterested(Other)))
	{
		return;
	}
	// End:0x125
	if(__NFUN_119__(personc, none))
	{
		AllowFlow = 0;
		personc.PerformInterestAction(self, AllowFlow);
		// End:0x99
		if(__NFUN_154__(int(AllowFlow), 0))
		{
			return;
		}
		// End:0xCA
		if(__NFUN_119__(personc.CurrentInterestPoint, none))
		{
			personc.LastInterestPoint = personc.CurrentInterestPoint;
		}
		AddToVisited(personc);
		personc.CurrentInterestPoint = self;
		__NFUN_165__(CurrentUserNum);
		i = UserList.Length;
		UserList.Insert(i, 1);
		UserList[i] = Other;
		PerformActions(personc, Other);
	}
	return;
}
