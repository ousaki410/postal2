Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossPawn.Notify_ThrowRight'
function Notify_ThrowRight()
{
	local @NULL ghead;

	// End:0x113
	if(__NFUN_119__(GHomingHeadClass, none))
	{
		usecoords = GetBoneCoords('Bip01 R Hand');
		ghead = __NFUN_278__(GHomingHeadClass, self,, usecoords.Origin);
		// End:0xBD
		if(__NFUN_130__(__NFUN_119__(AWCowBossController(Controller), none), __NFUN_119__(AWCowBossController(Controller).Attacker, none)))
		{
			// End:0x98
			if(__NFUN_119__(GaryHeadHomingProjectile(ghead), none))
			{
				GaryHeadHomingProjectile(ghead).SetTarget(AWCowBossController(Controller).Attacker);
			}
			UseLoc = AWCowBossController(Controller).Attacker.Location;			
		}
		else
		{
			UseLoc = __NFUN_215__(__NFUN_213__(ghead.speed, Vector(Rotation)), Location);
		}
		ghead.PrepVelocity(__NFUN_213__(ghead.speed, __NFUN_226__(__NFUN_216__(UseLoc, usecoords.Origin))));
	}
	return;
}
