Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CalcScaredRunAnim'
function CalcScaredRunAnim()
{
	local bool ReturnValue;

	// End:0x19
	if(__NFUN_119__(Attacker, none))
	{
		RunFrom = Attacker;		
	}
	else
	{
		// End:0x2F
		if(__NFUN_119__(InterestPawn, none))
		{
			RunFrom = InterestPawn;
		}
	}
	// End:0x14E
	if(__NFUN_119__(RunFrom, none))
	{
		attackerdot = __NFUN_219__(__NFUN_226__(__NFUN_216__(RunFrom.Location, MyPawn.Location)), Vector(MyPawn.Rotation));
		// End:0xAF
		if(__NFUN_176__(attackerdot, -0.5000000))
		{
			// End:0xA1
			if(MyPawn.bIsFeminine)
			{
				runname = 'sf_run1';				
			}
			else
			{
				runname = 's_run1t1';
			}			
		}
		else
		{
			// End:0xE7
			if(MyPawn.bIsFeminine)
			{
				// End:0xD9
				if(__NFUN_154__(__NFUN_167__(2), 0))
				{
					runname = 'sf_run1a';					
				}
				else
				{
					runname = 'sf_run2';
				}				
			}
			else
			{
				runname = 's_run1t2';
			}
		}
		MyPawn.MovementAnims[0] = runname;
		MyPawn.MovementAnims[1] = runname;
		MyPawn.MovementAnims[2] = runname;
		MyPawn.MovementAnims[3] = runname;
		return true;
	}
	return false;
	return;
}
