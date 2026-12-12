Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MuggerController.PickSomePrey'
function PickSomePrey()
{
	local @NULL CheckP;

	InterestPawn = none;
	// End:0x1B9
	if(MyPawn.bHasViolentWeapon)
	{
		// End:0x1B8
		foreach __NFUN_321__(Class'Postal2Game.P2Pawn', CheckP, 3000.0000000, MyPawn.Location)
		{
			// End:0x1B7
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_119__(InterestPawn, CheckP)), __NFUN_151__(CheckP.Health, 0)), __NFUN_129__(CheckP.bPersistent)), CanSeePawn(MyPawn, CheckP)), CheckP.__NFUN_303__('Bystander')), __NFUN_129__(SameGang(CheckP))))
			{
				// End:0x14B
				if(__NFUN_129__(CheckP.bPlayer))
				{
					perc = PersonController(CheckP.Controller);
					// End:0x148
					if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(perc.Attacker, none), __NFUN_114__(perc.InterestPawn, none)), __NFUN_114__(CashierController(perc), none)), __NFUN_114__(MuggerController(perc), none)))
					{
						bPickThisGuy = true;
					}					
				}
				else
				{
					// End:0x193
					if(__NFUN_130__(__NFUN_119__(P2Player(CheckP.Controller), none), __NFUN_177__(P2Player(CheckP.Controller).CashPlayerHas(), float(0))))
					{
						bPickThisGuy = true;
					}
				}
				// End:0x1B7
				if(bPickThisGuy)
				{
					InterestPawn = CheckP;
					StateCount = __NFUN_146__(1, __NFUN_167__(2));					
					return;
				}
			}			
		}		
	}
	return;
}
