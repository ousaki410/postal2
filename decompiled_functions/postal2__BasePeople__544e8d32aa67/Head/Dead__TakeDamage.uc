Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.Dead.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0x16
	if(__NFUN_132__(bPendingDelete, bDeleteMe))
	{
		return;
	}
	// End:0x66
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
	{
		global.TakeDamage(Dam, instigatedBy, HitLocation, Momentum, ThisDamage);
	}
	return;
}
