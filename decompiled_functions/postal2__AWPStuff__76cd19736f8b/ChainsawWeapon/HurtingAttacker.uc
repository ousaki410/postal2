Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ChainsawWeapon.HurtingAttacker'
function HurtingAttacker()
{
	local @NULL Other;

	// End:0x63
	if(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_119__(Instigator, none)))
	{
		// End:0x61
		if(__NFUN_119__(PersonController(Instigator.Controller), none))
		{
			// End:0x5C
			if(__NFUN_114__(PersonController(Instigator.Controller).Attacker, Other))
			{
				return true;				
			}
			else
			{
				return false;
			}			
		}
		else
		{
			return true;
		}
	}
	return false;
	return;
}
