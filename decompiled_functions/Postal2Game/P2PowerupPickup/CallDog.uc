Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupPickup.CallDog'
function CallDog()
{
	local bool ReturnValue;

	// End:0x110
	if(__NFUN_129__(bEdible))
	{
		Dist = 65536.0000000;
		keepdist = Dist;
		// End:0xBD
		foreach __NFUN_321__(Class'Postal2Game.AnimalPawn', CheckP, 2048.0000000)
		{
			// End:0xBC
			if(__NFUN_130__(__NFUN_130__(__NFUN_114__(CheckP.Class, MyAnimalClass), __NFUN_151__(CheckP.Health, 0)), __NFUN_119__(CheckP.Controller, none)))
			{
				Dist = __NFUN_225__(__NFUN_216__(CheckP.Location, Location));
				// End:0xBC
				if(__NFUN_176__(Dist, keepdist))
				{
					keepdist = Dist;
					UseP = CheckP;
				}
			}			
		}		
		// End:0x110
		if(__NFUN_119__(UseP, none))
		{
			cont = AnimalController(UseP.Controller);
			cont.RespondToAnimalCaller(FPSPawn(Instigator), self, StateChange);
			// End:0x110
			if(__NFUN_154__(int(StateChange), 1))
			{
				return true;
			}
		}
	}
	return false;
	return;
}
