Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RatOutTarget.PickScapeGoat'
function PickScapeGoat()
{
	local bool ReturnValue;

	// End:0xB3
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, 2048.0000000, MyPawn.Location)
	{
		// End:0xB2
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_119__(CheckP, InterestPawn)), __NFUN_119__(CheckP, Attacker)), __NFUN_151__(CheckP.Health, 0)), __NFUN_119__(CheckP.Weapon, none)), __NFUN_548__(MyPawn.Location, CheckP.Location)))
		{
			SetAttacker(CheckP);			
			return true;
		}		
	}	
	return false;
	return;
}
