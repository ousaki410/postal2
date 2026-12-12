Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.Dying.ReduceCylinder'
function ReduceCylinder()
{
	local float OldHeight;

	__NFUN_262__(true, false, false);
	OldHeight = CollisionHeight;
	OldRadius = CollisionRadius;
	__NFUN_283__(__NFUN_171__(1.5000000, default.CollisionRadius), CarcassCollisionHeight);
	PrePivot = __NFUN_212__(vect(0.0000000, 0.0000000, 1.0000000), __NFUN_175__(OldHeight, CollisionHeight));
	OldLocation = Location;
	// End:0xCC
	if(__NFUN_129__(__NFUN_267__(__NFUN_216__(OldLocation, PrePivot))))
	{
		__NFUN_283__(OldRadius, CollisionHeight);
		// End:0xCC
		if(__NFUN_129__(__NFUN_267__(__NFUN_216__(OldLocation, PrePivot))))
		{
			__NFUN_283__(CollisionRadius, OldHeight);
			__NFUN_262__(false, false, false);
			PrePivot = vect(0.0000000, 0.0000000, 0.0000000);
			// End:0xCC
			if(__NFUN_129__(__NFUN_267__(OldLocation)))
			{
				ChunkUp(200);
			}
		}
	}
	PrePivot = __NFUN_215__(PrePivot, vect(0.0000000, 0.0000000, 3.0000000));
	return;
}
