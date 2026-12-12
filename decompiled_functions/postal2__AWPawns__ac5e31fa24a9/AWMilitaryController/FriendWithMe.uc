Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWMilitaryController.FriendWithMe'
function FriendWithMe()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return false;
	}
	// End:0x81
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(PersonController(Other.Controller), none), __NFUN_119__(P2Pawn(PersonController(Other.Controller).Attacker), none)), P2Pawn(PersonController(Other.Controller).Attacker).bAuthorityFigure))
	{
		return false;
	}
	// End:0xAC
	if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), P2Pawn(Other).bAuthorityFigure))
	{
		return true;
	}
	// End:0xDB
	if(__NFUN_130__(__NFUN_119__(PersonController(Other.Controller), none), Other.bFriendWithAuthority))
	{
		return true;
	}
	return false;
	return;
}
