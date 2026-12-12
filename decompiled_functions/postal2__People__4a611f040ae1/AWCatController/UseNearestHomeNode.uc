Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.UseNearestHomeNode'
function UseNearestHomeNode()
{
	local float userad;

	// End:0x18
	if(__NFUN_180__(UseSize, float(0)))
	{
		UseSize = 70.0000000;
	}
	checkpoint = Pawn.Location;
	__NFUN_184__(checkpoint.Z, Pawn.CollisionHeight);
	// End:0x10A
	foreach __NFUN_310__(Class'FPSGame.HomeNode', nextpnode, userad, Pawn.Location)
	{
		// End:0x109
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(nextpnode, none), __NFUN_119__(nextpnode, HomeNode(Pawn.Anchor))), __NFUN_119__(nextpnode, EndGoal)), __NFUN_132__(__NFUN_129__(MyPawn.bCanEnterHomes), __NFUN_254__(nextpnode.Tag, MyPawn.HomeTag))))
		{
			// End:0x109
			if(__NFUN_548__(nextpnode.Location, checkpoint))
			{
				SetEndGoal(nextpnode, UseSize);				
				return true;
			}
		}		
	}	
	// End:0x13B
	if(__NFUN_119__(Pawn.Anchor, none))
	{
		SetEndGoal(Pawn.Anchor, UseSize);		
	}
	else
	{
		SetEndPoint(Pawn.Location, UseSize);
	}
	return false;
	return;
}
