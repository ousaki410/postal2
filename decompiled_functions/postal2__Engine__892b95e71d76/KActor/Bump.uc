Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.KActor.Bump'
event Bump()
{
	local @NULL Other;

	// End:0x137
	if(bPawnMovesMe)
	{
		hitpawn = Pawn(Other);
		// End:0x137
		if(__NFUN_119__(hitpawn, none))
		{
			// End:0xC0
			if(__NFUN_176__(__NFUN_225__(Velocity), 1000.0000000))
			{
				kv = hitpawn.Velocity;
				// End:0x76
				if(__NFUN_119__(hitpawn.Base, self))
				{
					__NFUN_184__(kv.Z, __NFUN_172__(__NFUN_225__(kv), float(2)));
				}
				kv = __NFUN_214__(__NFUN_212__(kv, hitpawn.Mass), Mass);
				KAddImpulse(kv, __NFUN_216__(Location, __NFUN_213__(float(10), __NFUN_226__(hitpawn.Velocity))));
			}
			// End:0x137
			if(__NFUN_154__(int(hitpawn.Physics), int(1)))
			{
				pv = Velocity;
				pv = __NFUN_214__(__NFUN_212__(pv, Mass), hitpawn.Mass);
				__NFUN_223__(hitpawn.Velocity, pv);
				hitpawn.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
			}
		}
	}
	return;
}
