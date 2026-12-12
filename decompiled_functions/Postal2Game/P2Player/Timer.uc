Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.Timer'
function Timer()
{
	local int SoundIndex;

	// End:0x1FA
	if(__NFUN_130__(bWaitingToTalk, __NFUN_119__(P2Pawn(Pawn), none)))
	{
		// End:0x79
		if(__NFUN_119__(DelayedSaySound, none))
		{
			MyPawn.__NFUN_264__(DelayedSaySound, 5, 1.0000000,,, MyPawn.VoicePitch);
			SayTime = __NFUN_172__(GetSoundDuration(DelayedSaySound), MyPawn.VoicePitch);
			DelayedSaySound = none;			
		}
		else
		{
			// End:0x19E
			if(DelayedSayLine == QuickKillLine)
			{
				// End:0xD4
				if(__NFUN_130__(__NFUN_129__(bQuickKilling), __NFUN_153__(QuickKillSoundIndex, 7)))
				{
					SayTime = __NFUN_174__(P2Pawn(Pawn).Say(DelayedSayLine,, true, __NFUN_147__(7, 1)), 0.5000000);					
				}
				else
				{
					SoundIndex = QuickKillSoundIndex;
					__NFUN_165__(QuickKillSoundIndex);
					// End:0x16E
					if(__NFUN_153__(QuickKillSoundIndex, 7))
					{
						bQuickKilling = false;
						Pawn.__NFUN_264__(QuickKillGoodEndSound, 1);
						DelayedSayLine = QuickKillLine;
						SayTime = GetSoundDuration(QuickKillGoodEndSound);
						__NFUN_280__(SayTime, false);
						bStillTalking = true;
						// End:0x169
						if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
						{
							GetEntryLevel().EvaluateAchievement(self, 'MonsterKill');
						}
						return;						
					}
					else
					{
						SayTime = __NFUN_174__(P2Pawn(Pawn).Say(DelayedSayLine,, true, SoundIndex), 0.5000000);
					}
				}				
			}
			else
			{
				SayTime = __NFUN_174__(P2Pawn(Pawn).Say(DelayedSayLine), 0.5000000);
			}
		}
		bWaitingToTalk = false;
		DelayedSayLine = P2Pawn(Pawn).myDialog.lDude_KillWithGun;
		__NFUN_280__(SayTime, false);		
	}
	else
	{
		bStillTalking = false;
		bStillYelling = false;
	}
	return;
}
