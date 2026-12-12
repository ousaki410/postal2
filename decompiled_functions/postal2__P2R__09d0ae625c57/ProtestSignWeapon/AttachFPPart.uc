Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:281 Names Offset:64 Exports Count:98 Exports Offset:32794 Imports Count:166 Imports Offset:31327
GUID:6B0DB2D945E09F9F2BBD13987A2BFE8B
Generations Count:1
Performing command: 'obj decompile P2R.ProtestSignWeapon.AttachFPPart'
simulated function AttachFPPart()
{
	local @NULL PC;

	P = Pawn(Owner);
	PC = PlayerController(P.Controller);
	// End:0x88
	if(__NFUN_130__(__NFUN_130__(P.IsLocallyControlled(), __NFUN_119__(PC, none)), __NFUN_129__(PC.bBehindView)))
	{
		// End:0x78
		if(__NFUN_114__(A, none))
		{
			A = __NFUN_278__(Class'P2R.ProtestSign', self);
		}
		AttachToBone(A, 'shuvel');
	}
	// End:0xC3
	if(__NFUN_130__(__NFUN_119__(A, none), __NFUN_254__(A.AttachmentBone, 'None')))
	{
		A.Skins[0] = InvisSkinTex;
	}
	return;
}
