Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalController.BaseChange'
function BaseChange()
{
	local float decorMass;

	// End:0x14
	if(MyPawn.bInterpolating)
	{
		return;
	}
	// End:0x54
	if(__NFUN_130__(__NFUN_114__(MyPawn.Base, none), __NFUN_154__(int(MyPawn.Physics), int(0))))
	{
		MyPawn.__NFUN_3970__(2);		
	}
	else
	{
		// End:0x7F
		if(__NFUN_119__(PeoplePart(MyPawn.Base), none))
		{
			MyPawn.JumpOffPawn();			
		}
		else
		{
			// End:0xCC
			if(__NFUN_119__(Pawn(MyPawn.Base), none))
			{
				// End:0xC9
				if(__NFUN_129__(Pawn(MyPawn.Base).bCanBeBaseForPawns))
				{
					MyPawn.JumpOffPawn();
				}				
			}
			else
			{
				// End:0x1B2
				if(__NFUN_130__(__NFUN_119__(Decoration(MyPawn.Base), none), __NFUN_176__(MyPawn.Velocity.Z, float(-400))))
				{
					decorMass = __NFUN_245__(Decoration(MyPawn.Base).Mass, 1.0000000);
					MyPawn.Base.TakeDamage(int(__NFUN_172__(__NFUN_171__(__NFUN_172__(__NFUN_171__(float(-2), MyPawn.Mass), decorMass), MyPawn.Velocity.Z), float(400))), MyPawn, MyPawn.Location, __NFUN_213__(0.5000000, MyPawn.Velocity), Class'Engine.Crushed');
				}
			}
		}
	}
	return;
}
