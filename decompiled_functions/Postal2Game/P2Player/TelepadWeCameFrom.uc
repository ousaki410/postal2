Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.TelepadWeCameFrom'
function TelepadWeCameFrom()
{
	local @NULL TLoc;

	closer = 512.0000000;
	// End:0x68
	foreach __NFUN_310__(Class'Postal2Game.Telepad', checkt, 512.0000000, TLoc)
	{
		checkr = __NFUN_225__(__NFUN_216__(checkt.Location, TLoc));
		// End:0x67
		if(__NFUN_176__(checkr, closer))
		{
			closer = checkr;
			closet = checkt;
		}		
	}	
	return closet;
	return;
}
