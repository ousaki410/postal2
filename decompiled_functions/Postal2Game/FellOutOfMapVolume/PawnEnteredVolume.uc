Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.FellOutOfMapVolume.PawnEnteredVolume'
event PawnEnteredVolume()
{
	local @NULL Other;

	// End:0x4D
	if(__NFUN_130__(__NFUN_119__(Other.Controller, none), __NFUN_119__(P2Player(Other.Controller), none)))
	{
		P2Player(Other.Controller).HandleStuckPlayer(1);
	}
	super.PawnEnteredVolume(Other);
	return;
}
