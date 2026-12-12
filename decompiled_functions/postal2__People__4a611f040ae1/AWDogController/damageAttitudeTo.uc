Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWDogController.damageAttitudeTo'
function damageAttitudeTo()
{
	local @NULL Other;

	// End:0x1A
	if(__NFUN_119__(AWCatPawn(Other), none))
	{
		__NFUN_113__('RunAway');		
	}
	else
	{
		// End:0xAE
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(AWPerson(Other), none), AWPerson(Other).bDogFriend), __NFUN_119__(PersonController(Other.Controller), none)), __NFUN_119__(PersonController(Other.Controller).Attacker, Pawn)))
		{
			// End:0xAB
			if(__NFUN_114__(Attacker, none))
			{
				MyPawn.PlayHurtSound();
				GotoStateSave('RunAway');
			}			
		}
		else
		{
			super.damageAttitudeTo(Other, Damage);
		}
	}
	return;
}
