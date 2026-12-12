Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpHUD.PawnIsVisible'
simulated function PawnIsVisible()
{
	local @NULL vecPawnView;

	// End:0x1A
	if(__NFUN_132__(__NFUN_114__(PawnOwner, none), __NFUN_114__(PlayerOwner, none)))
	{
		return false;
	}
	// End:0x34
	if(__NFUN_119__(PawnOwner, PlayerOwner.Pawn))
	{
		return false;
	}
	// End:0x4C
	if(__NFUN_178__(__NFUN_219__(vecPawnView, X), 0.7000000))
	{
		return false;
	}
	StartTrace = PawnOwner.Location;
	__NFUN_184__(StartTrace.Z, PawnOwner.BaseEyeHeight);
	EndTrace = P.Location;
	__NFUN_184__(EndTrace.Z, P.BaseEyeHeight);
	// End:0xBC
	if(__NFUN_129__(__NFUN_548__(EndTrace, StartTrace)))
	{
		return false;
	}
	return true;
	return;
}
