Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.ExpressItemInterest.BeginState'
function BeginState()
{
	Focus = SupplyPickup;
	// End:0xA8
	if(__NFUN_119__(SupplyInterestSound, none))
	{
		Pawn.__NFUN_264__(SupplyInterestSound, 3, 1.0000000, false, 300.0000000, 1.0000000);
		__NFUN_280__(GetSoundDuration(SupplyInterestSound), false);
		// End:0xA5
		if(__NFUN_130__(__NFUN_119__(PersonPawn(Pawn), none), __NFUN_119__(Head(PersonPawn(Pawn).myHead), none)))
		{
			Head(PersonPawn(Pawn).myHead).Talk(GetSoundDuration(SupplyInterestSound));
		}		
	}
	else
	{
		__NFUN_280__(1.0000000, false);
	}
	return;
}
