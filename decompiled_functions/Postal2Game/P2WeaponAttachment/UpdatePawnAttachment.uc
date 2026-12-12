Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponAttachment.UpdatePawnAttachment'
simulated function UpdatePawnAttachment()
{
	local bool bClear;

	// End:0x94
	if(__NFUN_130__(__NFUN_154__(int(Level.NetMode), int(NM_Client)), __NFUN_129__(bNetOwner)))
	{
		p2p = P2Pawn(Owner);
		// End:0x94
		if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_114__(p2p.Weapon, none)))
		{
			// End:0x75
			if(__NFUN_129__(bClear))
			{
				p2p.MyWeapAttach = self;				
			}
			else
			{
				p2p.MyWeapAttach = none;
			}
			p2p.ChangeAnimation();
		}
	}
	return;
}
