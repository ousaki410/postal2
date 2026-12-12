Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.xMpPawn.AllowRagdoll'
function AllowRagdoll()
{
	local Class DamageType;

	// End:0x31
	if(__NFUN_130__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'), __NFUN_258__(DamageType, Class'BaseFX.OnFireDamage')), __NFUN_129__(bForbidRagdoll)))
	{
		return true;
	}
	return super(P2MoCapPawn).AllowRagdoll(DamageType);
	return;
}
