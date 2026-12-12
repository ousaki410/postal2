Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.GetSoundActor'
function GetSoundActor()
{
	local @NULL ReturnValue;

	p2p = P2Player(ViewportOwner.Actor);
	// End:0x51
	if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_119__(p2p.MyPawn, none)))
	{
		A = p2p.MyPawn;		
	}
	else
	{
		A = ViewportOwner.Actor;
	}
	return A;
	return;
}
