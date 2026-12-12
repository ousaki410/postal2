Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameMod.SendPlayerTo'
final function SendPlayerTo()
{
	local @NULL Player;

	peer = __NFUN_126__(URL, "?peer");
	// End:0x34
	if(__NFUN_153__(peer, 0))
	{
		BaseURL = __NFUN_128__(URL, peer);		
	}
	else
	{
		BaseURL = URL;
	}
	pound = __NFUN_126__(BaseURL, "#");
	// End:0x8D
	if(__NFUN_153__(pound, 0))
	{
		MapName = __NFUN_128__(BaseURL, pound);
		TelepadName = __NFUN_234__(BaseURL, __NFUN_147__(__NFUN_147__(__NFUN_125__(BaseURL), pound), 1));		
	}
	else
	{
		MapName = BaseURL;
	}
	PreTravel(Player, MapName, TelepadName, bMaybePawnless);
	// End:0xCB
	if(__NFUN_153__(peer, 0))
	{
		peerstr = "?peer";
	}
	// End:0xF8
	if(__NFUN_123__(TelepadName, ""))
	{
		URL = __NFUN_112__(__NFUN_112__(__NFUN_112__(MapName, "#"), TelepadName), peerstr);		
	}
	else
	{
		URL = __NFUN_112__(MapName, peerstr);
	}
	return;
}
