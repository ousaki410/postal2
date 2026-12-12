Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.InvestigateDesiredThing.TryToPickItUp'
function TryToPickItUp()
{
	local @NULL ppick;

	SayTime = 0.0000000;
	// End:0x1F2
	if(__NFUN_130__(__NFUN_119__(Pickup(Focus), none), __NFUN_129__(Focus.bDeleteMe)))
	{
		ppick = P2PowerupPickup(Focus);
		// End:0x82
		if(__NFUN_119__(ppick, none))
		{
			// End:0x68
			if(__NFUN_154__(ppick.Tainted, 1))
			{
				bWasTainted = true;
			}
			// End:0x82
			if(ppick.bEdible)
			{
				bWasEdible = true;
			}
		}
		// End:0x13C
		if(__NFUN_130__(__NFUN_130__(ppick.__NFUN_303__('DonutPickup'), MyPawn.__NFUN_303__('Police')), bWasTainted))
		{
			// End:0x13C
			if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
			{
				// End:0x13C
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					P2GameInfoSingle(Level.Game).GetPlayer().GetEntryLevel().EvaluateAchievement(P2GameInfoSingle(Level.Game).GetPlayer(), 'HerePiggyPiggy');
				}
			}
		}
		// End:0x184
		if(bWasEdible)
		{
			// End:0x164
			if(__NFUN_119__(Focus, none))
			{
				FocalPoint = Focus.Location;
			}
			Focus.__NFUN_279__();
			Focus = none;
			__NFUN_113__(__NFUN_284__(), 'YummyFood');			
		}
		else
		{
			MyPawn.bCanPickupInventory = true;
			Focus.Touch(MyPawn);
			MyPawn.bCanPickupInventory = false;
			__NFUN_113__(__NFUN_284__(), 'NormalItem');
		}
		// End:0x1EF
		if(bWasTainted)
		{
			// End:0x1E3
			if(bWasEdible)
			{
				__NFUN_113__(__NFUN_284__(), 'TaintedFood');				
			}
			else
			{
				__NFUN_113__(__NFUN_284__(), 'TaintedStuff');
			}
			return;
		}		
	}
	else
	{
		__NFUN_113__(__NFUN_284__(), 'Complain');
		return;
	}
	return;
}
