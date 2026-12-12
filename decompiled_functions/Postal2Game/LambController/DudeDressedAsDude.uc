Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.DudeDressedAsDude'
function DudeDressedAsDude()
{
	local @NULL CheckP;

	// End:0x4A
	if(P2GameInfo(Level.Game).InNightmareMode())
	{
		// End:0x48
		if(__NFUN_130__(__NFUN_119__(CheckP, none), __NFUN_119__(P2Player(CheckP.Controller), none)))
		{
			return true;
		}
		return false;
	}
	// End:0x8F
	if(__NFUN_119__(CheckP, none))
	{
		p2p = P2Player(CheckP.Controller);
		// End:0x8F
		if(__NFUN_130__(__NFUN_119__(p2p, none), p2p.DudeIsDude()))
		{
			return true;
		}
	}
	return false;
	return;
}
