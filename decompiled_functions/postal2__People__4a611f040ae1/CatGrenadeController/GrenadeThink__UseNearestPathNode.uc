Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatGrenadeController.GrenadeThink.UseNearestPathNode'
function UseNearestPathNode()
{
	local float userad;

	// End:0x18
	if(__NFUN_180__(UseSize, float(0)))
	{
		UseSize = DervishEndRadius;
	}
	MyPawn.__NFUN_3970__(2);
	checkpoint = Pawn.Location;
	__NFUN_184__(checkpoint.Z, Pawn.CollisionHeight);
	// End:0x162
	foreach __NFUN_310__(Class'Engine.PathNode', nextpnode, userad, Pawn.Location)
	{
		// End:0x161
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(nextpnode, none), __NFUN_119__(nextpnode, PathNode(Pawn.Anchor))), __NFUN_119__(nextpnode, OldEndGoal)), __NFUN_132__(__NFUN_129__(MyPawn.bCanEnterHomes), __NFUN_254__(nextpnode.Tag, MyPawn.HomeTag))))
		{
			// End:0x161
			if(__NFUN_548__(nextpnode.Location, checkpoint))
			{
				// End:0x156
				if(__NFUN_176__(__NFUN_195__(), 0.6000000))
				{
					usepoint = nextpnode.Location;
					__NFUN_185__(usepoint.Z, 45.0000000);
					OldEndGoal = nextpnode;
					SetEndPoint(usepoint, UseSize);					
					return;
					// End:0x161
					continue;
				}
				backupnode = nextpnode;
			}
		}		
	}	
	// End:0x182
	if(__NFUN_114__(backupnode, none))
	{
		backupnode = Pawn.Anchor;
	}
	// End:0x1D0
	if(__NFUN_119__(backupnode, none))
	{
		usepoint = backupnode.Location;
		__NFUN_185__(usepoint.Z, 45.0000000);
		OldEndGoal = backupnode;
		SetEndPoint(usepoint, UseSize);		
	}
	else
	{
		SetEndPoint(Pawn.Location, UseSize);
	}
	return;
}
