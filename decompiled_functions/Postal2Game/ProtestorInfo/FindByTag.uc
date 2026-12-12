Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ProtestorInfo.Init.FindByTag'
function FindByTag()
{
	local name ThisTag;

	// End:0x1D
	foreach __NFUN_304__(Class'Engine.Actor', CheckA, ThisTag)
	{		
		return CheckA;		
	}	
	__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " ERROR: tag not found "), string(ThisTag)));
	return none;
	return;
}
