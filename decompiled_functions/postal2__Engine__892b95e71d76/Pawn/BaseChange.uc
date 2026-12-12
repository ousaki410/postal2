Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.BaseChange'
singular event BaseChange()
{
	local float decorMass;

	// End:0x0B
	if(bInterpolating)
	{
		return;
	}
	// End:0x30
	if(__NFUN_130__(__NFUN_114__(Base, none), __NFUN_154__(int(Physics), int(0))))
	{
		__NFUN_3970__(2);		
	}
	else
	{
		// End:0xBD
		if(__NFUN_119__(Pawn(Base), none))
		{
			// End:0xBA
			if(__NFUN_129__(Pawn(Base).bCanBeBaseForPawns))
			{
				Base.TakeDamage(int(__NFUN_172__(__NFUN_171__(float(int(__NFUN_175__(float(1), __NFUN_172__(Velocity.Z, float(400))))), Mass), Base.Mass)), self, Location, __NFUN_213__(0.5000000, Velocity), Class'Engine.Crushed');
				JumpOffPawn();
			}			
		}
		else
		{
			// End:0x157
			if(__NFUN_130__(__NFUN_119__(Decoration(Base), none), __NFUN_176__(Velocity.Z, float(-400))))
			{
				decorMass = __NFUN_245__(Decoration(Base).Mass, 1.0000000);
				Base.TakeDamage(int(__NFUN_172__(__NFUN_171__(__NFUN_172__(__NFUN_171__(float(-2), Mass), decorMass), Velocity.Z), float(400))), self, Location, __NFUN_213__(0.5000000, Velocity), Class'Engine.Crushed');
			}
		}
	}
	return;
}
