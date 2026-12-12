Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupPickup.PersistentRestore'
static function PersistentRestore()
{
	local @NULL Info;

	aClass = Class<Actor>(DynamicLoadObject(Info.ClassName, Class'Core.Class'));
	Pickup = P2PowerupPickup(Other.__NFUN_278__(aClass, Other, Info.Tag, Info.Location, Info.Rotation));
	Pickup.AmountToAdd = Info.AmountToAdd;
	Pickup.SetStaticMesh(Info.StaticMesh);
	Pickup.bPersistent = true;
	Pickup.bRecordAfterPickup = false;
	Pickup.FindGround();
	return Pickup;
	return;
}
