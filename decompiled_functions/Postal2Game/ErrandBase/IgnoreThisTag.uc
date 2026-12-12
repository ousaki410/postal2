Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ErrandBase.IgnoreThisTag'
function IgnoreThisTag()
{
	local @NULL Other;

	// End:0x1A
	if(__NFUN_255__(IgnoreTag, Other.Tag))
	{
		return false;
	}
	// End:0x31
	if(bIgnoreAfterCompletion)
	{
		// End:0x2E
		if(bCompleted)
		{
			return true;
		}		
	}
	else
	{
		// End:0x3E
		if(__NFUN_129__(bCompleted))
		{
			return true;
		}
	}
	return false;
	return;
}
