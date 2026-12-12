Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.RemoveGottenPickups'
function RemoveGottenPickups()
{
	local @NULL CheckP;

	Lname = ParseLevelName(Level.GetLocalURL());
	// End:0xC6
	foreach __NFUN_304__(Class'Engine.Pickup', CheckP)
	{
		DelMe = CheckP;
		// End:0xC5
		if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(P2WeaponPickup(DelMe), none), P2WeaponPickup(DelMe).bRecordAfterPickup), __NFUN_130__(__NFUN_119__(P2PowerupPickup(DelMe), none), P2PowerupPickup(DelMe).bRecordAfterPickup)), __NFUN_130__(__NFUN_119__(P2AmmoPickup(DelMe), none), P2AmmoPickup(DelMe).bRecordAfterPickup)))
		{
			FindInPickupList(DelMe, Lname);
		}		
	}	
	return;
}
