Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PissedOnHimself'
function PissedOnHimself()
{
	// End:0x23
	if(__NFUN_130__(__NFUN_119__(AttachedCat, none), __NFUN_129__(AttachedCat.bDeleteMe)))
	{
		return;
	}
	// End:0x214
	if(__NFUN_130__(__NFUN_129__(bStillTalking), __NFUN_119__(P2Pawn(Pawn), none)))
	{
		// End:0x138
		if(__NFUN_114__(P2Pawn(Pawn).MyBodyFire, none))
		{
			SayTime = __NFUN_174__(P2Pawn(Pawn).Say(P2Pawn(Pawn).myDialog.lPissOnSelf), 0.5000000);
			// End:0xC5
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				GetEntryLevel().EvaluateAchievement(self, 'ChokedOnPiss');
			}
			__NFUN_280__(__NFUN_174__(SayTime, 1.5000000), false);
			bStillTalking = true;
			P2Weapon(Pawn.Weapon).ForceEndFire();
			P2Weapon(Pawn.Weapon).UseWaitTime = SayTime;
			Pawn.Weapon.__NFUN_113__('WaitAfterStopping');			
		}
		else
		{
			SayTime = __NFUN_174__(P2Pawn(Pawn).Say(P2Pawn(Pawn).myDialog.lPissOutFireOnSelf), 0.5000000);
			__NFUN_280__(__NFUN_171__(2.0000000, SayTime), false);
			bStillTalking = true;
			bStillYelling = true;
			P2GameInfo(Level.Game).bPlayerPissedHimselfOut = true;
			ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo bPlayerPissedHimselfOut"), string(P2GameInfo(Level.Game).bPlayerPissedHimselfOut)));
		}
	}
	return;
}
