Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AnimalPart.CallDog'
function CallDog()
{
	local @NULL Tosser;

	Dist = 65536.0000000;
	keepdist = Dist;
	// End:0xB2
	foreach __NFUN_321__(Class'Postal2Game.AnimalPawn', CheckP, 2048.0000000)
	{
		// End:0xB1
		if(__NFUN_130__(__NFUN_130__(__NFUN_114__(CheckP.Class, MyAnimalClass), __NFUN_151__(CheckP.Health, 0)), __NFUN_119__(CheckP.Controller, none)))
		{
			Dist = __NFUN_225__(__NFUN_216__(CheckP.Location, Location));
			// End:0xB1
			if(__NFUN_176__(Dist, keepdist))
			{
				keepdist = Dist;
				UseP = CheckP;
			}
		}		
	}	
	// End:0x100
	if(__NFUN_119__(UseP, none))
	{
		cont = AnimalController(UseP.Controller);
		cont.RespondToAnimalCaller(Tosser, self, StateChange);
		// End:0x100
		if(__NFUN_154__(int(StateChange), 1))
		{
			return true;
		}
	}
	return false;
	return;
}
