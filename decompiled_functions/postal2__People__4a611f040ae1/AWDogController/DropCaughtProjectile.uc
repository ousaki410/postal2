Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWDogController.DropCaughtProjectile'
function DropCaughtProjectile()
{
	local @NULL UseLoc;

	// End:0x49
	if(__NFUN_119__(MyBone, none))
	{
		UseLoc = MyBone.Location;
		userot = MyBone.Rotation;
		MyBone.__NFUN_279__();
		MyBone = none;		
	}
	else
	{
		usecoords = Pawn.GetBoneCoords(MouthBone);
		UseLoc = usecoords.Origin;
	}
	// End:0x98
	if(__NFUN_119__(CaughtProjectilePickupClass, none))
	{
		DroppedBone = __NFUN_278__(CaughtProjectilePickupClass,,, UseLoc, userot);
	}
	CaughtProjectilePickupClass = none;
	// End:0xDC
	if(__NFUN_119__(DroppedBone, none))
	{
		newVel.Z = -200.0000000;
		DroppedBone.__NFUN_3970__(2);
		DroppedBone.Velocity = newVel;
	}
	return;
}
