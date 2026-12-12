Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWDude.Notify_SpawnGrenadeHead'
function Notify_SpawnGrenadeHead()
{
	// End:0x0D
	if(__NFUN_114__(myHead, none))
	{
		return;
	}
	// End:0x69
	if(__NFUN_114__(usegrenade, none))
	{
		usegrenade = __NFUN_278__(Class'FPSGame.AnimNotifyActor',,, Location);
		usegrenade.SetDrawType(8);
		usegrenade.SetStaticMesh(Grenade);
		usegrenade.SetDrawScale(0.6500000);		
	}
	else
	{
		DetachFromBone(usegrenade);
	}
	myHead.AttachToBone(usegrenade, 'NODE_Parent');
	usegrenade.SetRelativeLocation(vect(-1.0000000, 8.0000000, -1.3000000));
	usegrenade.SetRelativeRotation(Rotator(vect(0.0000000, 0.0000000, 16000.0000000)));
	return;
}
