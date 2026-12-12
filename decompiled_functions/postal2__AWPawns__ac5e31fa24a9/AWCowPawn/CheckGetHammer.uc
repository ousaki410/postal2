Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowPawn.CheckGetHammer'
function CheckGetHammer()
{
	local @NULL Other;

	// End:0x12F
	if(__NFUN_119__(StuckHammer, none))
	{
		Rot = Vector(Rotation);
		Dir = __NFUN_216__(Other.Location, Location);
		Dir.Z = 0.0000000;
		Dir = __NFUN_226__(Dir);
		dot1 = __NFUN_219__(Rot, Dir);
		// End:0x12F
		if(__NFUN_176__(dot1, -0.8000000))
		{
			RemoveHammer();
			Other.CreateInventory("AWInventory.SledgeWeapon");
			// End:0xB4
			foreach __NFUN_313__(Class'GameTypes.AWPlayer', P)
			{
				// End:0xB4
				break;				
			}			
			P.PickupThrownWeapon(int(Class'AWInventory.SledgeWeapon'.default.InventoryGroup), int(Class'AWInventory.SledgeWeapon'.default.GroupOffset));
			// End:0x12D
			if(__NFUN_119__(ButtPopClass, none))
			{
				butteffects = __NFUN_278__(ButtPopClass, self);
				butteffects.__NFUN_264__(ButtPopSound,,,, 100.0000000, GetRandPitch());
				AttachToBone(butteffects, 'Bip01 pelvis');
			}
			return true;
		}
	}
	return false;
	return;
}
