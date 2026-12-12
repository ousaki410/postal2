Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunGaryInv.InfiniteWishesWish'
function InfiniteWishesWish()
{
	local @NULL Dude;

	__NFUN_231__(__NFUN_112__(string(self), ": I wish for infinite wishes"));
	WishType = 3;
	WishTimeRemaining = MiniDudeThirdPersonViewTime;
	Dude = AWDude(Owner);
	// End:0xD0
	if(__NFUN_119__(Dude, none))
	{
		Dude.bLeprechaunMode = true;
		Dude.TurnIntoLeprechaun();
		__NFUN_278__(Class'Postal2Holidays.LeprechaunExplosion',,, Owner.Location);
		p2p = P2Player(Dude.Controller);
		// End:0xD0
		if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_119__(MiniDudeTransformCommentary, none)))
		{
			p2p.SayCustomLine(MiniDudeTransformCommentary);
		}
	}
	__NFUN_113__('InfiniteWishesBackfire');
	return;
}
