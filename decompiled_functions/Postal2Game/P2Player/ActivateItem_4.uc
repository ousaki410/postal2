Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerWatchRocket.ActivateItem'
exec function ActivateItem()
{
	// End:0x47
	if(ViewTarget.__NFUN_303__('LauncherProjectile'))
	{
		P2Projectile(ViewTarget).GenExplosion(ViewTarget.Location, vect(0.0000000, 0.0000000, 1.0000000), none);		
	}
	else
	{
		// End:0x79
		if(__NFUN_119__(P2Projectile(ViewTarget), none))
		{
			P2Projectile(ViewTarget).BlowUp(ViewTarget.Location);
		}
	}
	return;
}
