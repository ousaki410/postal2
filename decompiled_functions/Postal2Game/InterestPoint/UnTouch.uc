Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.InterestPoint.UnTouch'
function UnTouch()
{
	local @NULL Other;

	bRemovedIt = RemoveActor(Other);
	thispawn = P2Pawn(Other);
	// End:0x8D
	if(__NFUN_130__(__NFUN_119__(thispawn, none), bRemovedIt))
	{
		personc = PersonController(thispawn.Controller);
		// End:0x8D
		if(__NFUN_119__(personc, none))
		{
			__NFUN_166__(CurrentUserNum);
			__NFUN_165__(TotalUsers);
			// End:0x8D
			if(__NFUN_130__(__NFUN_151__(TotalUsersLimit, 0), __NFUN_154__(TotalUsers, TotalUsersLimit)))
			{
				SetActive(false);
			}
		}
	}
	return;
}
