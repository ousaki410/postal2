Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.PhotoWeapon.TraceFire'
function TraceFire()
{
	local float Accuracy;

	TurnOffHint();
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StartTrace = GetFireStart(X, Y, Z);
	AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
	EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(__NFUN_174__(YOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Y), float(1000))), __NFUN_212__(__NFUN_213__(__NFUN_174__(ZOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Z), float(1000)));
	X = Vector(AdjustedAim);
	__NFUN_223__(EndTrace, __NFUN_213__(TraceDist, X));
	p2p = P2Player(Instigator.Controller);
	// End:0x202
	if(__NFUN_119__(p2p, none))
	{
		Other = __NFUN_277__(LastHitLocation, HitNormal, EndTrace, StartTrace, true);
		// End:0x142
		if(__NFUN_119__(Other, none))
		{
			EndTrace = LastHitLocation;
		}
		AskingState = 1;
		p2p.DudeAskForMoney(EndTrace, AskRadius, Other, bMoneyGoesToCharity);
		bHasAskedSomeone = __NFUN_119__(p2p.InterestPawn, none);
		// End:0x202
		if(bHasAskedSomeone)
		{
			// End:0x1C8
			if(__NFUN_119__(p2p.InterestPawn.Controller, none))
			{
				AskedPawnController = p2p.InterestPawn.Controller;
			}
			bPreviouslyAsked = HavePreviouslyAsked(p2p.InterestPawn);
			// End:0x202
			if(__NFUN_129__(bPreviouslyAsked))
			{
				AddToAskedList(p2p.InterestPawn);
			}
		}
	}
	return;
}
