Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossPawn.Notify_ThrowLeft'
function Notify_ThrowLeft()
{
	local @NULL ghead;

	// End:0xDC
	if(__NFUN_119__(GStraightHeadClass, none))
	{
		usecoords = GetBoneCoords('Bip01 L Hand');
		ghead = __NFUN_278__(GStraightHeadClass, self,, usecoords.Origin);
		// End:0x86
		if(__NFUN_130__(__NFUN_119__(AWCowBossController(Controller), none), __NFUN_119__(AWCowBossController(Controller).Attacker, none)))
		{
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
