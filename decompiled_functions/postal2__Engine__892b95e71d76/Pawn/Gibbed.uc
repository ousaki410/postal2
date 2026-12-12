Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.Gibbed'
function Gibbed()
{
	local Class DamageType;

	// End:0x18
	if(__NFUN_180__(DamageType.default.GibModifier, float(0)))
	{
		return false;
	}
	// End:0x31
	if(__NFUN_179__(DamageType.default.GibModifier, float(100)))
	{
		return true;
	}
	// End:0x61
	if(__NFUN_132__(__NFUN_150__(Health, -80), __NFUN_130__(__NFUN_150__(Health, -40), __NFUN_176__(__NFUN_195__(), 0.6000000))))
	{
		return true;
	}
	return false;
	return;
}
