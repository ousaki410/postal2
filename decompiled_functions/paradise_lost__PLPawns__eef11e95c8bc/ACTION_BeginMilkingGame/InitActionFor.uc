Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ACTION_BeginMilkingGame.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0xEB
	foreach C.__NFUN_313__(Class'PLPawns.BucketWeapon', bukkit)
	{
		P2AmmoInv(bukkit.AmmoType).bShowAmmoOnHud = true;
		P2AmmoInv(bukkit.AmmoType).bShowMaxAmmoOnHud = true;
		P2AmmoInv(bukkit.AmmoType).bShowAmmoAsPercent = true;
		bukkit.AmmoType.AmmoAmount = 0;
		bukkit.AmmoType.MaxAmmo = MilkRequired;
		bukkit.Event = CompletedEvent;
		bukkit.SecondaryMilkRequired = float(MilkRequiredSecondary);
		bukkit.SecondaryEvent = SecondaryEvent;		
	}	
	return false;
	return;
}
