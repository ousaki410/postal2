Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.UseNearestPathNode'
function UseNearestPathNode()
{
	local float userad;

	// End:0x18
	if(__NFUN_180__(UseSize, float(0)))
	{
		UseSize = 70.0000000;
	}
	checkpoint = Pawn.Location;
	__NFUN_184__(checkpoint.Z, Pawn.CollisionHeight);
	// End:0xD1
	foreach __NFUN_310__(Class'Engine.PathNode', nextpnode, userad, Pawn.Location)
	{
		// End:0xD0
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(nextpnode, none), __NFUN_119__(nextpnode, PathNode(Pawn.Anchor))), __NFUN_119__(nextpnode, EndGoal)))
		{
			// End:0xD0
			if(__NFUN_548__(nextpnode.Location, checkpoint))
			{
				SetEndGoal(nextpnode, UseSize);				
				return;
			}
		}		
	}	
	// End:0x102
	if(__NFUN_119__(Pawn.Anchor, none))
	{
		SetEndGoal(Pawn.Anchor, UseSize);		
	}
	else
	{
		SetEndPoint(Pawn.Location, UseSize);
	}
	return;
}
