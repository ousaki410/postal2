Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponPickup.AnnouncePickup'
function AnnouncePickup()
{
	local @NULL Receiver;

	Receiver.HandlePickup(self);
	// End:0x5B
	if(__NFUN_132__(__NFUN_129__(P2Pawn(Receiver).bPlayer), __NFUN_129__(P2Pawn(Receiver).bPlayerStarting)))
	{
		Receiver.__NFUN_264__(PickupSound,, 2.0000000);
	}
	SetRespawn();
	// End:0xB6
	if(__NFUN_130__(bDeleteMe, bRecordAfterPickup))
	{
		checkg = P2GameInfoSingle(Level.Game);
		// End:0xB6
		if(__NFUN_119__(checkg, none))
		{
			checkg.TheGameState.RecordPickup(Name);
		}
	}
	return;
}
