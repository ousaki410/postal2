Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.BaseChange'
function BaseChange()
{
	local float decorMass;

	// End:0x28
	if(__NFUN_132__(ZPawn.bInterpolating, ZPawn.bFloating))
	{
		return;
	}
	// End:0x68
	if(__NFUN_130__(__NFUN_114__(ZPawn.Base, none), __NFUN_154__(int(ZPawn.Physics), int(0))))
	{
		ZPawn.__NFUN_3970__(2);		
	}
	else
	{
		// End:0x93
		if(__NFUN_119__(PeoplePart(ZPawn.Base), none))
		{
			ZPawn.JumpOffPawn();			
		}
		else
		{
			// End:0xE0
			if(__NFUN_119__(Pawn(ZPawn.Base), none))
			{
				// End:0xDD
				if(__NFUN_129__(Pawn(ZPawn.Base).bCanBeBaseForPawns))
				{
					ZPawn.JumpOffPawn();
				}				
			}
			else
			{
				// End:0x1C6
				if(__NFUN_130__(__NFUN_119__(Decoration(ZPawn.Base), none), __NFUN_176__(ZPawn.Velocity.Z, float(-400))))
				{
					decorMass = __NFUN_245__(Decoration(ZPawn.Base).Mass, 1.0000000);
					ZPawn.Base.TakeDamage(int(__NFUN_172__(__NFUN_171__(__NFUN_172__(__NFUN_171__(float(-2), ZPawn.Mass), decorMass), ZPawn.Velocity.Z), float(400))), ZPawn, ZPawn.Location, __NFUN_213__(0.5000000, ZPawn.Velocity), Class'Engine.Crushed');
				}
			}
		}
	}
	return;
}
