Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mover.EncroachingOn'
function EncroachingOn()
{
	local @NULL Other;

	// End:0x78
	if(__NFUN_132__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_114__(Pawn(Other).Controller, none)), Other.__NFUN_303__('Decoration')))
	{
		Other.TakeDamage(10000, none, Other.Location, vect(0.0000000, 0.0000000, 0.0000000), Class'Engine.Crushed');
		return false;
	}
	// End:0xC4
	if(Other.__NFUN_303__('Pickup'))
	{
		// End:0xC2
		if(__NFUN_130__(__NFUN_129__(Other.bAlwaysRelevant), __NFUN_114__(Other.Owner, none)))
		{
			Other.__NFUN_279__();
		}
		return false;
	}
	// End:0xE6
	if(Other.__NFUN_303__('Fragment'))
	{
		Other.__NFUN_279__();
		return false;
	}
	// End:0xFC
	if(Other.__NFUN_303__('FireMatch'))
	{
		return false;
	}
	// End:0x140
	if(__NFUN_155__(EncroachDamage, 0))
	{
		Other.TakeDamage(EncroachDamage, Instigator, Other.Location, vect(0.0000000, 0.0000000, 0.0000000), Class'Engine.Crushed');
	}
	P = Pawn(Other);
	// End:0x1EB
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P, none), __NFUN_119__(P.Controller, none)), P.IsPlayerPawn()))
	{
		// End:0x19F
		if(__NFUN_255__(PlayerBumpEvent, 'None'))
		{
			Bump(Other);
		}
		// End:0x1EB
		if(__NFUN_130__(__NFUN_119__(P.Base, self), __NFUN_114__(P.Controller.PendingMover, self)))
		{
			P.Controller.UnderLift(self);
		}
	}
	// End:0x20F
	if(__NFUN_154__(int(MoverEncroachType), int(0)))
	{
		Leader.MakeGroupStop();
		return true;		
	}
	else
	{
		// End:0x25B
		if(__NFUN_154__(int(MoverEncroachType), int(1)))
		{
			Leader.MakeGroupReturn();
			// End:0x256
			if(Other.__NFUN_303__('Pawn'))
			{
				Pawn(Other).PlayMoverHitSound();
			}
			return true;			
		}
		else
		{
			// End:0x284
			if(__NFUN_154__(int(MoverEncroachType), int(2)))
			{
				Other.KilledBy(Instigator);
				return false;				
			}
			else
			{
				// End:0x296
				if(__NFUN_154__(int(MoverEncroachType), int(3)))
				{
					return false;
				}
			}
		}
	}
	return;
}
