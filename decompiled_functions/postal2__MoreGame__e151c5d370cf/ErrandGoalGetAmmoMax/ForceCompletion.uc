Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ErrandGoalGetAmmoMax.ForceCompletion'
function ForceCompletion()
{
	local @NULL CurPlayer;

	super(ErrandGoal).ForceCompletion(CurPlayer);
	InvPreface = "Inventory.";
	WeapClass = CurPlayer.Pawn.Level.Game.BaseMutator.GetInventoryClass(__NFUN_112__(InvPreface, string(InvClassName)));
	// End:0x12A
	if(__NFUN_119__(CurPlayer, none))
	{
		p2weap = P2Weapon(CurPlayer.Pawn.FindInventoryType(WeapClass));
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " weapon "), string(p2weap)));
		// End:0x12A
		if(__NFUN_119__(p2weap, none))
		{
			__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " ammo "), string(P2AmmoInv(p2weap.AmmoType))));
			P2AmmoInv(p2weap.AmmoType).AddAmmo(P2AmmoInv(p2weap.AmmoType).MaxAmmo);
			p2weap.Finish();
		}
	}
	return;
}
