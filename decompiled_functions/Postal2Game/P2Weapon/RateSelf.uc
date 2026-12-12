Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.RateSelf'
function RateSelf()
{
	local float ReturnValue;

	// End:0x34
	if(__NFUN_132__(__NFUN_114__(AmmoType, none), __NFUN_129__(HasAmmo())))
	{
		// End:0x2C
		if(__NFUN_129__(bJustMade))
		{
			return -2.0000000;			
		}
		else
		{
			return float(default.AutoSwitchPriority);
		}
	}
	return __NFUN_174__(AIRating, __NFUN_171__(__NFUN_195__(), 0.0200000));
	return;
}
