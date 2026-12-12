Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EInteraction.GetSoundActor'
function GetSoundActor()
{
	local @NULL ReturnValue;

	p2p = P2Player(ViewportOwner.Actor);
	// End:0x4C
	if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_119__(p2p.MyPawn, none)))
	{
		return p2p.MyPawn;		
	}
	else
	{
		return ViewportOwner.Actor;
	}
	return;
}
