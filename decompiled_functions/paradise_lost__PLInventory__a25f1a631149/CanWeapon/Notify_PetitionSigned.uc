Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.CanWeapon.Notify_PetitionSigned'
simulated function Notify_PetitionSigned()
{
	local @NULL p2p;

	i = 0;
	J0x07:

	// End:0xD0 [Loop If]
	if(__NFUN_150__(i, DonationTable.Length))
	{
		__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(AskedPawn), "vs"), string(DonationTable[i].PawnClass)), string(DonationTable[i].MoneyGiven.Min)), string(DonationTable[i].MoneyGiven.Max)));
		// End:0xC6
		if(AskedPawn.__NFUN_303__(DonationTable[i].PawnClass))
		{
			DonationAmount = int(RandRange(DonationTable[i].MoneyGiven.Min, DonationTable[i].MoneyGiven.Max));
			// [Explicit Break]
			goto J0xD0;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0xD0:

	__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(self), "cause alt fire asked pawn"), string(AskedPawn)), "adding"), string(DonationAmount)));
	PendingMoney = DonationAmount;
	// End:0x13D
	if(__NFUN_119__(Instigator, none))
	{
		p2p = P2Player(Instigator.Controller);
	}
	// End:0x1B0
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_119__(p2p.InterestPawn, none)), __NFUN_119__(PersonController(p2p.InterestPawn.Controller), none)))
	{
		PersonController(p2p.InterestPawn.Controller).CheckTalkerAttention(StateChange);		
	}
	else
	{
		StateChange = 1;
	}
	// End:0x254
	if(__NFUN_154__(int(StateChange), 0))
	{
		// End:0x201
		if(__NFUN_153__(PendingMoney, 100))
		{
			Instigator.PlayOwnedSound(MoneyReceivedLots, 1, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));			
		}
		else
		{
			Instigator.PlayOwnedSound(MoneyReceivedLittle, 1, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
		}
		AmmoType.AddAmmo(PendingMoney);
		__NFUN_165__(DonationsReceived);
		AskingState = 3;		
	}
	else
	{
		AskingState = 2;
	}
	return;
}
