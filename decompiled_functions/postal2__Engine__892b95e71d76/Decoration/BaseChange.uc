Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Decoration.BaseChange'
singular function BaseChange()
{
	// End:0x4F
	if(__NFUN_176__(Velocity.Z, float(-500)))
	{
		TakeDamage(int(__NFUN_175__(float(1), __NFUN_172__(Velocity.Z, float(30)))), Instigator, Location, vect(0.0000000, 0.0000000, 0.0000000), Class'Engine.Crushed');
	}
	// End:0x8A
	if(__NFUN_114__(Base, none))
	{
		// End:0x87
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bInterpolating), bPushable), __NFUN_154__(int(Physics), int(0))))
		{
			__NFUN_3970__(2);
		}		
	}
	else
	{
		// End:0x140
		if(__NFUN_119__(Pawn(Base), none))
		{
			Base.TakeDamage(int(__NFUN_172__(__NFUN_171__(float(int(__NFUN_175__(float(1), __NFUN_172__(Velocity.Z, float(400))))), Mass), Base.Mass)), Instigator, Location, __NFUN_213__(0.5000000, Velocity), Class'Engine.Crushed');
			Velocity.Z = 100.0000000;
			// End:0x128
			if(__NFUN_176__(__NFUN_195__(), 0.5000000))
			{
				__NFUN_184__(Velocity.X, float(70));				
			}
			else
			{
				__NFUN_184__(Velocity.Y, float(70));
			}
			__NFUN_3970__(2);			
		}
		else
		{
			// End:0x207
			if(__NFUN_130__(__NFUN_119__(Decoration(Base), none), __NFUN_176__(Velocity.Z, float(-500))))
			{
				Base.TakeDamage(int(__NFUN_175__(float(1), __NFUN_172__(__NFUN_171__(__NFUN_172__(Mass, Base.Mass), Velocity.Z), float(30)))), Instigator, Location, __NFUN_213__(0.2000000, Velocity), Class'Engine.Crushed');
				Velocity.Z = 100.0000000;
				// End:0x1EF
				if(__NFUN_176__(__NFUN_195__(), 0.5000000))
				{
					__NFUN_184__(Velocity.X, float(70));					
				}
				else
				{
					__NFUN_184__(Velocity.Y, float(70));
				}
				__NFUN_3970__(2);				
			}
			else
			{
				Instigator = none;
			}
		}
	}
	return;
}
