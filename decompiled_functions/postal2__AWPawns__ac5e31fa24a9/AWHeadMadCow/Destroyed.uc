Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWHeadMadCow.Destroyed'
function Destroyed()
{
	// End:0x4D
	if(__NFUN_119__(MyZombie, none))
	{
		MyZombie.TakeDamage(MyZombie.Health, LastHurter, MyZombie.Location, vect(0.0000000, 0.0000000, 0.0000000), Class'AWEffects.HeadKillDamage');
	}
	super(Head).Destroyed();
	return;
}
