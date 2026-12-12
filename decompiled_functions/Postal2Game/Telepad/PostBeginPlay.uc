Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.Telepad.PostBeginPlay'
function PostBeginPlay()
{
	super.PostBeginPlay();
	// End:0x2F
	if(__NFUN_255__(TelemarketerTag, 'None'))
	{
		// End:0x2E
		foreach __NFUN_304__(Class'Postal2Game.Telemarketer', TMarker, TelemarketerTag)
		{
			// End:0x2E
			break;			
		}		
	}
	// End:0x58
	if(__NFUN_255__(LinkpadTag, 'None'))
	{
		// End:0x57
		foreach __NFUN_304__(Class'Postal2Game.Linkpad', MyLinkpad, LinkpadTag)
		{
			// End:0x57
			break;			
		}		
	}
	return;
}
