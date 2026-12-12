Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.xDeathMessage.ClientReceive'
static function ClientReceive()
{
	local @NULL P;

	// End:0x89
	if(__NFUN_154__(Switch, 0))
	{
		// End:0x57
		if(__NFUN_114__(RelatedPRI_1, P.PlayerReplicationInfo))
		{
			P.myHUD.LocalizedMessage(default.KillerMessageClass, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);			
		}
		else
		{
			// End:0x89
			if(__NFUN_114__(RelatedPRI_2, P.PlayerReplicationInfo))
			{
				P.ReceiveLocalizedMessage(default.VictimMessageClass, 0, RelatedPRI_1);
			}
		}
	}
	super(LocalMessage).ClientReceive(P, Switch, RelatedPRI_1, RelatedPRI_2, OptionalObject);
	return;
}
