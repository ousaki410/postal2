Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.ProjectileZap.PointHere'
function PointHere()
{
	local @NULL UseLoc;

	// End:0x1AB
	if(__NFUN_151__(Emitters.Length, 0))
	{
		// End:0x30
		if(bNoActor)
		{
			BeamEmitter(Emitters[0]).DetermineEndPointBy = 5;			
		}
		else
		{
			BeamEmitter(Emitters[0]).BeamEndPoints[0].ActorTag = zapme.Tag;
		}
		BeamEmitter(Emitters[0]).BeamEndPoints[0].offset.X.Max = __NFUN_174__(UseLoc.X, HitRange);
		BeamEmitter(Emitters[0]).BeamEndPoints[0].offset.X.Min = __NFUN_175__(UseLoc.X, HitRange);
		BeamEmitter(Emitters[0]).BeamEndPoints[0].offset.Y.Max = __NFUN_174__(UseLoc.Y, HitRange);
		BeamEmitter(Emitters[0]).BeamEndPoints[0].offset.Y.Min = __NFUN_175__(UseLoc.Y, HitRange);
		BeamEmitter(Emitters[0]).BeamEndPoints[0].offset.Z.Max = __NFUN_174__(UseLoc.Z, HitRange);
		BeamEmitter(Emitters[0]).BeamEndPoints[0].offset.Z.Min = __NFUN_175__(UseLoc.Z, HitRange);
	}
	return;
}
