Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunController.NotifyPlayerPickup'
function NotifyPlayerPickup()
{
	local @NULL PocketLeprechaun;

	// End:0xC7
	if(__NFUN_119__(PostalDude, none))
	{
		// End:0xC7
		if(__NFUN_130__(__NFUN_119__(P2Player(PostalDude.Controller), none), __NFUN_114__(P2Player(PostalDude.Controller).GetInv(200, 0), none)))
		{
			PocketLeprechaun = __NFUN_278__(Class'Postal2Holidays.LeprechaunGaryInv');
			// End:0xC7
			if(__NFUN_119__(PocketLeprechaun, none))
			{
				PocketLeprechaun.GiveTo(PostalDude);
				PlayPickupSound();
				// End:0xB8
				if(__NFUN_119__(P2Player(PostalDude.Controller), none))
				{
					P2Player(PostalDude.Controller).SwitchToThisPowerup(200, 0);
				}
				Pawn.__NFUN_279__();
				__NFUN_279__();
			}
		}
	}
	return;
}
