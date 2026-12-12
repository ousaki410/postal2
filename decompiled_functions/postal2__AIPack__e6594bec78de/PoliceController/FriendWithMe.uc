Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.FriendWithMe'
function FriendWithMe()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return false;
	}
	// End:0x23
	if(Other.__NFUN_303__('Police'))
	{
		return true;
	}
	// End:0x4E
	if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), P2Pawn(Other).bAuthorityFigure))
	{
		return true;
	}
	// End:0xE9
	if(__NFUN_130__(__NFUN_119__(PersonController(Other.Controller), none), __NFUN_132__(__NFUN_130__(__NFUN_119__(P2Pawn(PersonController(Other.Controller).Attacker), none), P2Pawn(PersonController(Other.Controller).Attacker).bAuthorityFigure), DudeDressedAsCop(PersonController(Other.Controller).Attacker))))
	{
		return false;
	}
	// End:0x118
	if(__NFUN_130__(__NFUN_119__(PersonController(Other.Controller), none), Other.bFriendWithAuthority))
	{
		return true;
	}
	return false;
	return;
}
