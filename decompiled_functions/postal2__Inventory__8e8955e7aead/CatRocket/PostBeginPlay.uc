Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CatRocket.PostBeginPlay'
simulated function PostBeginPlay()
{
	local @NULL Dir;

	super(Actor).PostBeginPlay();
	Dir = Vector(Rotation);
	Velocity = __NFUN_213__(speed, Dir);
	// End:0x56
	if(Class'Postal2Game.P2Player'.static.BloodMode())
	{
		Trail = __NFUN_278__(Class'FX.BloodChunksDripping', self);
		AttachToBone(Trail, 'Bip01 pelvis');
	}
	return;
}
