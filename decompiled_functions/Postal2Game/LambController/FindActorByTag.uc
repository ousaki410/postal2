Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.FindActorByTag'
function FindActorByTag()
{
	local name UseTag;

	// End:0x41
	if(__NFUN_255__(UseTag, 'None'))
	{
		// End:0x40
		foreach __NFUN_304__(Class'Engine.Actor', CheckA, UseTag)
		{
			// End:0x3F
			if(__NFUN_129__(CheckA.bDeleteMe))
			{				
				return CheckA;
			}			
		}		
	}
	return none;
	return;
}
