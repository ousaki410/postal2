Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.SmokeStreak.SetLine'
simulated function SetLine()
{
	local @NULL lstart;

	usevel.X = __NFUN_171__(__NFUN_174__(StartVelocity.X.Max, StartVelocity.X.Min), 0.6500000);
	usevel.Y = __NFUN_171__(__NFUN_174__(StartVelocity.Y.Max, StartVelocity.Y.Min), 0.6500000);
	usevel.Z = __NFUN_171__(__NFUN_174__(StartVelocity.Z.Max, StartVelocity.Z.Min), 0.6500000);
	placement = __NFUN_214__(usevel, float(6));
	__NFUN_223__(placement, __NFUN_213__(__NFUN_225__(placement), UNormal));
	SuperSpriteEmitter(Emitters[0]).LocationShapeExtend = 1;
	SuperSpriteEmitter(Emitters[0]).LineStart = lstart;
	SuperSpriteEmitter(Emitters[0]).LineEnd = lend;
	__NFUN_223__(SuperSpriteEmitter(Emitters[0]).LineStart, placement);
	__NFUN_223__(SuperSpriteEmitter(Emitters[0]).LineEnd, placement);
	SuperSpriteEmitter(Emitters[0]).StartVelocityRange.X.Max = __NFUN_171__(StartVelocity.X.Max, 0.3500000);
	SuperSpriteEmitter(Emitters[0]).StartVelocityRange.X.Min = __NFUN_171__(StartVelocity.X.Min, 0.3500000);
	SuperSpriteEmitter(Emitters[0]).StartVelocityRange.Y.Max = __NFUN_171__(StartVelocity.Y.Max, 0.3500000);
	SuperSpriteEmitter(Emitters[0]).StartVelocityRange.Y.Min = __NFUN_171__(StartVelocity.Y.Min, 0.3500000);
	SuperSpriteEmitter(Emitters[0]).StartVelocityRange.Z.Max = __NFUN_171__(StartVelocity.Z.Max, 0.3500000);
	SuperSpriteEmitter(Emitters[0]).StartVelocityRange.Z.Min = __NFUN_171__(StartVelocity.Z.Min, 0.3500000);
	WindCheckDist = __NFUN_171__(2.0000000, __NFUN_225__(__NFUN_216__(SuperSpriteEmitter(Emitters[0]).LineStart, SuperSpriteEmitter(Emitters[0]).LineEnd)));
	// End:0x2DA
	if(__NFUN_176__(WindCheckDist, float(200)))
	{
		WindCheckDist = 200.0000000;
	}
	CheckWallsForWind();
	return;
}
