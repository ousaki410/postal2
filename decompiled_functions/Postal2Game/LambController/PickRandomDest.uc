Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.PickRandomDest'
function PickRandomDest()
{
	local float UseDestRad;

	// End:0x53
	if(__NFUN_119__(HomeList.Node, none))
	{
		hnode = HomeNode(FindRandomNode(HomeList.Node, HomeList.Length));
		nextpnode = hnode;
		HomeList.Node = hnode;		
	}
	else
	{
		nextpnode = FindRandomPathNodeDest();
		// End:0x73
		if(__NFUN_114__(nextpnode, none))
		{
			nextpnode = __NFUN_525__();
		}
	}
	hnode = HomeNode(nextpnode);
	// End:0x13A
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(nextpnode, none), __NFUN_119__(AutoDoor(nextpnode), none)), __NFUN_130__(__NFUN_119__(hnode, none), __NFUN_132__(__NFUN_129__(FPSPawn(Pawn).bCanEnterHomes), __NFUN_130__(__NFUN_255__(FPSPawn(Pawn).HomeTag, 'None'), __NFUN_255__(hnode.Tag, FPSPawn(Pawn).HomeTag))))), __NFUN_130__(__NFUN_114__(hnode, none), FPSPawn(Pawn).bCanEnterHomes)))
	{
		return false;		
	}
	else
	{
		// End:0x152
		if(__NFUN_180__(UseDestRad, float(0)))
		{
			UseDestRad = 70.0000000;
		}
		SetEndGoal(nextpnode, UseDestRad);
	}
	return true;
	return;
}
