Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.BaseChange'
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
		// End:0x5A
		if(__NFUN_130__(__NFUN_119__(Base, none), Base.__NFUN_303__('AWZombie')))
		{
			JumpOffPawn();			
		}
		else
		{
			// End:0x132
			if(__NFUN_119__(Pawn(Base), none))
			{
				// End:0x12F
				if(__NFUN_130__(__NFUN_129__(Pawn(Base).bCanBeBaseForPawns), __NFUN_132__(__NFUN_114__(P2MoCapPawn(Base), none), __NFUN_129__(P2MoCapPawn(Base).bIsDeathCrawling))))
				{
					// End:0x129
					if(__NFUN_119__(AnimalController(Pawn(Base).Controller), none))
					{
						Base.TakeDamage(int(__NFUN_172__(__NFUN_171__(float(int(__NFUN_175__(float(1), __NFUN_172__(Velocity.Z, float(400))))), Mass), Base.Mass)), self, Location, __NFUN_213__(0.5000000, Velocity), Class'Engine.Crushed');
					}
					JumpOffPawn();
				}				
			}
			else
			{
				// End:0x1CF
				if(__NFUN_130__(__NFUN_119__(Decoration(Base), none), __NFUN_176__(Velocity.Z, float(-400))))
				{
					decorMass = __NFUN_245__(Decoration(Base).Mass, 1.0000000);
					Base.TakeDamage(int(__NFUN_172__(__NFUN_171__(__NFUN_172__(__NFUN_171__(float(-2), Mass), decorMass), Velocity.Z), float(400))), self, Location, __NFUN_213__(0.5000000, Velocity), Class'Engine.Crushed');					
				}
				else
				{
					// End:0x1E5
					if(__NFUN_119__(PeoplePart(Base), none))
					{
						JumpOffPawn();
					}
				}
			}
		}
	}
	return;
}
