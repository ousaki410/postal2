Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLMountedWeaponPawn.AddDefaultInventory'
function AddDefaultInventory()
{
	local bool bGotDefault;

	bGotDefault = bGotDefaultInventory;
	super(AWPerson).AddDefaultInventory();
	// End:0x86
	if(__NFUN_129__(bGotDefault))
	{
		// End:0x86
		if(P2GameInfo(Level.Game).InLiebermode())
		{
			CreateInventory(LieberModeWeapon);
			PawnInitialState = 1;
			Controller.ClientSetWeapon(Class'Inventory.HandsWeapon');
			Controller.__NFUN_279__();
			Controller = none;
			Controller = __NFUN_278__(Class'AIPack.BystanderController');
		}
	}
	Controller.ClientSetWeapon(Class'Inventory.HandsWeapon');
	return;
}
