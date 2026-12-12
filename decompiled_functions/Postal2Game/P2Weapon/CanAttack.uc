Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.CanAttack'
function CanAttack()
{
	local @NULL Other;

	// End:0x23
	if(__NFUN_132__(__NFUN_114__(Instigator, none), __NFUN_114__(Instigator.Controller, none)))
	{
		return false;
	}
	// End:0x41
	if(bMeleeWeapon)
	{
		MaxDist = __NFUN_171__(2.0000000, MaxRange);		
	}
	else
	{
		MaxDist = TraceDist;
	}
	// End:0x78
	if(__NFUN_177__(__NFUN_225__(__NFUN_216__(Instigator.Location, Other.Location)), MaxDist))
	{
		return false;
	}
	return true;
	return;
}
