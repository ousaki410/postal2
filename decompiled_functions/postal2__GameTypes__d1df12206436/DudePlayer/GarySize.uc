Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.GarySize'
function GarySize()
{
	local @NULL checkpawn;

	// End:0x0D
	if(__NFUN_129__(CheatsAllowed()))
	{
		return;
	}
	__NFUN_231__(__NFUN_112__(string(self), " CHEAT: Whatchutalkinbout"));
	ClientMessage("Gary-sizing your bystanders--please wait.");
	// End:0x26F
	foreach __NFUN_313__(Class'FPSGame.FPSPawn', checkpawn)
	{
		// End:0x26E
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(checkpawn.bPlayer), __NFUN_129__(checkpawn.bSliderStasis)), __NFUN_119__(BystanderController(checkpawn.Controller), none)), __NFUN_114__(CashierController(checkpawn.Controller), none)), __NFUN_114__(RWSController(checkpawn.Controller), none)), __NFUN_114__(Gary(checkpawn), none)))
		{
			UseLoc = checkpawn.Location;
			userot = checkpawn.Rotation;
			checkpawn.__NFUN_279__();
			newgary = __NFUN_278__(Class'People.Gary',,, UseLoc, userot, GarySkins[__NFUN_167__(GarySkins.Length)]);
			// End:0x26E
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(newgary, none), __NFUN_114__(newgary.Controller, none)), __NFUN_151__(newgary.Health, 0)))
			{
				newgary.Controller = __NFUN_278__(Class'AIPack.BystanderController');
				// End:0x262
				if(__NFUN_119__(newgary.Controller, none))
				{
					newgary.Controller.Possess(newgary);
					newgary.CheckForAIScript();
					checkinv = newgary.Inventory;
					J0x1FB:

					// End:0x25F [Loop If]
					if(__NFUN_119__(checkinv, none))
					{
						// End:0x248
						if(__NFUN_130__(__NFUN_119__(P2PowerupInv(checkinv), none), __NFUN_155__(P2PowerupInv(checkinv).UseForErrands, 0)))
						{
							newgary.DeleteInventory(checkinv);
							// [Explicit Break]
							goto J0x25F;
						}
						checkinv = checkinv.Inventory;
						// [Loop Continue]
						goto J0x1FB;
					}
					J0x25F:

					// End:0x26E
					continue;
				}
				newgary.__NFUN_279__();
			}
		}		
	}	
	MyPawn.__NFUN_264__(GaryTalking);
	return;
}
