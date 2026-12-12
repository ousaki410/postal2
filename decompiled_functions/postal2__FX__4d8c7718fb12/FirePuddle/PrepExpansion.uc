Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FirePuddle.PrepExpansion'
function PrepExpansion()
{
	local float UseRadius;

	DamageDistMag = __NFUN_171__(UseRadius, 3.0000000);
	CollisionLocation = __NFUN_215__(FinalLocation, __NFUN_213__(DamageDistMag, vect(0.0000000, 0.0000000, 0.5000000)));
	RadVel = UseRadVel;
	DoSoundAndLight();
	Count = __NFUN_175__(UseRadius, __NFUN_171__(float(2), MinRadius));
	// End:0x74
	if(__NFUN_176__(Count, float(0)))
	{
		Count = 0.0000000;
	}
	__NFUN_184__(Count, float(40));
	// End:0xC4
	if(__NFUN_119__(P2GameInfo(Level.Game), none))
	{
		Count = float(P2GameInfo(Level.Game).ModifyByFireDetail(int(Count)));
	}
	ClientPrepExpansion(Count);
	return;
}
