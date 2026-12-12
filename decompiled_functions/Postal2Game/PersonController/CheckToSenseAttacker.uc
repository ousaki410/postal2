Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WaitToAttack.CheckToSenseAttacker'
function CheckToSenseAttacker()
{
	local bool ReturnValue;

	// End:0x92
	if(CanSeeAnyPart(Attacker, MyPawn))
	{
		// End:0x52
		if(__NFUN_177__(__NFUN_219__(__NFUN_226__(__NFUN_216__(Attacker.Location, MyPawn.Location)), Vector(MyPawn.Rotation)), float(0)))
		{
			return true;			
		}
		else
		{
			// End:0x92
			if(Attacker.MakingMovingNoises())
			{
				// End:0x92
				if(__NFUN_176__(__NFUN_225__(__NFUN_216__(MyPawn.Location, Attacker.Location)), float(2000)))
				{
					return true;
				}
			}
		}
	}
	return false;
	return;
}
