Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DoorMover.KnockOffBoard'
function KnockOffBoard()
{
	local int bindex;

	WaitTime = 1.0000000;
	AllowOpenTry = false;
	p2p = P2Pawn(Other);
	// End:0xC1
	if(__NFUN_119__(p2p, none))
	{
		// End:0xC1
		if(p2p.Controller.bIsPlayer)
		{
			p2p.Controller.ShakeView(__NFUN_213__(float(10), vect(30.0000000, 0.0000000, 0.0000000)), __NFUN_213__(float(120000), vect(1.0000000, 0.0000000, 0.0000000)), __NFUN_174__(0.1500000, __NFUN_171__(0.0050000, float(10))), __NFUN_213__(float(10), vect(0.0000000, 0.0000000, 0.0300000)), vect(1.0000000, 1.0000000, 1.0000000), 0.2000000);
		}
	}
	__NFUN_264__(BreakBoardSound,, 1.5000000,, 1200.0000000, __NFUN_174__(0.5000000, __NFUN_195__()));
	Boards[bindex].__NFUN_3970__(2);
	Rot = __NFUN_226__(Vector(Rotation));
	Boards[bindex].Velocity.Z = __NFUN_171__(-2.0000000, float(-50));
	Boards[bindex].LifeSpan = 6.0000000;
	Boards[bindex] = none;
	HasBoard[bindex] = 0;
	__NFUN_140__(BoardNum);
	// End:0x1CB
	if(__NFUN_152__(int(BoardNum), 0))
	{
		LockedFront = false;
		LockedBack = false;
		// End:0x1C6
		if(__NFUN_119__(DoorPathNode, none))
		{
			// End:0x1B5
			if(__NFUN_132__(LockedFront, LockedBack))
			{
				DoorPathNode.bBlocked = true;				
			}
			else
			{
				DoorPathNode.bBlocked = false;
			}
		}
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
