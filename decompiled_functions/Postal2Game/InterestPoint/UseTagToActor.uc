Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.InterestPoint.UseTagToActor'
function UseTagToActor()
{
	local name UseTag;

	// End:0xC3
	if(__NFUN_255__(UseTag, 'None'))
	{
		UseActor = none;
		// End:0x4E
		foreach __NFUN_304__(Class'Engine.Actor', CheckA, UseTag)
		{
			// End:0x4D
			if(__NFUN_129__(CheckA.bDeleteMe))
			{
				UseActor = CheckA;
				// End:0x4E
				break;
			}			
		}		
		// End:0x8C
		if(__NFUN_114__(UseActor, none))
		{
			__NFUN_231__(__NFUN_112__(__NFUN_168__(string(self), "ERROR: could not match with tag "), string(UseTag)));
		}
		// End:0xC0
		if(__NFUN_114__(UseActor, self))
		{
			__NFUN_231__(__NFUN_168__(string(self), "ERROR: can't link to self"));
			UseActor = none;
		}		
	}
	else
	{
		UseActor = none;
	}
	return;
}
