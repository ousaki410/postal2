Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.RaptorPawn.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x17
	if(__NFUN_153__(Damage, 50))
	{
		UseMom = Momentum;
	}
	super.TakeDamage(Damage, instigatedBy, HitLocation, UseMom, DamageType);
	return;
}
