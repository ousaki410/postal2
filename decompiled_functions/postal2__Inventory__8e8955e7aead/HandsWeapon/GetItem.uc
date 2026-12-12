Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.HandsWeapon.GetItem'
function GetItem()
{
	local @NULL Inv;

	i = 0;
	J0x07:

	// End:0x5D [Loop If]
	if(__NFUN_150__(i, MyItems.Length))
	{
		// End:0x53
		if(__NFUN_114__(MyItems[i].ItemClass, Inv.Class))
		{
			item = MyItems[i].item;
			// [Explicit Break]
			goto J0x5D;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0x5D:

	// End:0x143
	if(__NFUN_114__(item, none))
	{
		// End:0x143
		if(__NFUN_119__(Inv.PickupClass, none))
		{
			ItemMesh = Inv.PickupClass.default.StaticMesh;
			// End:0x143
			if(__NFUN_119__(ItemMesh, none))
			{
				item = __NFUN_278__(Class'Postal2Game.PeoplePart');
				// End:0x143
				if(__NFUN_119__(item, none))
				{
					item.SetStaticMesh(ItemMesh);
					item.SetDrawType(8);
					item.SetDrawScale(0.1000000);
					i = MyItems.Length;
					MyItems.Insert(i, 1);
					MyItems[i].ItemClass = Inv.Class;
					MyItems[i].item = item;
				}
			}
		}
	}
	return item;
	return;
}
