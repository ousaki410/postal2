Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.DudeTakeDonationMoney'
function DudeTakeDonationMoney()
{
	local int MoneyToGet;

	canweap = ClipboardWeapon(Pawn.Weapon);
	// End:0x8B
	if(bIsForCharity)
	{
		// End:0x8B
		if(__NFUN_119__(canweap, none))
		{
			// End:0x8B
			if(__NFUN_129__(canweap.AmmoType.AddAmmo(MoneyToGet)))
			{
				checkg = P2GameInfoSingle(Level.Game);
				// End:0x8B
				if(__NFUN_119__(checkg, none))
				{
					checkg.CheckForErrandCompletion(canweap, none, none, self, false);
				}
			}
		}
	}
	InterestPawn = none;
	SayTime = MyPawn.Say(MyPawn.myDialog.lThanks);
	__NFUN_280__(__NFUN_174__(SayTime, 1.0000000), false);
	bStillTalking = true;
	return;
}
