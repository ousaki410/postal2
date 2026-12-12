Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2AmmoInv.HurtingAttacker'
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
