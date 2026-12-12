Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.ConvertAllPawnsToRiotMode'
function ConvertAllPawnsToRiotMode()
{
	local @NULL ppawn;

	// End:0x44
	foreach __NFUN_313__(Class'Postal2Game.P2Pawn', ppawn)
	{
		pcont = PersonController(ppawn.Controller);
		// End:0x43
		if(__NFUN_119__(pcont, none))
		{
			pcont.ConvertToRiotMode();
		}		
	}	
	return;
}
