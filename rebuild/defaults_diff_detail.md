# defaultproperties 全量 diff 明细（源码 .uc vs 原版 .u，usagi pkg defaults --all + 强归一化）

| 包 | 类数 | 源码 defaults 项 | 一致 | 差异 | 备注 |
|---|---:|---:|---:|---:|---|
| AIPack | 44 | 84 | 82 | 2 |  |
| AWEffects | 53 | 944 | 245 | 699 |  |
| AWGame | 1 | 0 | 0 | 0 |  |
| AWInventory | 31 | 452 | 436 | 16 |  |
| AWPStuff | 71 | 660 | 548 | 112 |  |
| AWPStuffToo | 15 | 217 | 72 | 145 |  |
| AWPawns | 72 | 803 | 300 | 503 |  |
| AWShell | 8 | 26 | 26 | 0 |  |
| AWWrapGame | 1 | 0 | 0 | 0 |  |
| BaseFX | 77 | 281 | 238 | 43 |  |
| BasePeople | 89 | 1002 | 246 | 756 |  |
| Core | 7 | 17 | 17 | 0 |  |
| EDStuff | 47 | 867 | 788 | 79 |  |
| Editor | 16 | 102 | 85 | 17 |  |
| Engine | 208 | 1144 | 944 | 200 |  |
| FPSGame | 130 | 918 | 453 | 465 |  |
| FX | 193 | 3945 | 1420 | 2525 |  |
| FX2 | 36 | 494 | 147 | 347 |  |
| Fire | 7 | 0 | 0 | 0 |  |
| GameTypes | 57 | 461 | 211 | 250 |  |
| Inventory | 257 | 3494 | 3154 | 340 |  |
| IpDrv | 7 | 19 | 14 | 5 |  |
| MoreGame | 66 | 127 | 121 | 6 |  |
| MultiBase | 53 | 286 | 241 | 45 |  |
| MultiGame | 61 | 663 | 506 | 157 |  |
| MultiStuff | 36 | 288 | 23 | 265 |  |
| P2R | 10 | 90 | 83 | 7 |  |
| People | 34 | 502 | 178 | 324 |  |
| Postal2Extras | 16 | 153 | 48 | 105 |  |
| Postal2Game | 136 | 1401 | 954 | 447 |  |
| Postal2Holidays | 50 | 735 | 216 | 519 |  |
| PostalArcade | 21 | 95 | 95 | 0 |  |
| ReopeningJune2016Scr | 4 | 0 | 0 | 0 |  |
| Setup | 5 | 0 | 0 | 0 | no shipped .u |
| Shell | 158 | 1920 | 1329 | 591 |  |
| UBrowser | 63 | 236 | 232 | 4 |  |
| UDebugMenu | 12 | 98 | 46 | 52 |  |
| UTBrowser | 64 | 198 | 194 | 4 |  |
| UTServerAdmin | 4 | 40 | 40 | 0 |  |
| UWeb | 7 | 8 | 7 | 1 |  |
| UWindow | 81 | 183 | 118 | 65 |  |
| UnrealEd | 7 | 12 | 9 | 3 |  |
| WorkshopSample | 16 | 0 | 0 | 0 | no shipped .u |
| **合计** | **2331** | **22965** | **13866** | **9099** | |

## 差异逐条（包 | 类 | 项 | 类别 | 源码值 | 原版值）

AIPack | BystanderController | LookZombieClass | NOT_IN_ORIGINAL | Class'AWZombie' | 
AIPack | PoliceController | LookZombieClass | NOT_IN_ORIGINAL | Class'AWZombie' | 
AWEffects | BossMilkTrail | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
AWEffects | BossMilkTrail | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | BossMilkTrail | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | BossMilkTrail | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
AWEffects | BossMilkTrail | MaxParticles | NOT_IN_ORIGINAL | 20 | 
AWEffects | BossMilkTrail | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
AWEffects | BossMilkTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | BossMilkTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=10.000000),Y=(Min=40.000000,Max=50.000000)) | 
AWEffects | BossMilkTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | BossMilkTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.waterblobs' | Texture'Engine.S_Emitter'
AWEffects | BossMilkTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | BossMilkTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | BossMilkTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.250000,Max=2.250000) | 
AWEffects | BossMilkTrail | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=-20.000000)) | 
AWEffects | BossMilkTrail | Name | NOT_IN_ORIGINAL | "SpriteEmitter34" | 
AWEffects | BossMilkTrail | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-2.000000,Max=2.000000),Y=(Min=-2.000000,Max=2.000000),Z=(Min=-2.000000,Max=2.000000)) | 
AWEffects | ButtHitEffects | Acceleration | NOT_IN_ORIGINAL | (Z=-80.000000) | 
AWEffects | ButtHitEffects | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | ButtHitEffects | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | ButtHitEffects | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
AWEffects | ButtHitEffects | MaxParticles | NOT_IN_ORIGINAL | 20 | 
AWEffects | ButtHitEffects | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
AWEffects | ButtHitEffects | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | ButtHitEffects | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
AWEffects | ButtHitEffects | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | ButtHitEffects | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | ButtHitEffects | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=25.000000)) | 
AWEffects | ButtHitEffects | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
AWEffects | ButtHitEffects | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | ButtHitEffects | Texture | VALUE_DIFF | Texture'nathans.Skins.waterblobs' | Texture'Engine.S_Emitter'
AWEffects | ButtHitEffects | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | ButtHitEffects | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | ButtHitEffects | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
AWEffects | ButtHitEffects | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.300000,Max=2.000000) | 
AWEffects | ButtHitEffects | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-50.000000,Max=-250.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Max=50.000000)) | 
AWEffects | ButtHitEffects | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=1.000000),Y=(Min=1.000000,Max=1.000000),Z=(Min=1.000000,Max=1.000000)) | 
AWEffects | ButtHitEffects | Name | NOT_IN_ORIGINAL | "SpriteEmitter113" | 
AWEffects | ButtPopEffects | Acceleration | NOT_IN_ORIGINAL | (Z=-80.000000) | 
AWEffects | ButtPopEffects | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | ButtPopEffects | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | ButtPopEffects | MaxParticles | NOT_IN_ORIGINAL | 12 | 
AWEffects | ButtPopEffects | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
AWEffects | ButtPopEffects | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | ButtPopEffects | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
AWEffects | ButtPopEffects | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | ButtPopEffects | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | ButtPopEffects | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=15.000000)) | 
AWEffects | ButtPopEffects | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
AWEffects | ButtPopEffects | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | ButtPopEffects | Texture | VALUE_DIFF | Texture'nathans.Skins.waterblobs' | Texture'Engine.S_Emitter'
AWEffects | ButtPopEffects | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | ButtPopEffects | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | ButtPopEffects | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
AWEffects | ButtPopEffects | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.200000) | 
AWEffects | ButtPopEffects | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=-150.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Max=50.000000)) | 
AWEffects | ButtPopEffects | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=1.000000),Y=(Min=1.000000,Max=1.000000),Z=(Min=1.000000,Max=1.000000)) | 
AWEffects | ButtPopEffects | Name | NOT_IN_ORIGINAL | "SpriteEmitter121" | 
AWEffects | CowChargeDust | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | CowChargeDust | MaxParticles | NOT_IN_ORIGINAL | 20 | 
AWEffects | CowChargeDust | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-60.000000,Max=60.000000),Y=(Min=-60.000000,Max=60.000000),Z=(Min=-10.000000,Max=10.000000)) | 
AWEffects | CowChargeDust | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | CowChargeDust | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
AWEffects | CowChargeDust | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | CowChargeDust | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | CowChargeDust | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=30.000000,Max=65.000000)) | 
AWEffects | CowChargeDust | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 20.000000 | 
AWEffects | CowChargeDust | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | CowChargeDust | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
AWEffects | CowChargeDust | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | CowChargeDust | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | CowChargeDust | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | CowChargeDust | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=1.000000) | 
AWEffects | CowChargeDust | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Max=30.000000)) | 
AWEffects | CowChargeDust | Name | NOT_IN_ORIGINAL | "SpriteEmitter76" | 
AWEffects | CowFinishDust | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | CowFinishDust | MaxParticles | NOT_IN_ORIGINAL | 15 | 
AWEffects | CowFinishDust | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-60.000000,Max=60.000000),Y=(Min=-60.000000,Max=60.000000),Z=(Min=-10.000000,Max=10.000000)) | 
AWEffects | CowFinishDust | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | CowFinishDust | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
AWEffects | CowFinishDust | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | CowFinishDust | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | CowFinishDust | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=30.000000,Max=65.000000)) | 
AWEffects | CowFinishDust | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
AWEffects | CowFinishDust | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | CowFinishDust | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
AWEffects | CowFinishDust | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | CowFinishDust | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | CowFinishDust | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | CowFinishDust | LifetimeRange | NOT_IN_ORIGINAL | (Max=5.000000) | 
AWEffects | CowFinishDust | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Max=25.000000)) | 
AWEffects | CowFinishDust | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=1.500000),Y=(Min=1.000000,Max=1.500000)) | 
AWEffects | CowFinishDust | Name | NOT_IN_ORIGINAL | "SpriteEmitter97" | 
AWEffects | CowHeadChunkFall | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'Timb_mesh.fooo.nasty_deli2_timb' | 
AWEffects | CowHeadChunkFall | Acceleration | NOT_IN_ORIGINAL | (Z=-800.000000) | 
AWEffects | CowHeadChunkFall | UseCollision | NOT_IN_ORIGINAL | True | 
AWEffects | CowHeadChunkFall | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.500000),Y=(Min=0.500000,Max=0.500000),Z=(Min=0.500000,Max=0.500000)) | 
AWEffects | CowHeadChunkFall | UseMaxCollisions | NOT_IN_ORIGINAL | True | 
AWEffects | CowHeadChunkFall | MaxCollisions | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
AWEffects | CowHeadChunkFall | SpawnFromOtherEmitter | NOT_IN_ORIGINAL | 1 | 
AWEffects | CowHeadChunkFall | SpawnAmount | NOT_IN_ORIGINAL | 1 | 
AWEffects | CowHeadChunkFall | CollisionSound | NOT_IN_ORIGINAL | PTSC_LinearGlobal | 
AWEffects | CowHeadChunkFall | CollisionSoundIndex | NOT_IN_ORIGINAL | (Max=1.000000) | 
AWEffects | CowHeadChunkFall | CollisionSoundProbability | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
AWEffects | CowHeadChunkFall | MaxParticles | NOT_IN_ORIGINAL | 25 | 
AWEffects | CowHeadChunkFall | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-400.000000,Max=400.000000),Y=(Min=-400.000000,Max=400.000000),Z=(Min=-5.000000,Max=5.000000)) | 
AWEffects | CowHeadChunkFall | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | CowHeadChunkFall | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000),Y=(Max=1.000000),Z=(Max=1.000000)) | 
AWEffects | CowHeadChunkFall | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000),Y=(Max=1.000000),Z=(Max=1.000000)) | 
AWEffects | CowHeadChunkFall | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | CowHeadChunkFall | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=30.000000),Y=(Min=20.000000,Max=30.000000)) | 
AWEffects | CowHeadChunkFall | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 4.000000 | 
AWEffects | CowHeadChunkFall | LifetimeRange | NOT_IN_ORIGINAL | (Min=10.000000,Max=15.000000) | 
AWEffects | CowHeadChunkFall | InitialDelayRange | NOT_IN_ORIGINAL | (Min=0.600000,Max=1.000000) | 
AWEffects | CowHeadChunkFall | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-100.000000,Max=-200.000000)) | 
AWEffects | CowHeadChunkFall | Name | NOT_IN_ORIGINAL | "SpriteEmitter123" | 
AWEffects | CowHeadChunkFall | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
AWEffects | CowHeadChunkFall | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
AWEffects | CowHeadChunkFall | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodimpacts' | Texture'Engine.S_Emitter'
AWEffects | CowHeadChunkFall | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | CowHeadChunkFall | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | CowHeadChunkFall | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
AWEffects | CowHeadExplode | Acceleration | NOT_IN_ORIGINAL | (Z=-600.000000) | 
AWEffects | CowHeadExplode | MaxParticles | NOT_IN_ORIGINAL | 8 | 
AWEffects | CowHeadExplode | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-20.000000,Max=20.000000)) | 
AWEffects | CowHeadExplode | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | CowHeadExplode | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=1.500000),Y=(Max=1.000000)) | 
AWEffects | CowHeadExplode | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | CowHeadExplode | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=15.000000),Y=(Min=3.000000,Max=15.000000)) | 
AWEffects | CowHeadExplode | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
AWEffects | CowHeadExplode | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
AWEffects | CowHeadExplode | Texture | VALUE_DIFF | Texture'nathans.Skins.skullchunks' | Texture'Engine.S_Emitter'
AWEffects | CowHeadExplode | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | CowHeadExplode | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
AWEffects | CowHeadExplode | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
AWEffects | CowHeadExplode | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.500000,Max=1.500000) | 
AWEffects | CowHeadExplode | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-450.000000,Max=450.000000),Y=(Min=-450.000000,Max=450.000000),Z=(Min=100.000000,Max=700.000000)) | 
AWEffects | CowHeadExplode | Name | NOT_IN_ORIGINAL | "SpriteEmitter80" | 
AWEffects | CowHeadExplode | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | CowHeadExplode | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | CowHeadExplode | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'Timb_mesh.fooo.nasty_deli2_timb' | 
AWEffects | CowHeadExplode | UseCollision | NOT_IN_ORIGINAL | True | 
AWEffects | CowHeadExplode | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.500000),Y=(Min=0.500000,Max=0.500000),Z=(Min=0.500000,Max=0.500000)) | 
AWEffects | CowHeadExplode | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000),Y=(Max=1.000000)) | 
AWEffects | DamageBlock | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | DamageBlock | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | DamageBlock | MaxParticles | NOT_IN_ORIGINAL | 3 | 
AWEffects | DamageBlock | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | DamageBlock | SpinCCWorCW | NOT_IN_ORIGINAL | (X=1.000000) | 
AWEffects | DamageBlock | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.200000,Max=0.300000)) | 
AWEffects | DamageBlock | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | DamageBlock | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=40.000000,Max=50.000000)) | 
AWEffects | DamageBlock | UniformSize | NOT_IN_ORIGINAL | True | 
AWEffects | DamageBlock | Texture | VALUE_DIFF | Texture'nathans.Skins.bigfluidripple' | Texture'Engine.S_Emitter'
AWEffects | DamageBlock | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.600000) | 
AWEffects | DamageBlock | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000)) | 
AWEffects | DamageBlock | Name | NOT_IN_ORIGINAL | "SpriteEmitter96" | 
AWEffects | DamageBlockExplosion | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | DamageBlockExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | DamageBlockExplosion | MaxParticles | NOT_IN_ORIGINAL | 5 | 
AWEffects | DamageBlockExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | DamageBlockExplosion | SpinCCWorCW | NOT_IN_ORIGINAL | (X=1.000000) | 
AWEffects | DamageBlockExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.200000,Max=0.300000)) | 
AWEffects | DamageBlockExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | DamageBlockExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=90.000000,Max=110.000000)) | 
AWEffects | DamageBlockExplosion | UniformSize | NOT_IN_ORIGINAL | True | 
AWEffects | DamageBlockExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.bigfluidripple' | Texture'Engine.S_Emitter'
AWEffects | DamageBlockExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.600000) | 
AWEffects | DamageBlockExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000)) | 
AWEffects | DamageBlockExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter94" | 
AWEffects | DervishBloodMist | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | DervishBloodMist | MaxParticles | NOT_IN_ORIGINAL | 8 | 
AWEffects | DervishBloodMist | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-15.000000,Max=-10.000000)) | 
AWEffects | DervishBloodMist | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | DervishBloodMist | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
AWEffects | DervishBloodMist | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | DervishBloodMist | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | DervishBloodMist | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=35.000000,Max=60.000000)) | 
AWEffects | DervishBloodMist | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 10.000000 | 
AWEffects | DervishBloodMist | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
AWEffects | DervishBloodMist | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
AWEffects | DervishBloodMist | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | DervishBloodMist | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | DervishBloodMist | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | DervishBloodMist | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.800000) | 
AWEffects | DervishBloodMist | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-80.000000,Max=80.000000),Y=(Min=-80.000000,Max=80.000000),Z=(Min=-10.000000,Max=40.000000)) | 
AWEffects | DervishBloodMist | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
AWEffects | DervishBloodMist | Name | NOT_IN_ORIGINAL | "SpriteEmitter101" | 
AWEffects | DervishBloodMist | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
AWEffects | DervishDust | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | DervishDust | MaxParticles | NOT_IN_ORIGINAL | 8 | 
AWEffects | DervishDust | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-15.000000,Max=-10.000000)) | 
AWEffects | DervishDust | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | DervishDust | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
AWEffects | DervishDust | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | DervishDust | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | DervishDust | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=35.000000,Max=60.000000)) | 
AWEffects | DervishDust | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 10.000000 | 
AWEffects | DervishDust | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | DervishDust | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
AWEffects | DervishDust | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | DervishDust | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | DervishDust | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | DervishDust | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.800000) | 
AWEffects | DervishDust | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-80.000000,Max=80.000000),Y=(Min=-80.000000,Max=80.000000),Z=(Min=-10.000000,Max=40.000000)) | 
AWEffects | DervishDust | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
AWEffects | DervishDust | Name | NOT_IN_ORIGINAL | "SpriteEmitter12" | 
AWEffects | DervishDust | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
AWEffects | FootFireBurn | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
AWEffects | FootFireBurn | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | FootFireBurn | MaxParticles | NOT_IN_ORIGINAL | 15 | 
AWEffects | FootFireBurn | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-15.000000)) | 
AWEffects | FootFireBurn | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | FootFireBurn | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
AWEffects | FootFireBurn | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | FootFireBurn | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=30.000000,Max=50.000000)) | 
AWEffects | FootFireBurn | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | FootFireBurn | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup3' | Texture'Engine.S_Emitter'
AWEffects | FootFireBurn | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | FootFireBurn | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | FootFireBurn | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | FootFireBurn | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.700000) | 
AWEffects | FootFireBurn | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000),Z=(Min=200.000000,Max=300.000000)) | 
AWEffects | FootFireBurn | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter32" | 
AWEffects | FootFireEmitter | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
AWEffects | FootFireEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | FootFireEmitter | MaxParticles | NOT_IN_ORIGINAL | 15 | 
AWEffects | FootFireEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-10.000000,Max=10.000000)) | 
AWEffects | FootFireEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | FootFireEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
AWEffects | FootFireEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | FootFireEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=30.000000,Max=50.000000)) | 
AWEffects | FootFireEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | FootFireEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup3' | Texture'Engine.S_Emitter'
AWEffects | FootFireEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | FootFireEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | FootFireEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | FootFireEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.700000) | 
AWEffects | FootFireEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000),Z=(Min=200.000000,Max=300.000000)) | 
AWEffects | FootFireEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter33" | 
AWEffects | GaryBookFire | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | GaryBookFire | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
AWEffects | GaryBookFire | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | GaryBookFire | MaxParticles | NOT_IN_ORIGINAL | 10 | 
AWEffects | GaryBookFire | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-10.000000,Max=10.000000)) | 
AWEffects | GaryBookFire | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | GaryBookFire | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
AWEffects | GaryBookFire | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | GaryBookFire | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=30.000000,Max=50.000000)) | 
AWEffects | GaryBookFire | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | GaryBookFire | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup3' | Texture'Engine.S_Emitter'
AWEffects | GaryBookFire | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | GaryBookFire | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | GaryBookFire | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | GaryBookFire | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.600000) | 
AWEffects | GaryBookFire | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000),Z=(Min=180.000000,Max=250.000000)) | 
AWEffects | GaryBookFire | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter34" | 
AWEffects | GaryHeadFire | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
AWEffects | GaryHeadFire | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | GaryHeadFire | MaxParticles | NOT_IN_ORIGINAL | 10 | 
AWEffects | GaryHeadFire | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-10.000000,Max=10.000000)) | 
AWEffects | GaryHeadFire | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | GaryHeadFire | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
AWEffects | GaryHeadFire | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | GaryHeadFire | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=30.000000,Max=50.000000)) | 
AWEffects | GaryHeadFire | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | GaryHeadFire | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup3' | Texture'Engine.S_Emitter'
AWEffects | GaryHeadFire | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | GaryHeadFire | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | GaryHeadFire | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | GaryHeadFire | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.600000) | 
AWEffects | GaryHeadFire | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000),Z=(Min=25.000000,Max=50.000000)) | 
AWEffects | GaryHeadFire | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter35" | 
AWEffects | GreenGaryHeadFire | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | GreenGaryHeadFire | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
AWEffects | GreenGaryHeadFire | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | GreenGaryHeadFire | MaxParticles | NOT_IN_ORIGINAL | 10 | 
AWEffects | GreenGaryHeadFire | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-10.000000,Max=10.000000)) | 
AWEffects | GreenGaryHeadFire | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | GreenGaryHeadFire | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
AWEffects | GreenGaryHeadFire | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | GreenGaryHeadFire | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=30.000000,Max=50.000000)) | 
AWEffects | GreenGaryHeadFire | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup3' | Texture'Engine.S_Emitter'
AWEffects | GreenGaryHeadFire | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | GreenGaryHeadFire | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | GreenGaryHeadFire | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | GreenGaryHeadFire | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.600000) | 
AWEffects | GreenGaryHeadFire | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000),Z=(Min=25.000000,Max=50.000000)) | 
AWEffects | GreenGaryHeadFire | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter36" | 
AWEffects | GrindLimbBlood | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
AWEffects | GrindLimbBlood | Acceleration | NOT_IN_ORIGINAL | (Z=-400.000000) | 
AWEffects | GrindLimbBlood | MaxParticles | NOT_IN_ORIGINAL | 3 | 
AWEffects | GrindLimbBlood | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
AWEffects | GrindLimbBlood | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | GrindLimbBlood | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | GrindLimbBlood | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=3.000000),Y=(Min=1.000000,Max=3.000000)) | 
AWEffects | GrindLimbBlood | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
AWEffects | GrindLimbBlood | Texture | VALUE_DIFF | Texture'nathans.Skins.skullchunks' | Texture'Engine.S_Emitter'
AWEffects | GrindLimbBlood | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | GrindLimbBlood | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
AWEffects | GrindLimbBlood | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | GrindLimbBlood | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.500000,Max=1.000000) | 
AWEffects | GrindLimbBlood | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-60.000000,Max=60.000000),Y=(Min=-60.000000,Max=60.000000),Z=(Min=150.000000,Max=300.000000)) | 
AWEffects | GrindLimbBlood | Name | NOT_IN_ORIGINAL | "SpriteEmitter67" | 
AWEffects | GrindLimbBlood | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | GrindLimbBlood | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | GrindLimbBlood | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
AWEffects | GurgleBlood | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
AWEffects | GurgleBlood | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
AWEffects | GurgleBlood | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
AWEffects | GurgleBlood | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | GurgleBlood | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=2.000000,Max=6.000000),Y=(Min=10.000000,Max=20.000000)) | 
AWEffects | GurgleBlood | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 7.000000 | 
AWEffects | GurgleBlood | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
AWEffects | GurgleBlood | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodanim2' | Texture'Engine.S_Emitter'
AWEffects | GurgleBlood | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
AWEffects | GurgleBlood | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | GurgleBlood | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | GurgleBlood | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.300000,Max=0.350000) | 
AWEffects | GurgleBlood | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=80.000000,Max=120.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-20.000000,Max=20.000000)) | 
AWEffects | GurgleBlood | Name | NOT_IN_ORIGINAL | "SpriteEmitter16" | 
AWEffects | HeadStartBlast | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
AWEffects | HeadStartBlast | Acceleration | NOT_IN_ORIGINAL | (Z=100.000000) | 
AWEffects | HeadStartBlast | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | HeadStartBlast | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
AWEffects | HeadStartBlast | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | HeadStartBlast | FadeInEndTime | NOT_IN_ORIGINAL | 0.200000 | 
AWEffects | HeadStartBlast | FadeIn | NOT_IN_ORIGINAL | True | 
AWEffects | HeadStartBlast | MaxParticles | NOT_IN_ORIGINAL | 6 | 
AWEffects | HeadStartBlast | StartLocationOffset | NOT_IN_ORIGINAL | (Z=-30.000000) | 
AWEffects | HeadStartBlast | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-45.000000,Max=45.000000),Y=(Min=-45.000000,Max=45.000000),Z=(Min=-5.000000,Max=5.000000)) | 
AWEffects | HeadStartBlast | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.400000,Max=0.600000)) | 
AWEffects | HeadStartBlast | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | HeadStartBlast | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | HeadStartBlast | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=140.000000,Max=180.000000)) | 
AWEffects | HeadStartBlast | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | HeadStartBlast | Texture | VALUE_DIFF | Texture'nathans.Skins.bigfluidripple' | Texture'Engine.S_Emitter'
AWEffects | HeadStartBlast | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | HeadStartBlast | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | HeadStartBlast | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | HeadStartBlast | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.600000,Max=0.700000) | 
AWEffects | HeadStartBlast | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000)) | 
AWEffects | HeadStartBlast | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Max=1.500000)) | 
AWEffects | HeadStartBlast | Name | NOT_IN_ORIGINAL | "SpriteEmitter88" | 
AWEffects | HeadStartBlast | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | HeadStartBlast | SpinCCWorCW | NOT_IN_ORIGINAL | (X=1.000000) | 
AWEffects | HeadStartBlast | UniformSize | NOT_IN_ORIGINAL | True | 
AWEffects | HeadTrail | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | HeadTrail | FadeOutStartTime | NOT_IN_ORIGINAL | -0.500000 | 
AWEffects | HeadTrail | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | HeadTrail | MaxParticles | NOT_IN_ORIGINAL | 15 | 
AWEffects | HeadTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | HeadTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=8.000000,Max=10.000000)) | 
AWEffects | HeadTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | HeadTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.softwhitedot' | Texture'Engine.S_Emitter'
AWEffects | HeadTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.500000) | 
AWEffects | HeadTrail | Name | NOT_IN_ORIGINAL | "SpriteEmitter51" | 
AWEffects | HeadZap | BeamDistanceRange | NOT_IN_ORIGINAL | (Min=120.000000,Max=120.000000) | 
AWEffects | HeadZap | LowFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=-1.000000,Max=1.000000)) | 
AWEffects | HeadZap | LowFrequencyPoints | NOT_IN_ORIGINAL | 5 | 
AWEffects | HeadZap | HighFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=1.000000,Max=3.000000)) | 
AWEffects | HeadZap | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | HeadZap | ColorScaleRepeats | NOT_IN_ORIGINAL | 1.000000 | 
AWEffects | HeadZap | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | HeadZap | MaxParticles | NOT_IN_ORIGINAL | 2 | 
AWEffects | HeadZap | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | HeadZap | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=10.000000)) | 
AWEffects | HeadZap | Texture | VALUE_DIFF | Texture'nathans.Skins.lightning6' | Texture'Engine.S_Emitter'
AWEffects | HeadZap | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.400000,Max=0.600000) | 
AWEffects | HeadZap | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=250.000000,Max=300.000000),Y=(Min=300.000000,Max=300.000000),Z=(Min=100.000000,Max=100.000000)) | 
AWEffects | HeadZap | Name | NOT_IN_ORIGINAL | "BeamEmitter4" | 
AWEffects | HomingHandFire | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | HomingHandFire | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
AWEffects | HomingHandFire | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | HomingHandFire | MaxParticles | NOT_IN_ORIGINAL | 10 | 
AWEffects | HomingHandFire | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-10.000000,Max=10.000000)) | 
AWEffects | HomingHandFire | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | HomingHandFire | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
AWEffects | HomingHandFire | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | HomingHandFire | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=30.000000,Max=50.000000)) | 
AWEffects | HomingHandFire | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup3' | Texture'Engine.S_Emitter'
AWEffects | HomingHandFire | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | HomingHandFire | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | HomingHandFire | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | HomingHandFire | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.600000) | 
AWEffects | HomingHandFire | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000),Z=(Min=200.000000,Max=300.000000)) | 
AWEffects | HomingHandFire | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter6" | 
AWEffects | InjuryFlowEffects | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | InjuryFlowEffects | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
AWEffects | InjuryFlowEffects | MaxParticles | NOT_IN_ORIGINAL | 4 | 
AWEffects | InjuryFlowEffects | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-200.000000,Max=200.000000),Y=(Min=-200.000000,Max=200.000000),Z=(Min=-200.000000,Max=200.000000)) | 
AWEffects | InjuryFlowEffects | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | InjuryFlowEffects | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
AWEffects | InjuryFlowEffects | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | InjuryFlowEffects | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=3.000000)) | 
AWEffects | InjuryFlowEffects | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | InjuryFlowEffects | Texture | VALUE_DIFF | Texture'Zo_Smeg.Special_Brushes.zo_corona2' | Texture'Engine.S_Emitter'
AWEffects | InjuryFlowEffects | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | InjuryFlowEffects | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | InjuryFlowEffects | LifetimeRange | NOT_IN_ORIGINAL | (Min=5.000000,Max=15.000000) | 
AWEffects | InjuryFlowEffects | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=50.000000,Max=150.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=-10.000000,Max=10.000000)) | 
AWEffects | InjuryFlowEffects | Name | NOT_IN_ORIGINAL | "SpriteEmitter112" | 
AWEffects | InjuryStartEffects | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
AWEffects | InjuryStartEffects | MaxParticles | NOT_IN_ORIGINAL | 25 | 
AWEffects | InjuryStartEffects | StartLocationOffset | NOT_IN_ORIGINAL | (Z=70.000000) | 
AWEffects | InjuryStartEffects | StartLocationShape | NOT_IN_ORIGINAL | PTLS_Sphere | 
AWEffects | InjuryStartEffects | SphereRadiusRange | NOT_IN_ORIGINAL | (Min=100.000000,Max=150.000000) | 
AWEffects | InjuryStartEffects | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | InjuryStartEffects | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
AWEffects | InjuryStartEffects | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | InjuryStartEffects | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | InjuryStartEffects | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=15.000000)) | 
AWEffects | InjuryStartEffects | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 15.000000 | 
AWEffects | InjuryStartEffects | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | InjuryStartEffects | Texture | VALUE_DIFF | Texture'Zo_Smeg.Special_Brushes.zo_corona2' | Texture'Engine.S_Emitter'
AWEffects | InjuryStartEffects | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | InjuryStartEffects | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | InjuryStartEffects | LifetimeRange | NOT_IN_ORIGINAL | (Min=3.000000,Max=5.000000) | 
AWEffects | InjuryStartEffects | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=-10.000000,Max=10.000000)) | 
AWEffects | InjuryStartEffects | GetVelocityDirectionFrom | NOT_IN_ORIGINAL | PTVD_AddRadial | 
AWEffects | InjuryStartEffects | Name | NOT_IN_ORIGINAL | "SpriteEmitter54" | 
AWEffects | LimbBlood | Acceleration | NOT_IN_ORIGINAL | (Z=-300.000000) | 
AWEffects | LimbBlood | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | LimbBlood | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
AWEffects | LimbBlood | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | LimbBlood | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | LimbBlood | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=4.000000,Max=7.000000)) | 
AWEffects | LimbBlood | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 60.000000 | 
AWEffects | LimbBlood | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
AWEffects | LimbBlood | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodchunks1' | Texture'Engine.S_Emitter'
AWEffects | LimbBlood | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | LimbBlood | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | LimbBlood | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
AWEffects | LimbBlood | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=1.500000) | 
AWEffects | LimbBlood | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-30.000000,Max=30.000000)) | 
AWEffects | LimbBlood | Name | NOT_IN_ORIGINAL | "SpriteEmitter126" | 
AWEffects | MacheteWake | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
AWEffects | MacheteWake | ProjectionNormal | NOT_IN_ORIGINAL | (Y=0.300000) | 
AWEffects | MacheteWake | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | MacheteWake | MaxParticles | NOT_IN_ORIGINAL | 4 | 
AWEffects | MacheteWake | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | MacheteWake | SpinCCWorCW | NOT_IN_ORIGINAL | (X=1.000000) | 
AWEffects | MacheteWake | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=1.500000)) | 
AWEffects | MacheteWake | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=20.000000),Y=(Min=20.000000,Max=20.000000)) | 
AWEffects | MacheteWake | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | MacheteWake | Texture | VALUE_DIFF | Texture'circleswish' | Texture'Engine.S_Emitter'
AWEffects | MacheteWake | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | MacheteWake | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | MacheteWake | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.800000,Max=0.800000) | 
AWEffects | MacheteWake | Name | NOT_IN_ORIGINAL | "SpriteEmitter115" | 
AWEffects | MacheteWake | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
AWEffects | ScytheWake | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
AWEffects | ScytheWake | ProjectionNormal | NOT_IN_ORIGINAL | (Y=0.300000) | 
AWEffects | ScytheWake | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | ScytheWake | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | ScytheWake | MaxParticles | NOT_IN_ORIGINAL | 5 | 
AWEffects | ScytheWake | SpinCCWorCW | NOT_IN_ORIGINAL | (X=1.000000) | 
AWEffects | ScytheWake | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=1.500000)) | 
AWEffects | ScytheWake | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=60.000000,Max=60.000000),Y=(Min=60.000000,Max=60.000000)) | 
AWEffects | ScytheWake | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | ScytheWake | Texture | VALUE_DIFF | Texture'circleswish' | Texture'Engine.S_Emitter'
AWEffects | ScytheWake | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | ScytheWake | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | ScytheWake | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.800000,Max=0.800000) | 
AWEffects | ScytheWake | Name | NOT_IN_ORIGINAL | "SpriteEmitter118" | 
AWEffects | ScytheWake | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
AWEffects | SideSprayBlood | LocationShapeExtend | NOT_IN_ORIGINAL | PTLSE_Line | 
AWEffects | SideSprayBlood | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
AWEffects | SideSprayBlood | MaxParticles | NOT_IN_ORIGINAL | 4 | 
AWEffects | SideSprayBlood | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
AWEffects | SideSprayBlood | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | SideSprayBlood | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=4.000000,Max=7.000000)) | 
AWEffects | SideSprayBlood | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 30.000000 | 
AWEffects | SideSprayBlood | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
AWEffects | SideSprayBlood | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodchunks1' | Texture'Engine.S_Emitter'
AWEffects | SideSprayBlood | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | SideSprayBlood | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | SideSprayBlood | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | SideSprayBlood | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.600000,Max=0.800000) | 
AWEffects | SideSprayBlood | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=100.000000,Max=500.000000)) | 
AWEffects | SideSprayBlood | Name | NOT_IN_ORIGINAL | "SpriteEmitter10" | 
AWEffects | SideSprayBlood | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | SideSprayBlood | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | SideSprayBlood | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | SideSprayBlood | Acceleration | NOT_IN_ORIGINAL | (Z=-300.000000) | 
AWEffects | SledgeWake | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
AWEffects | SledgeWake | ProjectionNormal | NOT_IN_ORIGINAL | (X=0.300000,Y=1.000000,Z=0.000000) | 
AWEffects | SledgeWake | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | SledgeWake | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | SledgeWake | MaxParticles | NOT_IN_ORIGINAL | 5 | 
AWEffects | SledgeWake | SpinCCWorCW | NOT_IN_ORIGINAL | (X=1.000000) | 
AWEffects | SledgeWake | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=1.500000)) | 
AWEffects | SledgeWake | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=40.000000,Max=40.000000),Y=(Min=40.000000,Max=40.000000)) | 
AWEffects | SledgeWake | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | SledgeWake | Texture | VALUE_DIFF | Texture'circleswish' | Texture'Engine.S_Emitter'
AWEffects | SledgeWake | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | SledgeWake | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | SledgeWake | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.800000,Max=0.800000) | 
AWEffects | SledgeWake | Name | NOT_IN_ORIGINAL | "SpriteEmitter22" | 
AWEffects | SledgeWake | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
AWEffects | SmokeHitPuffSledge | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | SmokeHitPuffSledge | MaxParticles | NOT_IN_ORIGINAL | 6 | 
AWEffects | SmokeHitPuffSledge | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | SmokeHitPuffSledge | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
AWEffects | SmokeHitPuffSledge | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | SmokeHitPuffSledge | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | SmokeHitPuffSledge | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=25.000000,Max=40.000000)) | 
AWEffects | SmokeHitPuffSledge | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
AWEffects | SmokeHitPuffSledge | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | SmokeHitPuffSledge | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
AWEffects | SmokeHitPuffSledge | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | SmokeHitPuffSledge | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | SmokeHitPuffSledge | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | SmokeHitPuffSledge | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.500000) | 
AWEffects | SmokeHitPuffSledge | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-40.000000,Max=40.000000),Y=(Min=-40.000000,Max=40.000000),Z=(Min=-20.000000,Max=20.000000)) | 
AWEffects | SmokeHitPuffSledge | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
AWEffects | SmokeHitPuffSledge | Name | NOT_IN_ORIGINAL | "SpriteEmitter75" | 
AWEffects | StraightHandFire | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
AWEffects | StraightHandFire | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | StraightHandFire | MaxParticles | NOT_IN_ORIGINAL | 10 | 
AWEffects | StraightHandFire | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-10.000000,Max=10.000000)) | 
AWEffects | StraightHandFire | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | StraightHandFire | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
AWEffects | StraightHandFire | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | StraightHandFire | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=30.000000,Max=50.000000)) | 
AWEffects | StraightHandFire | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | StraightHandFire | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup3' | Texture'Engine.S_Emitter'
AWEffects | StraightHandFire | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | StraightHandFire | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | StraightHandFire | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | StraightHandFire | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.600000) | 
AWEffects | StraightHandFire | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000),Z=(Min=200.000000,Max=300.000000)) | 
AWEffects | StraightHandFire | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter38" | 
AWEffects | TorsoGutsCurl | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'awpeoplestatic.Limbs.Gutling2' | 
AWEffects | TorsoGutsCurl | Acceleration | NOT_IN_ORIGINAL | (Z=-800.000000) | 
AWEffects | TorsoGutsCurl | UseCollision | NOT_IN_ORIGINAL | True | 
AWEffects | TorsoGutsCurl | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.400000,Max=0.400000),Y=(Min=0.400000,Max=0.400000),Z=(Min=0.400000,Max=0.400000)) | 
AWEffects | TorsoGutsCurl | MaxParticles | NOT_IN_ORIGINAL | 2 | 
AWEffects | TorsoGutsCurl | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000)) | 
AWEffects | TorsoGutsCurl | UseRotationFrom | NOT_IN_ORIGINAL | PTRS_Actor | 
AWEffects | TorsoGutsCurl | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | TorsoGutsCurl | SpinCCWorCW | NOT_IN_ORIGINAL | (Y=0.000000,Z=0.000000) | 
AWEffects | TorsoGutsCurl | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | TorsoGutsCurl | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | TorsoGutsCurl | DampRotation | NOT_IN_ORIGINAL | True | 
AWEffects | TorsoGutsCurl | RotationDampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.400000,Max=0.500000)) | 
AWEffects | TorsoGutsCurl | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | TorsoGutsCurl | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=2.500000),Y=(Min=1.500000,Max=2.500000)) | 
AWEffects | TorsoGutsCurl | UniformSize | NOT_IN_ORIGINAL | True | 
AWEffects | TorsoGutsCurl | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
AWEffects | TorsoGutsCurl | LifetimeRange | NOT_IN_ORIGINAL | (Min=10.000000,Max=20.000000) | 
AWEffects | TorsoGutsCurl | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-60.000000,Max=-150.000000),Y=(Min=-40.000000,Max=40.000000),Z=(Min=40.000000,Max=-40.000000)) | 
AWEffects | TorsoGutsCurl | Name | NOT_IN_ORIGINAL | "MeshEmitter14" | 
AWEffects | TorsoGutsCurl | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
AWEffects | TorsoGutsSnake | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'awpeoplestatic.Limbs.Gutling' | 
AWEffects | TorsoGutsSnake | Acceleration | NOT_IN_ORIGINAL | (Z=-800.000000) | 
AWEffects | TorsoGutsSnake | UseCollision | NOT_IN_ORIGINAL | True | 
AWEffects | TorsoGutsSnake | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.400000,Max=0.400000),Y=(Min=0.400000,Max=0.400000),Z=(Min=0.400000,Max=0.400000)) | 
AWEffects | TorsoGutsSnake | MaxParticles | NOT_IN_ORIGINAL | 3 | 
AWEffects | TorsoGutsSnake | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000)) | 
AWEffects | TorsoGutsSnake | UseRotationFrom | NOT_IN_ORIGINAL | PTRS_Actor | 
AWEffects | TorsoGutsSnake | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | TorsoGutsSnake | SpinCCWorCW | NOT_IN_ORIGINAL | (Y=0.000000,Z=0.000000) | 
AWEffects | TorsoGutsSnake | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | TorsoGutsSnake | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | TorsoGutsSnake | DampRotation | NOT_IN_ORIGINAL | True | 
AWEffects | TorsoGutsSnake | RotationDampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.400000,Max=0.500000)) | 
AWEffects | TorsoGutsSnake | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | TorsoGutsSnake | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=2.500000),Y=(Min=1.500000,Max=2.500000)) | 
AWEffects | TorsoGutsSnake | UniformSize | NOT_IN_ORIGINAL | True | 
AWEffects | TorsoGutsSnake | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
AWEffects | TorsoGutsSnake | LifetimeRange | NOT_IN_ORIGINAL | (Min=10.000000,Max=20.000000) | 
AWEffects | TorsoGutsSnake | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-60.000000,Max=-150.000000),Y=(Min=-40.000000,Max=40.000000),Z=(Min=40.000000,Max=-40.000000)) | 
AWEffects | TorsoGutsSnake | Name | NOT_IN_ORIGINAL | "MeshEmitter2" | 
AWEffects | TorsoGutsSnake | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
AWEffects | VomitTrail | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'Timb_mesh.fooo.nasty_deli2_timb' | 
AWEffects | VomitTrail | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
AWEffects | VomitTrail | MaxParticles | NOT_IN_ORIGINAL | 3 | 
AWEffects | VomitTrail | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | VomitTrail | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000),Y=(Max=0.300000),Z=(Max=0.300000)) | 
AWEffects | VomitTrail | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000),Y=(Max=1.000000),Z=(Max=1.000000)) | 
AWEffects | VomitTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.100000,Max=0.300000),Y=(Min=0.100000,Max=0.300000),Z=(Min=0.400000,Max=0.600000)) | 
AWEffects | VomitTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
AWEffects | VomitTrail | Name | NOT_IN_ORIGINAL | "MeshEmitter7" | 
AWEffects | VomitTrail | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-5.000000,Max=5.000000)) | 
AWEffects | VomitTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | VomitTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
AWEffects | VomitTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodimpacts' | Texture'Engine.S_Emitter'
AWEffects | VomitTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | VomitTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | VomitTrail | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | VomitTrail | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-60.000000,Max=60.000000),Y=(Min=-60.000000,Max=60.000000),Z=(Min=-60.000000,Max=60.000000)) | 
AWEffects | VomitTrail | Acceleration | NOT_IN_ORIGINAL | (Z=-200.000000) | 
AWEffects | WoodPieces | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Right | 
AWEffects | WoodPieces | Acceleration | NOT_IN_ORIGINAL | (Z=-800.000000) | 
AWEffects | WoodPieces | UseCollision | NOT_IN_ORIGINAL | True | 
AWEffects | WoodPieces | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.900000,Max=0.900000),Y=(Min=0.900000,Max=0.900000),Z=(Min=0.400000,Max=0.400000)) | 
AWEffects | WoodPieces | FadeOutStartTime | NOT_IN_ORIGINAL | 1.000000 | 
AWEffects | WoodPieces | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | WoodPieces | MaxParticles | NOT_IN_ORIGINAL | 8 | 
AWEffects | WoodPieces | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000),Z=(Min=-25.000000,Max=25.000000)) | 
AWEffects | WoodPieces | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | WoodPieces | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
AWEffects | WoodPieces | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | WoodPieces | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | WoodPieces | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=80.000000,Max=90.000000)) | 
AWEffects | WoodPieces | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
AWEffects | WoodPieces | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | WoodPieces | Texture | VALUE_DIFF | Texture'nathans.Skins.wispsmoke' | Texture'Engine.S_Emitter'
AWEffects | WoodPieces | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
AWEffects | WoodPieces | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | WoodPieces | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
AWEffects | WoodPieces | LifetimeRange | NOT_IN_ORIGINAL | (Min=5.000000,Max=3.000000) | 
AWEffects | WoodPieces | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-30.000000,Max=10.000000)) | 
AWEffects | WoodPieces | Name | NOT_IN_ORIGINAL | "SpriteEmitter110" | 
AWEffects | WoodPieces | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | WoodPieces | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | ZDissolvePuddle | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
AWEffects | ZDissolvePuddle | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | ZDissolvePuddle | FadeOutStartTime | NOT_IN_ORIGINAL | 2.000000 | 
AWEffects | ZDissolvePuddle | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | ZDissolvePuddle | FadeInEndTime | NOT_IN_ORIGINAL | 1.000000 | 
AWEffects | ZDissolvePuddle | FadeIn | NOT_IN_ORIGINAL | True | 
AWEffects | ZDissolvePuddle | MaxParticles | NOT_IN_ORIGINAL | 8 | 
AWEffects | ZDissolvePuddle | StartLocationOffset | NOT_IN_ORIGINAL | (Z=5.000000) | 
AWEffects | ZDissolvePuddle | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000),Y=(Max=1.000000),Z=(Max=1.000000)) | 
AWEffects | ZDissolvePuddle | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=1.000000)) | 
AWEffects | ZDissolvePuddle | UniformSize | NOT_IN_ORIGINAL | True | 
AWEffects | ZDissolvePuddle | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | ZDissolvePuddle | Texture | VALUE_DIFF | Texture'nathans.Skins.Bubble' | Texture'Engine.S_Emitter'
AWEffects | ZDissolvePuddle | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | ZDissolvePuddle | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | ZDissolvePuddle | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
AWEffects | ZDissolvePuddle | SecondsBeforeInactive | NOT_IN_ORIGINAL | 5.000000 | 
AWEffects | ZDissolvePuddle | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
AWEffects | ZDissolvePuddle | Name | NOT_IN_ORIGINAL | "SpriteEmitter86" | 
AWEffects | ZDissolvePuddle | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000)) | 
AWEffects | ZDissolvePuddle | StartVelocityRange | NOT_IN_ORIGINAL | (Z=(Min=20.000000,Max=40.000000)) | 
AWEffects | ZDissolvePuddle | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=0.300000,Max=1.000000)) | 
AWEffects | ZFloatMove | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
AWEffects | ZFloatMove | Acceleration | NOT_IN_ORIGINAL | (Z=-100.000000) | 
AWEffects | ZFloatMove | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatMove | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatMove | MaxParticles | NOT_IN_ORIGINAL | 20 | 
AWEffects | ZFloatMove | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-8.000000,Max=8.000000),Y=(Min=-8.000000,Max=8.000000),Z=(Min=-10.000000)) | 
AWEffects | ZFloatMove | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | ZFloatMove | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | ZFloatMove | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatMove | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=15.000000,Max=20.000000)) | 
AWEffects | ZFloatMove | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | ZFloatMove | Texture | VALUE_DIFF | Texture'nathans.Skins.blast1' | Texture'Engine.S_Emitter'
AWEffects | ZFloatMove | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWEffects | ZFloatMove | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWEffects | ZFloatMove | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatMove | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.600000) | 
AWEffects | ZFloatMove | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-2.000000,Max=-1.000000)) | 
AWEffects | ZFloatMove | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Max=1.000000)) | 
AWEffects | ZFloatMove | Name | NOT_IN_ORIGINAL | "SpriteEmitter130" | 
AWEffects | ZFloatMove | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatMove | UniformSize | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatMove | FadeOutStartTime | NOT_IN_ORIGINAL | 0.600000 | 
AWEffects | ZFloatMove | FadeInEndTime | NOT_IN_ORIGINAL | 0.300000 | 
AWEffects | ZFloatMove | FadeIn | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatMove | StartLocationOffset | NOT_IN_ORIGINAL | (Z=-3.000000) | 
AWEffects | ZFloatZap | BeamDistanceRange | NOT_IN_ORIGINAL | (Min=120.000000,Max=120.000000) | 
AWEffects | ZFloatZap | LowFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=-1.000000,Max=1.000000)) | 
AWEffects | ZFloatZap | LowFrequencyPoints | NOT_IN_ORIGINAL | 5 | 
AWEffects | ZFloatZap | HighFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=1.000000,Max=3.000000)) | 
AWEffects | ZFloatZap | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatZap | ColorScaleRepeats | NOT_IN_ORIGINAL | 1.000000 | 
AWEffects | ZFloatZap | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatZap | MaxParticles | NOT_IN_ORIGINAL | 8 | 
AWEffects | ZFloatZap | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatZap | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=15.000000,Max=20.000000)) | 
AWEffects | ZFloatZap | Texture | VALUE_DIFF | Texture'nathans.Skins.blast1' | Texture'Engine.S_Emitter'
AWEffects | ZFloatZap | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.600000) | 
AWEffects | ZFloatZap | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=250.000000,Max=300.000000),Y=(Min=300.000000,Max=300.000000),Z=(Min=100.000000,Max=100.000000)) | 
AWEffects | ZFloatZap | Name | NOT_IN_ORIGINAL | "SpriteEmitter40" | 
AWEffects | ZFloatZap | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-5.000000,Max=5.000000)) | 
AWEffects | ZFloatZap | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatZap | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | ZFloatZap | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWEffects | ZFloatZapMini | BeamDistanceRange | NOT_IN_ORIGINAL | (Min=120.000000,Max=120.000000) | 
AWEffects | ZFloatZapMini | LowFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=-1.000000,Max=1.000000)) | 
AWEffects | ZFloatZapMini | LowFrequencyPoints | NOT_IN_ORIGINAL | 5 | 
AWEffects | ZFloatZapMini | HighFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=1.000000,Max=3.000000)) | 
AWEffects | ZFloatZapMini | UseColorScale | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatZapMini | ColorScaleRepeats | NOT_IN_ORIGINAL | 1.000000 | 
AWEffects | ZFloatZapMini | FadeOut | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatZapMini | MaxParticles | NOT_IN_ORIGINAL | 8 | 
AWEffects | ZFloatZapMini | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatZapMini | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=15.000000,Max=20.000000)) | 
AWEffects | ZFloatZapMini | Texture | VALUE_DIFF | Texture'nathans.Skins.blast1' | Texture'Engine.S_Emitter'
AWEffects | ZFloatZapMini | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.600000) | 
AWEffects | ZFloatZapMini | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=250.000000,Max=300.000000),Y=(Min=300.000000,Max=300.000000),Z=(Min=100.000000,Max=100.000000)) | 
AWEffects | ZFloatZapMini | Name | NOT_IN_ORIGINAL | "SpriteEmitter131" | 
AWEffects | ZFloatZapMini | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-5.000000,Max=5.000000)) | 
AWEffects | ZFloatZapMini | SpinParticles | NOT_IN_ORIGINAL | True | 
AWEffects | ZFloatZapMini | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWEffects | ZFloatZapMini | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWInventory | BossMilkProjectile | RotationRate | NOT_IN_ORIGINAL | (Pitch=0,Yaw=0,Roll=0) | 
AWInventory | GaryHeadBurnProjectile | Acceleration | NOT_IN_ORIGINAL | (Z=0.000000) | 
AWInventory | GaryHeadWeapon | ShakeOffsetTime | VALUE_DIFF | 0.000000 | 2.000000
AWInventory | GaryHeadWeapon | ShakeRotMag | NOT_IN_ORIGINAL | (X=0.000000,Y=0.000000,Z=0.000000) | 
AWInventory | GaryHeadWeapon | ShakeRotRate | NOT_IN_ORIGINAL | (X=0.000000,Y=0.000000,Z=0.000000) | 
AWInventory | GaryHeadWeapon | ShakeOffsetMag | NOT_IN_ORIGINAL | (X=0.000000,Y=0.000000,Z=0.000000) | 
AWInventory | GaryHeadWeapon | ShakeOffsetRate | NOT_IN_ORIGINAL | (X=0.000000,Y=0.000000,Z=0.000000) | 
AWInventory | MacheteWeapon | ShakeOffsetTime | VALUE_DIFF | 6.000000 | 2.000000
AWInventory | MacheteWeapon | FireOffset | VALUE_DIFF | (X=0.000000,Z=0.000000) | (Y=-1.000000)
AWInventory | MacheteWeapon | PlayerViewOffset | VALUE_DIFF | (X=3.0000,Y=0.000000,Z=-8.2000) | (X=3.000000,Z=-8.200000)
AWInventory | ScytheWeapon | ShakeOffsetTime | VALUE_DIFF | 6.000000 | 2.000000
AWInventory | ScytheWeapon | FireOffset | VALUE_DIFF | (X=0.000000,Z=0.000000) | (Y=-1.000000)
AWInventory | ScytheWeapon | PlayerViewOffset | VALUE_DIFF | (X=2,Y=0,Z=-8) | (X=2.000000,Z=-8.000000)
AWInventory | SledgeWeapon | ShakeOffsetTime | VALUE_DIFF | 6.000000 | 2.000000
AWInventory | SledgeWeapon | FireOffset | VALUE_DIFF | (X=0.000000,Z=0.000000) | (Y=-1.000000)
AWInventory | SledgeWeapon | PlayerViewOffset | VALUE_DIFF | (X=5,Y=0,Z=-10) | (X=5.000000,Z=-10.000000)
AWPStuff | AWPGrenadeLauncherPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Max=10.000000) | (Min=0.000000,Max=0.000000)
AWPStuff | AWPGrenadeLauncherWeapon | CatRocketClass | NOT_IN_ORIGINAL | Class'CatRocketGrenade' | 
AWPStuff | BaseballBatWeapon | Mesh | VALUE_DIFF | Mesh'AW7_EDWeapons.ED_BaseballBat_NEW' | SkeletalMesh'AW7_EDWeapons.ED_BaseballBat_NEW'
AWPStuff | CatLauncherWeapon | FireOffset | VALUE_DIFF | (Y=0.000000) | (X=60.000000)
AWPStuff | ChainsawPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=5.000000,Max=10.000000) | (Min=0.000000,Max=0.000000)
AWPStuff | ChainsawWeapon | AltBloodSkins[0] | NOT_IN_ORIGINAL | Texture'xPatchExtraTex.AWPChainsaw_Bloody1' | 
AWPStuff | ChainsawWeapon | AltBloodSkins[1] | NOT_IN_ORIGINAL | Texture'xPatchExtraTex.AWPChainsaw_Bloody2' | 
AWPStuff | ChainsawWeapon | AltBloodSkins[2] | NOT_IN_ORIGINAL | Texture'xPatchExtraTex.AWPChainsaw_Bloody3' | 
AWPStuff | DustersAttachment | Mesh | VALUE_DIFF | Mesh'ED_Weapons.Dusters3rdMesh' | SkeletalMesh'ED_Weapons.Dusters3rdMesh'
AWPStuff | DustersAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
AWPStuff | DustersSecondAttachment | Mesh | VALUE_DIFF | Mesh'ED_Weapons.Dusters3rdMesh' | SkeletalMesh'ED_Weapons.Dusters3rdMesh'
AWPStuff | FlamePickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=10.000000,Max=80.000000) | (Min=0.000000,Max=0.000000)
AWPStuff | FlameProjectile | DrawType | NOT_IN_ORIGINAL | DT_None | 
AWPStuff | FlameProjectileFire | Acceleration | NOT_IN_ORIGINAL | (Z=-100.000000) | 
AWPStuff | FlameProjectileFire | FadeOut | NOT_IN_ORIGINAL | True | 
AWPStuff | FlameProjectileFire | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
AWPStuff | FlameProjectileFire | MaxParticles | NOT_IN_ORIGINAL | 25 | 
AWPStuff | FlameProjectileFire | ResetAfterChange | NOT_IN_ORIGINAL | True | 
AWPStuff | FlameProjectileFire | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-1.000000,Max=1.000000)) | 
AWPStuff | FlameProjectileFire | SpinParticles | NOT_IN_ORIGINAL | True | 
AWPStuff | FlameProjectileFire | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.100000,Max=0.300000)) | 
AWPStuff | FlameProjectileFire | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWPStuff | FlameProjectileFire | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=8.000000,Max=13.000000)) | 
AWPStuff | FlameProjectileFire | UniformSize | NOT_IN_ORIGINAL | True | 
AWPStuff | FlameProjectileFire | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
AWPStuff | FlameProjectileFire | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWPStuff | FlameProjectileFire | Texture | VALUE_DIFF | Texture'nathans.Skins.fireball1' | Texture'Engine.S_Emitter'
AWPStuff | FlameProjectileFire | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWPStuff | FlameProjectileFire | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWPStuff | FlameProjectileFire | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWPStuff | FlameProjectileFire | LifetimeRange | NOT_IN_ORIGINAL | (Min=1,Max=1) | 
AWPStuff | FlameProjectileFire | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=70.000000,Max=100.000000)) | 
AWPStuff | FlameProjectileFire | Name | NOT_IN_ORIGINAL | "SpriteEmitter29" | 
AWPStuff | FlameWeapon | PlayerViewOffset | VALUE_DIFF | (X=0.0000,Y=-8.000000,Z=-10.0000) | (Y=-8.000000,Z=-10.000000)
AWPStuff | FlameWeapon | ShakeOffsetMag | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
AWPStuff | FlameWeapon | ShakeOffsetRate | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
AWPStuff | FlameWeapon | ShakeOffsetTime | VALUE_DIFF | 0 | 2.000000
AWPStuff | FlameWeapon | ShakeRotMag | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
AWPStuff | FlameWeapon | ShakeRotRate | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
AWPStuff | MiniNukeExplosion | MaxParticles | NOT_IN_ORIGINAL | 300 | 
AWPStuff | MiniNukeExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-30.000000,Max=20000.000000)) | 
AWPStuff | MiniNukeExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
AWPStuff | MiniNukeExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.030000)) | 
AWPStuff | MiniNukeExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWPStuff | MiniNukeExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWPStuff | MiniNukeExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1500.000000,Max=2000.000000)) | 
AWPStuff | MiniNukeExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
AWPStuff | MiniNukeExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWPStuff | MiniNukeExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.Fireball1' | Texture'Engine.S_Emitter'
AWPStuff | MiniNukeExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWPStuff | MiniNukeExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWPStuff | MiniNukeExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWPStuff | MiniNukeExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Max=13.000000) | 
AWPStuff | MiniNukeExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (Z=(Min=150.000000,Max=200.000000)) | 
AWPStuff | MiniNukeExplosion | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=0.800000),Y=(Min=0.800000,Max=0.800000),Z=(Min=0.100000,Max=0.200000)) | 
AWPStuff | MiniNukeExplosion | GetVelocityDirectionFrom | NOT_IN_ORIGINAL | PTVD_AddRadial | 
AWPStuff | MiniNukeExplosion | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter16" | 
AWPStuff | MiniNukeExplosion | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
AWPStuff | MiniNukeExplosion | FadeOutStartTime | NOT_IN_ORIGINAL | 0.500000 | 
AWPStuff | MiniNukeExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
AWPStuff | MiniNukeExplosion | FadeInEndTime | NOT_IN_ORIGINAL | 0.500000 | 
AWPStuff | MiniNukeExplosion | FadeIn | NOT_IN_ORIGINAL | True | 
AWPStuff | MiniNukeExplosion | StartLocationShape | NOT_IN_ORIGINAL | PTLS_Sphere | 
AWPStuff | MiniNukeExplosion | SphereRadiusRange | NOT_IN_ORIGINAL | (Max=200.000000) | 
AWPStuff | MiniNukeExplosion | StartVelocityRadialRange | NOT_IN_ORIGINAL | (Min=-150.000000,Max=-150.000000) | 
AWPStuff | MiniNukeExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=60.000000) | 
AWPStuff | MiniNukeExplosion | Disabled | NOT_IN_ORIGINAL | True | 
AWPStuff | MiniNukeExplosion | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
AWPStuff | MiniNukeExplosion | UseCollision | NOT_IN_ORIGINAL | True | 
AWPStuff | MiniNukeExplosion | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.900000),Y=(Min=0.500000,Max=0.900000),Z=(Min=0.500000,Max=0.900000)) | 
AWPStuff | MiniNukeExplosion | LocationShapeExtend | NOT_IN_ORIGINAL | PTLSE_Circle | 
AWPStuff | MiniNukeExplosion | BlowOffMom | VALUE_DIFF | (Z=250000) | (Z=250000.000000)
AWPStuff | NukeTrail | UseColorScale | NOT_IN_ORIGINAL | True | 
AWPStuff | NukeTrail | MaxParticles | NOT_IN_ORIGINAL | 10 | 
AWPStuff | NukeTrail | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
AWPStuff | NukeTrail | SpinParticles | NOT_IN_ORIGINAL | True | 
AWPStuff | NukeTrail | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
AWPStuff | NukeTrail | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWPStuff | NukeTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWPStuff | NukeTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=70.000000,Max=110.000000)) | 
AWPStuff | NukeTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWPStuff | NukeTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
AWPStuff | NukeTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWPStuff | NukeTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWPStuff | NukeTrail | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWPStuff | NukeTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
AWPStuff | NukeTrail | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-15.000000,Max=15.000000)) | 
AWPStuff | NukeTrail | Name | NOT_IN_ORIGINAL | "SpriteEmitter22" | 
AWPStuff | NukeWeapon | Color | NOT_IN_ORIGINAL | (R=32,G=32,B=32) | 
AWPStuff | NukeWeapon | CombineOperation | NOT_IN_ORIGINAL | CO_Subtract | 
AWPStuff | NukeWeapon | Material1 | NOT_IN_ORIGINAL | Texture'WeaponSkins.launcher_timb2' | 
AWPStuff | NukeWeapon | Material2 | NOT_IN_ORIGINAL | ConstantColor'ConstantBlack' | 
AWPStuff | NukeWeapon | Diffuse | NOT_IN_ORIGINAL | Combiner'BlackLauncher' | 
AWPStuff | NukeWeapon | Specular | NOT_IN_ORIGINAL | TexEnvMap'AW7Tex.Cubes.CubeShineMap' | 
AWPStuff | NukeWeapon | SpecularityMask | NOT_IN_ORIGINAL | TexEnvMap'AW7Tex.Cubes.CubeShineMap' | 
AWPStuff | PitchforkAttachmentFP | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
AWPStuff | PitchforkWeapon | ThirdPersonRelativeLocation | VALUE_DIFF | (X=.25,Y=1,Z=4) | (X=0.250000,Y=1.000000,Z=4.000000)
AWPStuff | PitchforkWeapon | ThirdPersonRelativeRotation | VALUE_DIFF | (Pitch=7700,Roll=2400,Yaw=1024) | (Pitch=7700,Yaw=1024,Roll=2400)
AWPStuff | SawnOffPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=1.000000,Max=4.000000) | (Min=0.000000,Max=0.000000)
AWPStuff | SawnOffWeapon | ShakeOffsetMag | VALUE_DIFF | (X=40.0,Y=8.0,Z=8.0) | (X=40.000000,Y=8.000000,Z=8.000000)
AWPStuff | SawnOffWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
AWPStuff | SawnOffWeapon | ShakeOffsetTime | VALUE_DIFF | 3.5 | 2.000000
AWPStuff | SawnOffWeapon | ShakeRotMag | VALUE_DIFF | (X=800.0,Y=100.0,Z=100.0) | (X=800.000000,Y=100.000000,Z=100.000000)
AWPStuff | SawnOffWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
AWPStuff | SawnOffWeapon | MFClass | NOT_IN_ORIGINAL | class'MuzzleFlash_SawnOff' | 
AWPStuff | SawnOffWeapon | MFRelativeLocation | NOT_IN_ORIGINAL | (X=0,Y=0,Z=0) | 
AWPStuff | SawnOffWeapon | MFScale | NOT_IN_ORIGINAL | (Min=0.8,Max=1.3) | 
AWPStuff | SawnOffWeapon | MFSizeRange | NOT_IN_ORIGINAL | (Min=20,Max=25) | 
AWPStuff | SawnOffWeapon | MFLifetime | NOT_IN_ORIGINAL | (Min=0.1,Max=0.1) | 
AWPStuff | SawnOffWeapon | CatRelativeLocation | VALUE_DIFF | (X=0,Y=-4.5,Z=16) | (Y=-4.500000,Z=16.000000)
AWPStuff | SawnOffWeapon | CatRelativeRotation | VALUE_DIFF | (Pitch=16384,Yaw=0,Roll=-16384) | (Pitch=16384,Roll=-16384)
AWPStuff | TeamRocketizer | Skins[0] | VALUE_DIFF | ConstantColor'ConstantBlack' | ConstantColor'AWPStuff.ConstantBlack'
AWPStuffToo | AW7PropExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-80.000000,Max=80.000000),Y=(Min=-80.000000,Max=80.000000),Z=(Min=-80.000000,Max=80.000000)) | 
AWPStuffToo | AW7PropExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
AWPStuffToo | AW7PropExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
AWPStuffToo | AW7PropExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWPStuffToo | AW7PropExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWPStuffToo | AW7PropExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=1.000000),Y=(Min=10.000000,Max=30.000000)) | 
AWPStuffToo | AW7PropExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 200.000000 | 
AWPStuffToo | AW7PropExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
AWPStuffToo | AW7PropExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.softwhitedot' | Texture'Engine.S_Emitter'
AWPStuffToo | AW7PropExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWPStuffToo | AW7PropExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWPStuffToo | AW7PropExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWPStuffToo | AW7PropExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
AWPStuffToo | AW7PropExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-300.000000,Max=300.000000),Y=(Min=-300.000000,Max=300.000000),Z=(Min=-100.000000,Max=100.000000)) | 
AWPStuffToo | AW7PropExplosion | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=1.500000),Y=(Min=1.500000,Max=1.500000),Z=(Min=1.500000,Max=1.500000)) | 
AWPStuffToo | AW7PropExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter153" | 
AWPStuffToo | AW7PropExplosion | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
AWPStuffToo | AW7PropExplosion | FadeOutStartTime | NOT_IN_ORIGINAL | 0.500000 | 
AWPStuffToo | AW7PropExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
AWPStuffToo | AW7PropExplosion | FadeInEndTime | NOT_IN_ORIGINAL | 0.500000 | 
AWPStuffToo | AW7PropExplosion | FadeIn | NOT_IN_ORIGINAL | True | 
AWPStuffToo | AW7PropExplosion | MaxParticles | NOT_IN_ORIGINAL | 20 | 
AWPStuffToo | AW7PropExplosion | StartLocationShape | NOT_IN_ORIGINAL | PTLS_Sphere | 
AWPStuffToo | AW7PropExplosion | SphereRadiusRange | NOT_IN_ORIGINAL | (Min=100.000000,Max=300.000000) | 
AWPStuffToo | AW7PropExplosion | StartVelocityRadialRange | NOT_IN_ORIGINAL | (Min=900.000000,Max=1000.000000) | 
AWPStuffToo | AW7PropExplosion | GetVelocityDirectionFrom | NOT_IN_ORIGINAL | PTVD_AddRadial | 
AWPStuffToo | ChainsawSmoke | MaxParticles | NOT_IN_ORIGINAL | 20 | 
AWPStuffToo | ChainsawSmoke | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
AWPStuffToo | ChainsawSmoke | SpinParticles | NOT_IN_ORIGINAL | True | 
AWPStuffToo | ChainsawSmoke | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
AWPStuffToo | ChainsawSmoke | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWPStuffToo | ChainsawSmoke | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWPStuffToo | ChainsawSmoke | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=70.000000,Max=110.000000)) | 
AWPStuffToo | ChainsawSmoke | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWPStuffToo | ChainsawSmoke | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
AWPStuffToo | ChainsawSmoke | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWPStuffToo | ChainsawSmoke | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWPStuffToo | ChainsawSmoke | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWPStuffToo | ChainsawSmoke | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
AWPStuffToo | ChainsawSmoke | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-15.000000,Max=15.000000)) | 
AWPStuffToo | ChainsawSmoke | Name | NOT_IN_ORIGINAL | "ChainsawSmokeEmitter" | 
AWPStuffToo | EDPistolPuff | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
AWPStuffToo | EDPistolPuff | MaxParticles | NOT_IN_ORIGINAL | 2 | 
AWPStuffToo | EDPistolPuff | SpinParticles | NOT_IN_ORIGINAL | True | 
AWPStuffToo | EDPistolPuff | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
AWPStuffToo | EDPistolPuff | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWPStuffToo | EDPistolPuff | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWPStuffToo | EDPistolPuff | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=12.50000,Max=15.00000)) | 
AWPStuffToo | EDPistolPuff | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
AWPStuffToo | EDPistolPuff | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
AWPStuffToo | EDPistolPuff | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
AWPStuffToo | EDPistolPuff | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWPStuffToo | EDPistolPuff | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWPStuffToo | EDPistolPuff | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWPStuffToo | EDPistolPuff | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.300000,Max=0.500000) | 
AWPStuffToo | EDPistolPuff | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-40.000000,Max=40.000000),Y=(Min=-40.000000,Max=40.000000),Z=(Min=-40.000000,Max=40.000000)) | 
AWPStuffToo | EDPistolPuff | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
AWPStuffToo | EDPistolPuff | Name | NOT_IN_ORIGINAL | "EDPuff00" | 
AWPStuffToo | FlameZippoFireEffects | UseColorScale | NOT_IN_ORIGINAL | True | 
AWPStuffToo | FlameZippoFireEffects | FadeOutStartTime | NOT_IN_ORIGINAL | 0.500000 | 
AWPStuffToo | FlameZippoFireEffects | FadeOut | NOT_IN_ORIGINAL | True | 
AWPStuffToo | FlameZippoFireEffects | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
AWPStuffToo | FlameZippoFireEffects | MaxParticles | NOT_IN_ORIGINAL | 8 | 
AWPStuffToo | FlameZippoFireEffects | SpinParticles | NOT_IN_ORIGINAL | True | 
AWPStuffToo | FlameZippoFireEffects | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.050000)) | 
AWPStuffToo | FlameZippoFireEffects | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWPStuffToo | FlameZippoFireEffects | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=2.000000,Max=2.000000),Y=(Min=2.000000,Max=3.000000)) | 
AWPStuffToo | FlameZippoFireEffects | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 8 | 
AWPStuffToo | FlameZippoFireEffects | RespawnDeadParticles | NOT_IN_ORIGINAL | True | 
AWPStuffToo | FlameZippoFireEffects | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWPStuffToo | FlameZippoFireEffects | Texture | VALUE_DIFF | Texture'nathans.Skins.FireMatch' | Texture'Engine.S_Emitter'
AWPStuffToo | FlameZippoFireEffects | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.800000,Max=0.800000) | 
AWPStuffToo | FlameZippoFireEffects | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=0.000000,Max=0.000000),Y=(Min=0.000000,Max=0.000000)) | 
AWPStuffToo | FlameZippoFireEffects | Name | NOT_IN_ORIGINAL | "SpriteEmitter14" | 
AWPStuffToo | HolyExplosion | MaxParticles | NOT_IN_ORIGINAL | 20 | 
AWPStuffToo | HolyExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
AWPStuffToo | HolyExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
AWPStuffToo | HolyExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=2.000000)) | 
AWPStuffToo | HolyExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWPStuffToo | HolyExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWPStuffToo | HolyExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=35.000000)) | 
AWPStuffToo | HolyExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 300.000000 | 
AWPStuffToo | HolyExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
AWPStuffToo | HolyExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodchunks1' | Texture'Engine.S_Emitter'
AWPStuffToo | HolyExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWPStuffToo | HolyExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWPStuffToo | HolyExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWPStuffToo | HolyExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
AWPStuffToo | HolyExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-300.000000,Max=300.000000),Y=(Min=-300.000000,Max=300.000000),Z=(Max=500.000000)) | 
AWPStuffToo | HolyExplosion | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=1.500000),Y=(Min=1.500000,Max=1.500000),Z=(Min=1.500000,Max=1.500000)) | 
AWPStuffToo | HolyExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter54" | 
AWPStuffToo | HolyExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-600.000000) | 
AWPStuffToo | HolyExplosion | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
AWPStuffToo | HolyExplosion | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
AWPStuffToo | HolyExplosion | UseColorScale | NOT_IN_ORIGINAL | True | 
AWPStuffToo | HolyExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
AWPStuffToo | HolyExplosion | Disabled | NOT_IN_ORIGINAL | True | 
AWPStuffToo | NukeExplosion | MaxParticles | NOT_IN_ORIGINAL | 600 | 
AWPStuffToo | NukeExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-30.000000,Max=20000.000000)) | 
AWPStuffToo | NukeExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
AWPStuffToo | NukeExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.030000)) | 
AWPStuffToo | NukeExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWPStuffToo | NukeExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWPStuffToo | NukeExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1500.000000,Max=2000.000000)) | 
AWPStuffToo | NukeExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
AWPStuffToo | NukeExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWPStuffToo | NukeExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.Fireball1' | Texture'Engine.S_Emitter'
AWPStuffToo | NukeExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWPStuffToo | NukeExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWPStuffToo | NukeExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWPStuffToo | NukeExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Max=13.000000) | 
AWPStuffToo | NukeExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (Z=(Min=150.000000,Max=200.000000)) | 
AWPStuffToo | NukeExplosion | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=0.800000),Y=(Min=0.800000,Max=0.800000),Z=(Min=0.100000,Max=0.200000)) | 
AWPStuffToo | NukeExplosion | GetVelocityDirectionFrom | NOT_IN_ORIGINAL | PTVD_AddRadial | 
AWPStuffToo | NukeExplosion | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter16" | 
AWPStuffToo | NukeExplosion | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
AWPStuffToo | NukeExplosion | FadeOutStartTime | NOT_IN_ORIGINAL | 0.500000 | 
AWPStuffToo | NukeExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
AWPStuffToo | NukeExplosion | FadeInEndTime | NOT_IN_ORIGINAL | 0.500000 | 
AWPStuffToo | NukeExplosion | FadeIn | NOT_IN_ORIGINAL | True | 
AWPStuffToo | NukeExplosion | StartLocationShape | NOT_IN_ORIGINAL | PTLS_Sphere | 
AWPStuffToo | NukeExplosion | SphereRadiusRange | NOT_IN_ORIGINAL | (Max=200.000000) | 
AWPStuffToo | NukeExplosion | StartVelocityRadialRange | NOT_IN_ORIGINAL | (Min=-150.000000,Max=-150.000000) | 
AWPStuffToo | NukeExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=60.000000) | 
AWPStuffToo | NukeExplosion | Disabled | NOT_IN_ORIGINAL | True | 
AWPStuffToo | NukeExplosion | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
AWPStuffToo | NukeExplosion | UseCollision | NOT_IN_ORIGINAL | True | 
AWPStuffToo | NukeExplosion | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.900000),Y=(Min=0.500000,Max=0.900000),Z=(Min=0.500000,Max=0.900000)) | 
AWPStuffToo | NukeExplosion | LocationShapeExtend | NOT_IN_ORIGINAL | PTLSE_Circle | 
AWPStuffToo | NukeTrail | UseColorScale | NOT_IN_ORIGINAL | True | 
AWPStuffToo | NukeTrail | MaxParticles | NOT_IN_ORIGINAL | 20 | 
AWPStuffToo | NukeTrail | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
AWPStuffToo | NukeTrail | SpinParticles | NOT_IN_ORIGINAL | True | 
AWPStuffToo | NukeTrail | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
AWPStuffToo | NukeTrail | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWPStuffToo | NukeTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWPStuffToo | NukeTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=70.000000,Max=110.000000)) | 
AWPStuffToo | NukeTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWPStuffToo | NukeTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
AWPStuffToo | NukeTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
AWPStuffToo | NukeTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWPStuffToo | NukeTrail | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWPStuffToo | NukeTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
AWPStuffToo | NukeTrail | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-15.000000,Max=15.000000)) | 
AWPStuffToo | NukeTrail | Name | NOT_IN_ORIGINAL | "SpriteEmitter22" | 
AWPawns | AWAuthorityFigure | bIsTrained | NOT_IN_ORIGINAL | True | 
AWPawns | AWAuthorityFigure | bAuthorityFigure | NOT_IN_ORIGINAL | True | 
AWPawns | AWBossEye | UseColorScale | NOT_IN_ORIGINAL | True | 
AWPawns | AWBossEye | FadeOutStartTime | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWBossEye | FadeOut | NOT_IN_ORIGINAL | True | 
AWPawns | AWBossEye | FadeInEndTime | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWBossEye | FadeIn | NOT_IN_ORIGINAL | True | 
AWPawns | AWBossEye | MaxParticles | NOT_IN_ORIGINAL | 5 | 
AWPawns | AWBossEye | SpinParticles | NOT_IN_ORIGINAL | True | 
AWPawns | AWBossEye | SpinCCWorCW | NOT_IN_ORIGINAL | (X=1.000000) | 
AWPawns | AWBossEye | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
AWPawns | AWBossEye | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWPawns | AWBossEye | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=10.000000,Max=15.000000)) | 
AWPawns | AWBossEye | UniformSize | NOT_IN_ORIGINAL | True | 
AWPawns | AWBossEye | Texture | VALUE_DIFF | Texture'nathans.Skins.lightning6' | Texture'Engine.S_Emitter'
AWPawns | AWBossEye | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.400000,Max=0.500000) | 
AWPawns | AWBossEye | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-150.000000,Max=150.000000),Y=(Min=-150.000000,Max=150.000000),Z=(Min=-150.000000,Max=150.000000)) | 
AWPawns | AWBossEye | Name | NOT_IN_ORIGINAL | "BeamEmitter6" | 
AWPawns | AWBossEye | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
AWPawns | AWBossEye | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
AWPawns | AWBossEye | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
AWPawns | AWBossEye | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
AWPawns | AWBossEye | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
AWPawns | AWBossEye | LowFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=-1.000000,Max=1.000000)) | 
AWPawns | AWBossEye | LowFrequencyPoints | NOT_IN_ORIGINAL | 2 | 
AWPawns | AWBossEye | HighFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=1.000000,Max=3.000000)) | 
AWPawns | AWBossEye | HighFrequencyPoints | NOT_IN_ORIGINAL | 3 | 
AWPawns | AWBystanders | bInnocent | NOT_IN_ORIGINAL | True | 
AWPawns | AWBystanders | bUsePawnSlider | NOT_IN_ORIGINAL | True | 
AWPawns | AWBystanders | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'Characters.Fem_SS_Shorts' | 
AWPawns | AWBystanders | ControllerClass | NOT_IN_ORIGINAL | Class'AWBystanderController' | 
AWPawns | AWCowBossPawn | AttackRange | VALUE_DIFF | (Min=300.000000,Max=2048.000000) | (Min=0.000000,Max=0.000000)
AWPawns | AWCowheadGaryPawn | HeadClass | NOT_IN_ORIGINAL | Class'AWPawns.AWGaryHeadCow' | 
AWPawns | AWCowheadGaryPawn | HeadSkin | NOT_IN_ORIGINAL | Texture'StuffSkins.Items.CowHead_new' | 
AWPawns | AWCowheadGaryPawn | Twitch | NOT_IN_ORIGINAL | 1.500000 | 
AWPawns | AWCowheadGaryPawn | dialogclass | NOT_IN_ORIGINAL | Class'AWPawns.DialogCowHeadGary' | 
AWPawns | AWCowheadGaryPawn | HealthMax | NOT_IN_ORIGINAL | 150.000000 | 
AWPawns | AWCowheadGaryPawn | ControllerClass | NOT_IN_ORIGINAL | Class'AWPawns.AWCowHeadGaryController' | 
AWPawns | AWCowheadGaryPawn | CharacterType | NOT_IN_ORIGINAL | CHARACTER_Mini | 
AWPawns | AWCowheadGaryRunPawn | HealthMax | NOT_IN_ORIGINAL | 50.000000 | 
AWPawns | AWCowheadGaryRunPawn | ControllerClass | NOT_IN_ORIGINAL | Class'AWPawns.AWCowHeadGaryRunController' | 
AWPawns | AWCowheadGaryRunPawn | CharacterType | NOT_IN_ORIGINAL | CHARACTER_Mini | 
AWPawns | AWCowPawn | FastRotationRate | VALUE_DIFF | (Pitch=4096,Yaw=40000,Roll=3072) | (Pitch=4096,Yaw=20000,Roll=3072)
AWPawns | AWFanatics | ActorID | NOT_IN_ORIGINAL | "Terrorist" | 
AWPawns | AWFanatics | bPants | NOT_IN_ORIGINAL | True | 
AWPawns | AWFanatics | BlockMeleeFreq | NOT_IN_ORIGINAL | 0.600000 | 
AWPawns | AWFanatics | bIsTrained | NOT_IN_ORIGINAL | True | 
AWPawns | AWFanatics | Cajones | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWFanatics | Glaucoma | NOT_IN_ORIGINAL | 0.700000 | 
AWPawns | AWFanatics | PainThreshold | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWFanatics | Rebel | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWFanatics | Stomach | NOT_IN_ORIGINAL | 0.900000 | 
AWPawns | AWFanatics | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.400000 | 
AWPawns | AWFanatics | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
AWPawns | AWFanatics | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWFanatics | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | AWFanatics | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.700000 | 
AWPawns | AWFanatics | TakesShockerDamage | NOT_IN_ORIGINAL | 0.200000 | 
AWPawns | AWFanatics | dialogclass | NOT_IN_ORIGINAL | Class'BasePeople.DialogHabib' | 
AWPawns | AWFanatics | ViolenceRankTolerance | NOT_IN_ORIGINAL | 1 | 
AWPawns | AWFanatics | HealthMax | NOT_IN_ORIGINAL | 80.000000 | 
AWPawns | AWFanatics | Gang | NOT_IN_ORIGINAL | "Fanatics" | 
AWPawns | AWFanatics | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'Characters.Avg_Dude' | 
AWPawns | AWFanatics | ControllerClass | NOT_IN_ORIGINAL | Class'AWPawns.AWBystanderController' | 
AWPawns | AWFanatics | bAllowRandomGuns | NOT_IN_ORIGINAL | True | 
AWPawns | AWGary | ActorID | NOT_IN_ORIGINAL | "Gary" | 
AWPawns | AWGary | DissolveTime | NOT_IN_ORIGINAL | 6.000000 | 
AWPawns | AWGary | DissolveRate | NOT_IN_ORIGINAL | 0.200000 | 
AWPawns | AWGary | MinDissolveSize | NOT_IN_ORIGINAL | 0.300000 | 
AWPawns | AWGary | dissolveclass | NOT_IN_ORIGINAL | Class'AWEffects.ZDissolvePuddle' | 
AWPawns | AWGary | DissolveSound | NOT_IN_ORIGINAL | Sound'LevelSounds.potBoil' | 
AWPawns | AWGary | StumpClass | NOT_IN_ORIGINAL | Class'StumpGary' | 
AWPawns | AWGary | LimbClass | NOT_IN_ORIGINAL | Class'LimbGary' | 
AWPawns | AWGary | TimeTillDissolve | NOT_IN_ORIGINAL | 10.000000 | 
AWPawns | AWGary | AW_SPMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'AWGary_Characters.animMini_AW' | 
AWPawns | AWGary | PeeBody | NOT_IN_ORIGINAL | Class'FX.UrineSmallBodyDrip' | 
AWPawns | AWGary | GasBody | NOT_IN_ORIGINAL | Class'FX.GasSmallBodyDrip' | 
AWPawns | AWGary | HeadClass | NOT_IN_ORIGINAL | Class'AWPawns.AWGaryHead' | 
AWPawns | AWGary | HeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Heads.Pygmy_head' | 
AWPawns | AWGary | HeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'heads.Gary' | 
AWPawns | AWGary | AnimGroupUsed | NOT_IN_ORIGINAL | -1 | 
AWPawns | AWGary | CoreMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'Gary_Characters.animMini' | 
AWPawns | AWGary | Psychic | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWGary | Champ | NOT_IN_ORIGINAL | 0.900000 | 
AWPawns | AWGary | Cajones | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWGary | Temper | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWGary | Glaucoma | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWGary | Twitch | NOT_IN_ORIGINAL | 3.500000 | 
AWPawns | AWGary | PainThreshold | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWGary | Reactivity | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWGary | Confidence | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWGary | Patience | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWGary | WillDodge | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWGary | WillKneel | NOT_IN_ORIGINAL | 0.050000 | 
AWPawns | AWGary | WillUseCover | NOT_IN_ORIGINAL | 0.900000 | 
AWPawns | AWGary | Talkative | NOT_IN_ORIGINAL | 0.200000 | 
AWPawns | AWGary | Stomach | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWGary | VoicePitch | NOT_IN_ORIGINAL | 1.300000 | 
AWPawns | AWGary | TalkWhileFighting | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWGary | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.050000 | 
AWPawns | AWGary | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
AWPawns | AWGary | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.150000 | 
AWPawns | AWGary | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.250000 | 
AWPawns | AWGary | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.250000 | 
AWPawns | AWGary | TakesShockerDamage | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | AWGary | TakesPistolHeadShot | NOT_IN_ORIGINAL | 0.250000 | 
AWPawns | AWGary | TakesMachinegunDamage | NOT_IN_ORIGINAL | 0.300000 | 
AWPawns | AWGary | TalkBeforeFighting | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWGary | WeapChangeDist | NOT_IN_ORIGINAL | 500.000000 | 
AWPawns | AWGary | TwitchFar | NOT_IN_ORIGINAL | 3.500000 | 
AWPawns | AWGary | dialogclass | NOT_IN_ORIGINAL | Class'BasePeople.DialogGary' | 
AWPawns | AWGary | TakesChemDamage | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | AWGary | HealthMax | NOT_IN_ORIGINAL | 250.000000 | 
AWPawns | AWGary | bPlayerIsEnemy | NOT_IN_ORIGINAL | True | 
AWPawns | AWGary | bPersistent | NOT_IN_ORIGINAL | True | 
AWPawns | AWGary | DamageMult | NOT_IN_ORIGINAL | 2.000000 | 
AWPawns | AWGary | bKeepForMovie | NOT_IN_ORIGINAL | True | 
AWPawns | AWGary | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'Gary_Characters.Mini_M_Jacket_Pants' | 
AWPawns | AWGary | CharacterType | NOT_IN_ORIGINAL | CHARACTER_Mini | 
AWPawns | AWGary | ControllerClass | NOT_IN_ORIGINAL | Class'AWPawns.AWBystanderController' | 
AWPawns | AWGary | HEAD_RATIO_OF_FULL_HEIGHT | NOT_IN_ORIGINAL | 0.1 | 
AWPawns | AWGary | PLAnims_Mini | NOT_IN_ORIGINAL | MeshAnimation'Gary_Characters.animMini_PL' | 
AWPawns | AWGary | PLAnims | NOT_IN_ORIGINAL | MeshAnimation'Gary_Characters.animMini_PL' | 
AWPawns | AWGary | PLAnims_Fat | NOT_IN_ORIGINAL | MeshAnimation'Gary_Characters.animMini_PL' | 
AWPawns | AWMilitary | ActorID | NOT_IN_ORIGINAL | "Soldier" | 
AWPawns | AWMilitary | StumpClass | NOT_IN_ORIGINAL | Class'StumpBigGuy' | 
AWPawns | AWMilitary | LimbClass | NOT_IN_ORIGINAL | Class'LimbBigGuy' | 
AWPawns | AWMilitary | TakesDervishDamage | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWMilitary | BlockMeleeFreq | NOT_IN_ORIGINAL | 0.900000 | 
AWPawns | AWMilitary | Psychic | NOT_IN_ORIGINAL | 0.300000 | 
AWPawns | AWMilitary | Champ | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWMilitary | Cajones | NOT_IN_ORIGINAL | 0.700000 | 
AWPawns | AWMilitary | Glaucoma | NOT_IN_ORIGINAL | 0.650000 | 
AWPawns | AWMilitary | Rat | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWMilitary | Compassion | NOT_IN_ORIGINAL | 0.300000 | 
AWPawns | AWMilitary | WarnPeople | NOT_IN_ORIGINAL | 0.300000 | 
AWPawns | AWMilitary | Conscience | NOT_IN_ORIGINAL | 0.300000 | 
AWPawns | AWMilitary | Beg | NOT_IN_ORIGINAL | 0.050000 | 
AWPawns | AWMilitary | PainThreshold | NOT_IN_ORIGINAL | 0.800000 | 
AWPawns | AWMilitary | Reactivity | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWMilitary | Rebel | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWMilitary | WillDodge | NOT_IN_ORIGINAL | 0.200000 | 
AWPawns | AWMilitary | WillUseCover | NOT_IN_ORIGINAL | 0.200000 | 
AWPawns | AWMilitary | Stomach | NOT_IN_ORIGINAL | 0.900000 | 
AWPawns | AWMilitary | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.400000 | 
AWPawns | AWMilitary | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
AWPawns | AWMilitary | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.600000 | 
AWPawns | AWMilitary | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.600000 | 
AWPawns | AWMilitary | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWMilitary | TakesShockerDamage | NOT_IN_ORIGINAL | 0.400000 | 
AWPawns | AWMilitary | Fitness | NOT_IN_ORIGINAL | 0.700000 | 
AWPawns | AWMilitary | dialogclass | NOT_IN_ORIGINAL | Class'BasePeople.DialogMaleMilitary' | 
AWPawns | AWMilitary | TakesChemDamage | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWMilitary | HealthMax | NOT_IN_ORIGINAL | 130.000000 | 
AWPawns | AWMilitary | Gang | NOT_IN_ORIGINAL | "Military" | 
AWPawns | AWMilitary | AttackRange | NOT_IN_ORIGINAL | (Min=256.000000,Max=4096.000000) | 
AWPawns | AWMilitary | ControllerClass | NOT_IN_ORIGINAL | Class'AWPawns.AWMilitaryController' | 
AWPawns | AWMilitary | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'Characters.Big_M_LS_Pants' | 
AWPawns | AWMilitary | bNoChamelBoltons | NOT_IN_ORIGINAL | True | 
AWPawns | AWRWSBryan | ActorID | NOT_IN_ORIGINAL | "Bryan" | 
AWPawns | AWRWSBryan | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Male.MWA__021__AVgMaleBig' | 
AWPawns | AWRWSBryan | HealthMax | NOT_IN_ORIGINAL | 5.000000 | 
AWPawns | AWRWSBryan | ChameleonSkins[2] | NOT_IN_ORIGINAL | "ChameleonSkins2.RWS.MW__206__Avg_M_SS_Shorts" | 
AWPawns | AWRWSMikeJ | ActorID | NOT_IN_ORIGINAL | "MikeJ" | 
AWPawns | AWRWSMikeJ | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Male.MWA__006__AvgMale' | 
AWPawns | AWRWSMikeJ | ChameleonSkins[2] | NOT_IN_ORIGINAL | "ChameleonSkins2.RWS.MW__206__Avg_M_SS_Shorts" | 
AWPawns | AWRWSMikeJ | bNoChamelBoltons | NOT_IN_ORIGINAL | true | 
AWPawns | AWRWSMikeJ | ControllerClass | NOT_IN_ORIGINAL | class'RWSMikeJController' | 
AWPawns | AWRWSStaff | ActorID | NOT_IN_ORIGINAL | "RWSWorker" | 
AWPawns | AWRWSStaff | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins2.RWS.XX__204__Avg_M_SS_Shorts' | 
AWPawns | AWRWSStaff | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Shorts' | 
AWPawns | AWRWSStaff | ChameleonSkins[0] | NOT_IN_ORIGINAL | "ChameleonSkins2.RWS.MW__202__Avg_M_SS_Pants" | 
AWPawns | AWRWSStaff | ChameleonSkins[1] | NOT_IN_ORIGINAL | "ChameleonSkins2.RWS.MW__203__Avg_M_SS_Pants" | 
AWPawns | AWRWSStaff | ChameleonSkins[2] | NOT_IN_ORIGINAL | "ChameleonSkins2.RWS.MW__205__Avg_M_SS_Pants" | 
AWPawns | AWRWSStaff | ChameleonSkins[3] | NOT_IN_ORIGINAL | "End" | 
AWPawns | AWRWSStaff | TakesSledgeDamage | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | AWRWSStaff | TakesMacheteDamage | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | AWRWSStaff | TakesScytheDamage | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | AWRWSStaff | TakesZombieSmashDamage | NOT_IN_ORIGINAL | 0.300000 | 
AWPawns | AWRWSStaff | bLookForZombies | NOT_IN_ORIGINAL | True | 
AWPawns | AWRWSStaff | BlockMeleeFreq | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWRWSStaff | bIsTrained | NOT_IN_ORIGINAL | True | 
AWPawns | AWRWSStaff | Psychic | NOT_IN_ORIGINAL | 0.400000 | 
AWPawns | AWRWSStaff | Cajones | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWRWSStaff | Glaucoma | NOT_IN_ORIGINAL | 0.300000 | 
AWPawns | AWRWSStaff | PainThreshold | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWRWSStaff | Rebel | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWRWSStaff | Stomach | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWRWSStaff | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.250000 | 
AWPawns | AWRWSStaff | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.350000 | 
AWPawns | AWRWSStaff | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.400000 | 
AWPawns | AWRWSStaff | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWRWSStaff | TakesShockerDamage | NOT_IN_ORIGINAL | 0.300000 | 
AWPawns | AWRWSStaff | TakesChemDamage | NOT_IN_ORIGINAL | 0.600000 | 
AWPawns | AWRWSStaff | HealthMax | NOT_IN_ORIGINAL | 200.000000 | 
AWPawns | AWRWSStaff | bPlayerIsFriend | NOT_IN_ORIGINAL | True | 
AWPawns | AWRWSStaff | Gang | NOT_IN_ORIGINAL | "RWSStaff" | 
AWPawns | AWRWSStaff | DamageMult | NOT_IN_ORIGINAL | 2.500000 | 
AWPawns | AWRWSStaff | FriendDamageThreshold | NOT_IN_ORIGINAL | 170.000000 | 
AWPawns | AWRWSStaff | ControllerClass | NOT_IN_ORIGINAL | Class'AWPawns.AWRWSController' | 
AWPawns | AWRWSStaff | bAllowRandomGuns | NOT_IN_ORIGINAL | True | 
AWPawns | AWRWSVince | ActorID | NOT_IN_ORIGINAL | "Vince" | 
AWPawns | AWRWSVince | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Vince' | 
AWPawns | AWRWSVince | HeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'heads.AvgMale' | 
AWPawns | AWRWSVince | WeapChangeDist | NOT_IN_ORIGINAL | 200.000000 | 
AWPawns | AWRWSVince | dialogclass | NOT_IN_ORIGINAL | Class'AWPawns.AWDialogVince' | 
AWPawns | AWRWSVince | bPersistent | NOT_IN_ORIGINAL | True | 
AWPawns | AWRWSVince | bKeepForMovie | NOT_IN_ORIGINAL | True | 
AWPawns | AWRednecks | ActorID | NOT_IN_ORIGINAL | "Redneck" | 
AWPawns | AWRednecks | BlockMeleeFreq | NOT_IN_ORIGINAL | 0.050000 | 
AWPawns | AWRednecks | bDogFriend | NOT_IN_ORIGINAL | True | 
AWPawns | AWRednecks | Cajones | NOT_IN_ORIGINAL | 0.800000 | 
AWPawns | AWRednecks | Glaucoma | NOT_IN_ORIGINAL | 0.800000 | 
AWPawns | AWRednecks | PainThreshold | NOT_IN_ORIGINAL | 0.950000 | 
AWPawns | AWRednecks | Rebel | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWRednecks | Stomach | NOT_IN_ORIGINAL | 0.900000 | 
AWPawns | AWRednecks | Greed | NOT_IN_ORIGINAL | 0.800000 | 
AWPawns | AWRednecks | TalkWhileFighting | NOT_IN_ORIGINAL | 0.300000 | 
AWPawns | AWRednecks | TalkBeforeFighting | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWRednecks | dialogclass | NOT_IN_ORIGINAL | Class'BasePeople.DialogRedneck' | 
AWPawns | AWRednecks | ViolenceRankTolerance | NOT_IN_ORIGINAL | 1 | 
AWPawns | AWRednecks | HealthMax | NOT_IN_ORIGINAL | 100.000000 | 
AWPawns | AWRednecks | Gang | NOT_IN_ORIGINAL | "Rednecks" | 
AWPawns | AWRednecks | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'Characters.Avg_M_SS_Pants' | 
AWPawns | AWRednecks | ControllerClass | NOT_IN_ORIGINAL | Class'AWPawns.AWBystanderController' | 
AWPawns | AWRednecks | bAllowRandomGuns | NOT_IN_ORIGINAL | True | 
AWPawns | AWScaredGary | ActorID | NOT_IN_ORIGINAL | "Gary" | 
AWPawns | AWScaredGary | StumpClass | NOT_IN_ORIGINAL | Class'StumpGary' | 
AWPawns | AWScaredGary | LimbClass | NOT_IN_ORIGINAL | Class'LimbGary' | 
AWPawns | AWScaredGary | AW_SPMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'AWGary_Characters.animMini_AW' | 
AWPawns | AWScaredGary | PeeBody | NOT_IN_ORIGINAL | Class'FX.UrineSmallBodyDrip' | 
AWPawns | AWScaredGary | GasBody | NOT_IN_ORIGINAL | Class'FX.GasSmallBodyDrip' | 
AWPawns | AWScaredGary | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Gary' | 
AWPawns | AWScaredGary | HeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'heads.Gary' | 
AWPawns | AWScaredGary | AnimGroupUsed | NOT_IN_ORIGINAL | -1 | 
AWPawns | AWScaredGary | CoreMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'Gary_Characters.animMini' | 
AWPawns | AWScaredGary | Champ | NOT_IN_ORIGINAL | 0.010000 | 
AWPawns | AWScaredGary | Cajones | NOT_IN_ORIGINAL | 0.010000 | 
AWPawns | AWScaredGary | Temper | NOT_IN_ORIGINAL | 0.010000 | 
AWPawns | AWScaredGary | Glaucoma | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWScaredGary | Twitch | NOT_IN_ORIGINAL | 3.500000 | 
AWPawns | AWScaredGary | PainThreshold | NOT_IN_ORIGINAL | 0.010000 | 
AWPawns | AWScaredGary | Reactivity | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWScaredGary | Confidence | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWScaredGary | Patience | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWScaredGary | WillDodge | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWScaredGary | WillKneel | NOT_IN_ORIGINAL | 0.050000 | 
AWPawns | AWScaredGary | WillUseCover | NOT_IN_ORIGINAL | 0.900000 | 
AWPawns | AWScaredGary | Talkative | NOT_IN_ORIGINAL | 0.200000 | 
AWPawns | AWScaredGary | Stomach | NOT_IN_ORIGINAL | 0.200000 | 
AWPawns | AWScaredGary | TalkWhileFighting | NOT_IN_ORIGINAL | 0.010000 | 
AWPawns | AWScaredGary | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.050000 | 
AWPawns | AWScaredGary | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
AWPawns | AWScaredGary | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.150000 | 
AWPawns | AWScaredGary | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.250000 | 
AWPawns | AWScaredGary | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.250000 | 
AWPawns | AWScaredGary | TakesShockerDamage | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | AWScaredGary | TakesPistolHeadShot | NOT_IN_ORIGINAL | 0.250000 | 
AWPawns | AWScaredGary | TakesMachinegunDamage | NOT_IN_ORIGINAL | 0.300000 | 
AWPawns | AWScaredGary | TalkBeforeFighting | NOT_IN_ORIGINAL | 0.010000 | 
AWPawns | AWScaredGary | TwitchFar | NOT_IN_ORIGINAL | 3.500000 | 
AWPawns | AWScaredGary | dialogclass | NOT_IN_ORIGINAL | Class'AWPawns.DialogScaredGary' | 
AWPawns | AWScaredGary | TakesChemDamage | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | AWScaredGary | HealthMax | NOT_IN_ORIGINAL | 250.000000 | 
AWPawns | AWScaredGary | bPlayerIsEnemy | NOT_IN_ORIGINAL | True | 
AWPawns | AWScaredGary | bPersistent | NOT_IN_ORIGINAL | True | 
AWPawns | AWScaredGary | bKeepForMovie | NOT_IN_ORIGINAL | True | 
AWPawns | AWScaredGary | ControllerClass | NOT_IN_ORIGINAL | Class'AWPawns.AWScaredGaryController' | 
AWPawns | AWScaredGary | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'Gary_Characters.Mini_M_Jacket_Pants' | 
AWPawns | AWScaredGary | CharacterType | NOT_IN_ORIGINAL | CHARACTER_Mini | 
AWPawns | AWScaredGary | HEAD_RATIO_OF_FULL_HEIGHT | NOT_IN_ORIGINAL | 0.1 | 
AWPawns | AWScaredGary | PLAnims_Mini | NOT_IN_ORIGINAL | MeshAnimation'Gary_Characters.animMini_PL' | 
AWPawns | AWScaredGary | PLAnims | NOT_IN_ORIGINAL | MeshAnimation'Gary_Characters.animMini_PL' | 
AWPawns | AWScaredGary | PLAnims_Fat | NOT_IN_ORIGINAL | MeshAnimation'Gary_Characters.animMini_PL' | 
AWPawns | AWSuperFanatics | BlockMeleeFreq | NOT_IN_ORIGINAL | 0.800000 | 
AWPawns | AWSuperFanatics | HeadSkin | NOT_IN_ORIGINAL | Texture'Zo_Tora_Height.Meshes.MFA__019__AvgFanatic_BlackT' | 
AWPawns | AWSuperFanatics | HeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'heads.AvgFanatic' | 
AWPawns | AWSuperFanatics | Glaucoma | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWSuperFanatics | HealthMax | NOT_IN_ORIGINAL | 100.000000 | 
AWPawns | AWSuperFanatics | bAllowRandomGuns | NOT_IN_ORIGINAL | True | 
AWPawns | AWSuperGary | HeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Heads.Zombie_Gary_02' | 
AWPawns | AWSuperGary | Twitch | NOT_IN_ORIGINAL | 1.500000 | 
AWPawns | AWSuperGary | WeapChangeDist | NOT_IN_ORIGINAL | 600.000000 | 
AWPawns | AWSuperGary | HealthMax | NOT_IN_ORIGINAL | 300.000000 | 
AWPawns | AWZombieCharger | ChargeFreq | NOT_IN_ORIGINAL | 0.550000 | 
AWPawns | AWZombieCharger | PreSledgeChargeFreq | NOT_IN_ORIGINAL | 0.800000 | 
AWPawns | AWZombieCharger | ControllerClass | NOT_IN_ORIGINAL | class'AWZombieController' | 
AWPawns | AWZombieCharger | OldHeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Heads.Zombie_head_M02' | 
AWPawns | AWZombieCharger | OldHeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'AW_Heads.AW_Zombie' | 
AWPawns | AWZombieCharger | OldBodyMesh | NOT_IN_ORIGINAL | SkeletalMesh'AWCharacters.Zombie_M_Jacket_Pants' | 
AWPawns | AWZombieCharger | OldBodySkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Skins.Zombie_skin_M02' | 
AWPawns | AWZombieChargerTutorial | HeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Heads.Zombie_head_M02' | 
AWPawns | AWZombieChargerTutorial | HeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'AW_Heads.AW_Zombie' | 
AWPawns | AWZombieChargerTutorial | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'AWCharacters.Zombie_M_Jacket_Pants' | 
AWPawns | AWZombieNoCharge | PreSledgeAttackFreq | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | AWZombieNoCharge | PreSledgeFleeFreq | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWZombieNoCharge | ControllerClass | NOT_IN_ORIGINAL | class'AWZombieController' | 
AWPawns | AWZombieNoCharge | OldHeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Heads.Zombie_head_F07' | 
AWPawns | AWZombieNoCharge | OldHeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'heads.FemSHCropped' | 
AWPawns | AWZombieNoCharge | OldBodyMesh | NOT_IN_ORIGINAL | SkeletalMesh'AWCharacters.Zombie_Fem_LS_Skirt' | 
AWPawns | AWZombieNoCharge | OldBodySkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Skins.Zombie_Skin_F07' | 
AWPawns | AWZombieNoSpit | PreSledgeChargeFreq | NOT_IN_ORIGINAL | 0.300000 | 
AWPawns | AWZombieNoSpit | PreSledgeAttackFreq | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWZombieNoSpit | PreSledgeFleeFreq | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWZombieNoSpit | ControllerClass | NOT_IN_ORIGINAL | class'AWZombieController' | 
AWPawns | AWZombieNoSpit | OldHeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Heads.Zombie_head_F06' | 
AWPawns | AWZombieNoSpit | OldHeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'heads.FemSH' | 
AWPawns | AWZombieNoSpit | OldBodyMesh | NOT_IN_ORIGINAL | SkeletalMesh'AWCharacters.Zombie_Fem_LS_Pants' | 
AWPawns | AWZombieNoSpit | OldBodySkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Skins.Zombie_skin_F06' | 
AWPawns | AWZombieSpitter | VomitFreq | NOT_IN_ORIGINAL | 0.550000 | 
AWPawns | AWZombieSpitter | ControllerClass | NOT_IN_ORIGINAL | class'AWZombieController' | 
AWPawns | AWZombieSpitter | OldHeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Heads.Zombie_head_M01' | 
AWPawns | AWZombieSpitter | OldHeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'AW_Heads.AW_Zombie' | 
AWPawns | AWZombieSpitter | OldBodyMesh | NOT_IN_ORIGINAL | SkeletalMesh'AWCharacters.Zombie_M_Jacket_Pants' | 
AWPawns | AWZombieSpitter | OldBodySkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Skins.Zombie_skin_M01' | 
AWPawns | AWZombieSuperCharger | ChargeFreq | NOT_IN_ORIGINAL | 0.700000 | 
AWPawns | AWZombieSuperCharger | PreSledgeChargeFreq | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AWZombieSuperCharger | ControllerClass | NOT_IN_ORIGINAL | class'AWZombieController' | 
AWPawns | AWZombieSuperCharger | OldHeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Heads.Zombie_head_M05' | 
AWPawns | AWZombieSuperCharger | OldHeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'AW_Heads.AW_Zombie' | 
AWPawns | AWZombieSuperCharger | OldBodyMesh | NOT_IN_ORIGINAL | SkeletalMesh'AWCharacters.Zombie_Dude' | 
AWPawns | AWZombieSuperCharger | OldBodySkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Skins.Zombie_skin_M05' | 
AWPawns | AWZombieSuperSpitter | VomitFreq | NOT_IN_ORIGINAL | 0.700000 | 
AWPawns | AWZombieSuperSpitter | ControllerClass | NOT_IN_ORIGINAL | class'AWZombieController' | 
AWPawns | AWZombieSuperSpitter | OldHeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Heads.Zombie_head_M04' | 
AWPawns | AWZombieSuperSpitter | OldHeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'AW_Heads.AW_Zombie' | 
AWPawns | AWZombieSuperSpitter | OldBodyMesh | NOT_IN_ORIGINAL | SkeletalMesh'AWCharacters.Zombie_M_SS_Pants' | 
AWPawns | AWZombieSuperSpitter | OldBodySkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Skins.Zombie_skin_M04' | 
AWPawns | AWZombieTom | ControllerClass | NOT_IN_ORIGINAL | class'AWZombieController' | 
AWPawns | AWZombieTom | OldHeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Heads.Zombie_head_M03' | 
AWPawns | AWZombieTom | OldHeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'AW_Heads.AW_Zombie' | 
AWPawns | AWZombieTom | OldBodyMesh | NOT_IN_ORIGINAL | SkeletalMesh'AWCharacters.Zombie_M_SS_Pants' | 
AWPawns | AWZombieTom | OldBodySkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Zombie_Skins.Zombie_skin_M03' | 
AWPawns | AnimalProtestors | ActorID | NOT_IN_ORIGINAL | "LAMEProtestor" | 
AWPawns | AnimalProtestors | Psychic | NOT_IN_ORIGINAL | 0.150000 | 
AWPawns | AnimalProtestors | Cajones | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AnimalProtestors | Glaucoma | NOT_IN_ORIGINAL | 0.700000 | 
AWPawns | AnimalProtestors | PainThreshold | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AnimalProtestors | Rebel | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | AnimalProtestors | ViolenceRankTolerance | NOT_IN_ORIGINAL | 1 | 
AWPawns | AnimalProtestors | Gang | NOT_IN_ORIGINAL | "AnimalProtestors" | 
AWPawns | AnimalProtestors | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'Characters.Avg_M_SS_Pants' | 
AWPawns | AnimalProtestors | ControllerClass | NOT_IN_ORIGINAL | Class'AWPawns.AWBystanderController' | 
AWPawns | AnimalProtestors | bAllowRandomGuns | NOT_IN_ORIGINAL | True | 
AWPawns | BattleDamageGary | TakesDervishDamage | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | BattleDamageGary | HeadClass | NOT_IN_ORIGINAL | Class'AWHead' | 
AWPawns | BattleDamageGary | HeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Special.AW_Gary_Battledamage' | 
AWPawns | BattleDamageGary | VoicePitch | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | BattleDamageGary | HealthMax | NOT_IN_ORIGINAL | 300.000000 | 
AWPawns | InvisiGuard | ActorID | NOT_IN_ORIGINAL | "InvisiGuard" | 
AWPawns | InvisiGuard | StumpClass | NOT_IN_ORIGINAL | Class'StumpBigGuy' | 
AWPawns | InvisiGuard | LimbClass | NOT_IN_ORIGINAL | Class'LimbBigGuy' | 
AWPawns | InvisiGuard | BlockMeleeFreq | NOT_IN_ORIGINAL | 0.970000 | 
AWPawns | InvisiGuard | HeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Special.Elite_Guard_Head1' | 
AWPawns | InvisiGuard | HeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'heads.Masked' | 
AWPawns | InvisiGuard | Psychic | NOT_IN_ORIGINAL | 0.400000 | 
AWPawns | InvisiGuard | Champ | NOT_IN_ORIGINAL | 0.700000 | 
AWPawns | InvisiGuard | Cajones | NOT_IN_ORIGINAL | 0.700000 | 
AWPawns | InvisiGuard | Temper | NOT_IN_ORIGINAL | 0.350000 | 
AWPawns | InvisiGuard | Glaucoma | NOT_IN_ORIGINAL | 0.450000 | 
AWPawns | InvisiGuard | Rat | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | InvisiGuard | PainThreshold | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | InvisiGuard | Reactivity | NOT_IN_ORIGINAL | 0.750000 | 
AWPawns | InvisiGuard | Rebel | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | InvisiGuard | WillDodge | NOT_IN_ORIGINAL | 0.400000 | 
AWPawns | InvisiGuard | WillKneel | NOT_IN_ORIGINAL | 0.200000 | 
AWPawns | InvisiGuard | WillUseCover | NOT_IN_ORIGINAL | 0.800000 | 
AWPawns | InvisiGuard | Stomach | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | InvisiGuard | Armor | NOT_IN_ORIGINAL | 100.000000 | 
AWPawns | InvisiGuard | ArmorMax | NOT_IN_ORIGINAL | 100.000000 | 
AWPawns | InvisiGuard | TalkWhileFighting | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | InvisiGuard | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.250000 | 
AWPawns | InvisiGuard | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
AWPawns | InvisiGuard | TakesPistolHeadShot | NOT_IN_ORIGINAL | 0.75 | 
AWPawns | InvisiGuard | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.350000 | 
AWPawns | InvisiGuard | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.400000 | 
AWPawns | InvisiGuard | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | InvisiGuard | TakesShockerDamage | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | InvisiGuard | TalkBeforeFighting | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | InvisiGuard | Fitness | NOT_IN_ORIGINAL | 0.900000 | 
AWPawns | InvisiGuard | dialogclass | NOT_IN_ORIGINAL | Class'BasePeople.DialogMaleMilitary' | 
AWPawns | InvisiGuard | HealthMax | NOT_IN_ORIGINAL | 150.000000 | 
AWPawns | InvisiGuard | Gang | NOT_IN_ORIGINAL | "PublisherGuard" | 
AWPawns | InvisiGuard | AttackRange | NOT_IN_ORIGINAL | (Min=512.000000,Max=4096.000000) | 
AWPawns | InvisiGuard | ControllerClass | NOT_IN_ORIGINAL | Class'AWPawns.AWMilitaryController' | 
AWPawns | InvisiGuard | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'Characters.Big_M_LS_Pants' | 
AWPawns | PastureBoss | ActorID | NOT_IN_ORIGINAL | "CowBoss" | 
AWPawns | PastureBoss | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Fat_M_SS_Pants' | 
AWPawns | PastureBoss | Skins[0] | NOT_IN_ORIGINAL | Texture'AW_Characters.Special.Cow_Control_Boss' | 
AWPawns | PastureBoss | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Male.MMF__024__FatMale' | 
AWPawns | PastureBoss | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.FatMale' | 
AWPawns | PastureBoss | bIsFat | NOT_IN_ORIGINAL | true | 
AWPawns | PastureBoss | bPersistent | NOT_IN_ORIGINAL | true | 
AWPawns | PastureBoss | bKeepForMovie | NOT_IN_ORIGINAL | true | 
AWPawns | PastureBoss | ControllerClass | NOT_IN_ORIGINAL | class'JunkyardController' | 
AWPawns | PastureBoss | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.ShotgunWeapon') | 
AWPawns | PastureBoss | bFriendWithAuthority | NOT_IN_ORIGINAL | true | 
AWPawns | PastureBoss | HealthMax | NOT_IN_ORIGINAL | 200 | 
AWPawns | PastureBoss | PainThreshold | NOT_IN_ORIGINAL | 0.95 | 
AWPawns | PastureBoss | Rebel | NOT_IN_ORIGINAL | 1.0 | 
AWPawns | PastureBoss | Cajones | NOT_IN_ORIGINAL | 1.0 | 
AWPawns | PastureBoss | Stomach | NOT_IN_ORIGINAL | 0.95 | 
AWPawns | PastureBoss | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.1 | 
AWPawns | PastureBoss | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
AWPawns | PastureBoss | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.3 | 
AWPawns | PastureBoss | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.35 | 
AWPawns | PastureBoss | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.35 | 
AWPawns | PastureBoss | TakesShockerDamage | NOT_IN_ORIGINAL | 0.1 | 
AWPawns | PastureBoss | TakesPistolHeadShot | NOT_IN_ORIGINAL | 1.0 | 
AWPawns | PhraudHogslop | ActorID | NOT_IN_ORIGINAL | "Phraud" | 
AWPawns | PhraudHogslop | TakesSledgeDamage | NOT_IN_ORIGINAL | 0.010000 | 
AWPawns | PhraudHogslop | TakesMacheteDamage | NOT_IN_ORIGINAL | 0.010000 | 
AWPawns | PhraudHogslop | TakesScytheDamage | NOT_IN_ORIGINAL | 0.010000 | 
AWPawns | PhraudHogslop | TakesDervishDamage | NOT_IN_ORIGINAL | 0.010000 | 
AWPawns | PhraudHogslop | TakesZombieSmashDamage | NOT_IN_ORIGINAL | 0.010000 | 
AWPawns | PhraudHogslop | BlockMeleeFreq | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | PhraudHogslop | HeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Special.Phred' | 
AWPawns | PhraudHogslop | HeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'AW_Heads.AW_Fraud' | 
AWPawns | PhraudHogslop | Psychic | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | PhraudHogslop | Champ | NOT_IN_ORIGINAL | 0.900000 | 
AWPawns | PhraudHogslop | Cajones | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | PhraudHogslop | Temper | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | PhraudHogslop | Glaucoma | NOT_IN_ORIGINAL | 0.700000 | 
AWPawns | PhraudHogslop | Twitch | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | PhraudHogslop | PainThreshold | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | PhraudHogslop | Reactivity | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | PhraudHogslop | Confidence | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | PhraudHogslop | Rebel | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | PhraudHogslop | Patience | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | PhraudHogslop | WillKneel | NOT_IN_ORIGINAL | 0.050000 | 
AWPawns | PhraudHogslop | WillUseCover | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | PhraudHogslop | Talkative | NOT_IN_ORIGINAL | 0.200000 | 
AWPawns | PhraudHogslop | Stomach | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | PhraudHogslop | TalkWhileFighting | NOT_IN_ORIGINAL | 0.250000 | 
AWPawns | PhraudHogslop | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.010000 | 
AWPawns | PhraudHogslop | TakesRifleHeadShot | NOT_IN_ORIGINAL | 0.2 | 
AWPawns | PhraudHogslop | TakesPistolHeadShot | NOT_IN_ORIGINAL | 0.15 | 
AWPawns | PhraudHogslop | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | PhraudHogslop | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.200000 | 
AWPawns | PhraudHogslop | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.400000 | 
AWPawns | PhraudHogslop | TakesShockerDamage | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | PhraudHogslop | TalkBeforeFighting | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | PhraudHogslop | WeapChangeDist | NOT_IN_ORIGINAL | 500.000000 | 
AWPawns | PhraudHogslop | bAdvancedFiring | NOT_IN_ORIGINAL | True | 
AWPawns | PhraudHogslop | dialogclass | NOT_IN_ORIGINAL | Class'AWPawns.DialogPhraud' | 
AWPawns | PhraudHogslop | TakesChemDamage | NOT_IN_ORIGINAL | 0.300000 | 
AWPawns | PhraudHogslop | HealthMax | NOT_IN_ORIGINAL | 1000.000000 | 
AWPawns | PhraudHogslop | bPlayerIsEnemy | NOT_IN_ORIGINAL | True | 
AWPawns | PhraudHogslop | bPersistent | NOT_IN_ORIGINAL | True | 
AWPawns | PhraudHogslop | bKeepForMovie | NOT_IN_ORIGINAL | True | 
AWPawns | PhraudHogslop | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'Characters.Avg_M_LS_Pants' | 
AWPawns | PhraudHogslop | ControllerClass | NOT_IN_ORIGINAL | Class'AWPawns.AWBystanderController' | 
AWPawns | ProjectileZap | BeamDistanceRange | NOT_IN_ORIGINAL | (Min=120.000000,Max=120.000000) | 
AWPawns | ProjectileZap | DetermineEndPointBy | NOT_IN_ORIGINAL | PTEP_Actor | 
AWPawns | ProjectileZap | LowFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=-1.000000,Max=1.000000)) | 
AWPawns | ProjectileZap | LowFrequencyPoints | NOT_IN_ORIGINAL | 5 | 
AWPawns | ProjectileZap | HighFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=1.000000,Max=3.000000)) | 
AWPawns | ProjectileZap | UseColorScale | NOT_IN_ORIGINAL | True | 
AWPawns | ProjectileZap | ColorScaleRepeats | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | ProjectileZap | FadeOut | NOT_IN_ORIGINAL | True | 
AWPawns | ProjectileZap | MaxParticles | NOT_IN_ORIGINAL | 5 | 
AWPawns | ProjectileZap | UseSizeScale | NOT_IN_ORIGINAL | True | 
AWPawns | ProjectileZap | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=30.000000)) | 
AWPawns | ProjectileZap | Texture | VALUE_DIFF | Texture'nathans.Skins.lightning6' | Texture'Engine.S_Emitter'
AWPawns | ProjectileZap | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.400000,Max=0.600000) | 
AWPawns | ProjectileZap | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=250.000000,Max=300.000000),Y=(Min=300.000000,Max=300.000000),Z=(Min=100.000000,Max=100.000000)) | 
AWPawns | ProjectileZap | Name | NOT_IN_ORIGINAL | "BeamEmitter4" | 
AWPawns | PublisherGuard | ActorID | NOT_IN_ORIGINAL | "Security" | 
AWPawns | PublisherGuard | BlockMeleeFreq | NOT_IN_ORIGINAL | 0.950000 | 
AWPawns | PublisherGuard | Psychic | NOT_IN_ORIGINAL | 0.400000 | 
AWPawns | PublisherGuard | Champ | NOT_IN_ORIGINAL | 0.700000 | 
AWPawns | PublisherGuard | Cajones | NOT_IN_ORIGINAL | 0.700000 | 
AWPawns | PublisherGuard | Temper | NOT_IN_ORIGINAL | 0.350000 | 
AWPawns | PublisherGuard | Glaucoma | NOT_IN_ORIGINAL | 0.450000 | 
AWPawns | PublisherGuard | Rat | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | PublisherGuard | PainThreshold | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | PublisherGuard | Reactivity | NOT_IN_ORIGINAL | 0.750000 | 
AWPawns | PublisherGuard | Rebel | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | PublisherGuard | WillDodge | NOT_IN_ORIGINAL | 0.400000 | 
AWPawns | PublisherGuard | WillKneel | NOT_IN_ORIGINAL | 0.200000 | 
AWPawns | PublisherGuard | WillUseCover | NOT_IN_ORIGINAL | 0.800000 | 
AWPawns | PublisherGuard | Stomach | NOT_IN_ORIGINAL | 1.000000 | 
AWPawns | PublisherGuard | Armor | NOT_IN_ORIGINAL | 100.000000 | 
AWPawns | PublisherGuard | ArmorMax | NOT_IN_ORIGINAL | 100.000000 | 
AWPawns | PublisherGuard | TalkWhileFighting | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | PublisherGuard | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.250000 | 
AWPawns | PublisherGuard | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
AWPawns | PublisherGuard | TakesPistolHeadShot | NOT_IN_ORIGINAL | 0.75 | 
AWPawns | PublisherGuard | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.350000 | 
AWPawns | PublisherGuard | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.400000 | 
AWPawns | PublisherGuard | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.500000 | 
AWPawns | PublisherGuard | TakesShockerDamage | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | PublisherGuard | TalkBeforeFighting | NOT_IN_ORIGINAL | 0.100000 | 
AWPawns | PublisherGuard | Fitness | NOT_IN_ORIGINAL | 0.900000 | 
AWPawns | PublisherGuard | bAuthorityFigure | NOT_IN_ORIGINAL | True | 
AWPawns | PublisherGuard | dialogclass | NOT_IN_ORIGINAL | Class'BasePeople.DialogMaleMilitary' | 
AWPawns | PublisherGuard | HealthMax | NOT_IN_ORIGINAL | 130.000000 | 
AWPawns | PublisherGuard | bPlayerIsEnemy | NOT_IN_ORIGINAL | True | 
AWPawns | PublisherGuard | Gang | NOT_IN_ORIGINAL | "PublisherGuard" | 
AWPawns | PublisherGuard | AttackRange | NOT_IN_ORIGINAL | (Min=512.000000,Max=4096.000000) | 
AWPawns | PublisherGuard | ControllerClass | NOT_IN_ORIGINAL | Class'AWPawns.AWMilitaryController' | 
AWPawns | PublisherGuard | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'Characters.Avg_M_SS_Pants' | 
AWPawns | ZombieDad | ControllerClass | NOT_IN_ORIGINAL | class'AWZombieController' | 
BaseFX | CigaretteSmoke | Acceleration | NOT_IN_ORIGINAL | (Z=0.010000) | 
BaseFX | CigaretteSmoke | FadeOutStartTime | NOT_IN_ORIGINAL | 1.000000 | 
BaseFX | CigaretteSmoke | FadeOut | NOT_IN_ORIGINAL | True | 
BaseFX | CigaretteSmoke | FadeInEndTime | NOT_IN_ORIGINAL | 0.500000 | 
BaseFX | CigaretteSmoke | FadeIn | NOT_IN_ORIGINAL | True | 
BaseFX | CigaretteSmoke | MaxParticles | NOT_IN_ORIGINAL | 1 | 
BaseFX | CigaretteSmoke | SpinParticles | NOT_IN_ORIGINAL | True | 
BaseFX | CigaretteSmoke | SpinCCWorCW | NOT_IN_ORIGINAL | (X=1.000000,Y=1.000000,Z=1.000000) | 
BaseFX | CigaretteSmoke | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.075000,Max=0.075000)) | 
BaseFX | CigaretteSmoke | UseSizeScale | NOT_IN_ORIGINAL | True | 
BaseFX | CigaretteSmoke | ParticlesPerSecond | NOT_IN_ORIGINAL | 4.000000 | 
BaseFX | CigaretteSmoke | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
BaseFX | CigaretteSmoke | Texture | VALUE_DIFF | Texture'GenFX.LensFlar.softlens' | Texture'Engine.S_Emitter'
BaseFX | CigaretteSmoke | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.100000,Max=0.100000) | 
BaseFX | CigaretteSmoke | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-0.250000,Max=0.250000),Y=(Min=-0.250000,Max=0.250000),Z=(Min=2.500000,Max=2.750000)) | 
BaseFX | CigaretteSmoke | WarmupTicksPerSecond | NOT_IN_ORIGINAL | 1.000000 | 
BaseFX | CigaretteSmoke | RelativeWarmupTime | NOT_IN_ORIGINAL | 5.000000 | 
BaseFX | CigaretteSmoke | Name | NOT_IN_ORIGINAL | "SpriteEmitter63" | 
BaseFX | CigaretteSmoke | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.200000,Max=1.200000)) | 
BaseFX | WoodChunksDoor | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Right | 
BaseFX | WoodChunksDoor | Acceleration | NOT_IN_ORIGINAL | (Z=-800.000000) | 
BaseFX | WoodChunksDoor | UseCollision | NOT_IN_ORIGINAL | True | 
BaseFX | WoodChunksDoor | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.900000,Max=0.900000),Y=(Min=0.900000,Max=0.900000),Z=(Min=0.400000,Max=0.400000)) | 
BaseFX | WoodChunksDoor | FadeOutStartTime | NOT_IN_ORIGINAL | 0.8 | 
BaseFX | WoodChunksDoor | FadeOut | NOT_IN_ORIGINAL | True | 
BaseFX | WoodChunksDoor | MaxParticles | NOT_IN_ORIGINAL | 6 | 
BaseFX | WoodChunksDoor | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000),Z=(Min=-25.000000,Max=25.000000)) | 
BaseFX | WoodChunksDoor | SpinParticles | NOT_IN_ORIGINAL | True | 
BaseFX | WoodChunksDoor | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
BaseFX | WoodChunksDoor | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
BaseFX | WoodChunksDoor | UseSizeScale | NOT_IN_ORIGINAL | True | 
BaseFX | WoodChunksDoor | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=80.000000,Max=90.000000)) | 
BaseFX | WoodChunksDoor | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 40.000000 | 
BaseFX | WoodChunksDoor | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
BaseFX | WoodChunksDoor | Texture | VALUE_DIFF | Texture'nathans.Skins.wispsmoke' | Texture'Engine.S_Emitter'
BaseFX | WoodChunksDoor | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
BaseFX | WoodChunksDoor | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
BaseFX | WoodChunksDoor | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
BaseFX | WoodChunksDoor | LifetimeRange | NOT_IN_ORIGINAL | (Min=5.000000,Max=3.000000) | 
BaseFX | WoodChunksDoor | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-30.000000,Max=10.000000)) | 
BaseFX | WoodChunksDoor | Name | NOT_IN_ORIGINAL | "SpriteEmitter110" | 
BaseFX | WoodChunksDoor | UseColorScale | NOT_IN_ORIGINAL | True | 
BaseFX | WoodChunksDoor | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
BasePeople | ATFAgent | ActorID | NOT_IN_ORIGINAL | "ATFAgent" | 
BasePeople | ATFAgent | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__140__Avg_M_SS_Pants' | 
BasePeople | ATFAgent | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
BasePeople | ATFAgent | HealthMax | NOT_IN_ORIGINAL | 110 | 
BasePeople | ATFAgent | WillDodge | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | ATFAgent | WillKneel | NOT_IN_ORIGINAL | 0.1 | 
BasePeople | ATFAgent | WillUseCover | NOT_IN_ORIGINAL | 0.9 | 
BasePeople | ATFAgent | Champ | NOT_IN_ORIGINAL | 0.55 | 
BasePeople | ATFAgent | DonutLove | NOT_IN_ORIGINAL | 0.1 | 
BasePeople | ATFAgent | Glaucoma | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | ATFAgent | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.HandCuffsWeapon') | 
BasePeople | ATFAgent | BaseEquipment[1] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.BatonWeapon') | 
BasePeople | ATFAgent | BaseEquipment[2] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.PistolWeapon') | 
BasePeople | ATFAgent | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.2 | 
BasePeople | ATFAgent | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | ATFAgent | TakesShovelHeadShot | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | ATFAgent | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.6 | 
BasePeople | ATFAgent | TakesAnthraxDamage | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | ATFAgent | TakesShockerDamage | NOT_IN_ORIGINAL | 0.3 | 
BasePeople | ATFAgent | TakesChemDamage | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | ATFAgent | Boltons[0] | NOT_IN_ORIGINAL | (bone="cop_badge",staticmesh=None,bCanDrop=false,bInActive=true) | 
BasePeople | ATFAgent | UseChance | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | ATFAgent | Gender | NOT_IN_ORIGINAL | Gender_Female | 
BasePeople | ATFAgent | BodyType | NOT_IN_ORIGINAL | Body_Avg | 
BasePeople | ATFAgent | Tag | NOT_IN_ORIGINAL | "Glasses" | 
BasePeople | ATFAgent | InvalidHoliday | NOT_IN_ORIGINAL | "NightMode" | 
BasePeople | AWBystander | Conscience | NOT_IN_ORIGINAL | 0.200000 | 
BasePeople | AWDude | LeprechaunDrawScale | NOT_IN_ORIGINAL | 0.5f | 
BasePeople | AWDude | LeprechaunVoicePitch | NOT_IN_ORIGINAL | 1.5f | 
BasePeople | AWDude | LeprechaunHatScale | NOT_IN_ORIGINAL | 1.0f | 
BasePeople | AWDude | LeprechaunBeardScale | NOT_IN_ORIGINAL | 0.75f | 
BasePeople | AWDude | LeprechaunHatPivot | NOT_IN_ORIGINAL | (X=0.0f,Y=2.0f,Z=0.0f) | 
BasePeople | AWDude | LeprechaunBeardPivot | NOT_IN_ORIGINAL | (X=0.0f,Y=0.0f,Z=0.0f) | 
BasePeople | AWDude | LeprechaunHatBolton | NOT_IN_ORIGINAL | StaticMesh'StPatricksMesh.leprechaun_gary_hat' | 
BasePeople | AWDude | LeprechaunBeardBolton | NOT_IN_ORIGINAL | StaticMesh'StPatricksMesh.Beard1' | 
BasePeople | AWDude | Grenade | NOT_IN_ORIGINAL | StaticMesh'stuff.stuff1.Grenade' | 
BasePeople | AWDude | CoreMPMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'MP_Characters.anim_MP' | 
BasePeople | AWDude | CoreSPMesh | NOT_IN_ORIGINAL | SkeletalMesh'Characters.Avg_Dude' | 
BasePeople | AWDude | dblastclass | NOT_IN_ORIGINAL | Class'AWEffects.DamageBlock' | 
BasePeople | AWDude | dblastexplclass | NOT_IN_ORIGINAL | Class'AWEffects.DamageBlockExplosion' | 
BasePeople | AWDude | BlastBlockSound | NOT_IN_ORIGINAL | Sound'WeaponSounds.bullet_ricochet1' | 
BasePeople | AWDude | bPants | NOT_IN_ORIGINAL | True | 
BasePeople | AWDude | TakesSledgeDamage | NOT_IN_ORIGINAL | 0.010000 | 
BasePeople | AWDude | TakesMacheteDamage | NOT_IN_ORIGINAL | 0.200000 | 
BasePeople | AWDude | TakesScytheDamage | NOT_IN_ORIGINAL | 0.200000 | 
BasePeople | AWDude | TakesDervishDamage | NOT_IN_ORIGINAL | 0.200000 | 
BasePeople | AWDude | TakesZombieSmashDamage | NOT_IN_ORIGINAL | 0.900000 | 
BasePeople | AWDude | HeadClass | NOT_IN_ORIGINAL | Class'AWDudeHead' | 
BasePeople | AWDude | HeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Special.Dude_AW_Bandage' | 
BasePeople | AWDude | HeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'MoreHeads.AW_Dude' | 
BasePeople | AWDude | bIsTrained | NOT_IN_ORIGINAL | True | 
BasePeople | AWDude | TakesMachinegunDamage | NOT_IN_ORIGINAL | 0.750000 | 
BasePeople | AWDude | ReportLooksRadius | NOT_IN_ORIGINAL | 2048.000000 | 
BasePeople | AWDude | dialogclass | NOT_IN_ORIGINAL | Class'BasePeople.DialogDude' | 
BasePeople | AWDude | HealthMax | NOT_IN_ORIGINAL | 300.000000 | 
BasePeople | AWDude | DamageMult | NOT_IN_ORIGINAL | 2.400000 | 
BasePeople | AWDude | bCanPickupInventory | NOT_IN_ORIGINAL | True | 
BasePeople | AWDude | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'Characters.Avg_Dude' | 
BasePeople | AWDude | TransientSoundRadius | NOT_IN_ORIGINAL | 1024.000000 | 
BasePeople | AWDude | ADJUST_RELATIVE_HEAD_Y | NOT_IN_ORIGINAL | -2 | 
BasePeople | AWDude | bNoChamelBoltons | NOT_IN_ORIGINAL | True | 
BasePeople | AWDude | CrouchHeight | NOT_IN_ORIGINAL | +40.0 | 
BasePeople | AWDude | bMPAnims | NOT_IN_ORIGINAL | true | 
BasePeople | AWPerson | HeadMomMag | NOT_IN_ORIGINAL | 23000.000000 | 
BasePeople | AWPerson | LimbMomMag | NOT_IN_ORIGINAL | 12000.000000 | 
BasePeople | AWPerson | TopMomMag | NOT_IN_ORIGINAL | 25000.000000 | 
BasePeople | AWPerson | StumpBloodClass | NOT_IN_ORIGINAL | Class'StumpBlood' | 
BasePeople | AWPerson | StumpClass | NOT_IN_ORIGINAL | Class'Stump' | 
BasePeople | AWPerson | LimbClass | NOT_IN_ORIGINAL | Class'Limb' | 
BasePeople | AWPerson | GutsClass | NOT_IN_ORIGINAL | Class'TorsoGuts' | 
BasePeople | AWPerson | GutsEmitterClass1 | NOT_IN_ORIGINAL | Class'TorsoGutsCurl' | 
BasePeople | AWPerson | GutsEmitterClass2 | NOT_IN_ORIGINAL | Class'TorsoGutsSnake' | 
BasePeople | AWPerson | GurgleClass | NOT_IN_ORIGINAL | Class'GurgleBlood' | 
BasePeople | AWPerson | FleshHit | NOT_IN_ORIGINAL | Sound'AWSoundFX.Body.limbflop2' | 
BasePeople | AWPerson | CutLimbSound | NOT_IN_ORIGINAL | Sound'AWSoundFX.Machete.machetelimbhit' | 
BasePeople | AWPerson | CutInHalfSound | NOT_IN_ORIGINAL | Sound'AWSoundFX.Scythe.scythehalfcut' | 
BasePeople | AWPerson | BladeCleaveNeckSound | NOT_IN_ORIGINAL | Sound'AWSoundFX.Machete.macheteslice' | 
BasePeople | AWPerson | TakesSledgeDamage | NOT_IN_ORIGINAL | 1.000000 | 
BasePeople | AWPerson | TakesMacheteDamage | NOT_IN_ORIGINAL | 1.000000 | 
BasePeople | AWPerson | TakesScytheDamage | NOT_IN_ORIGINAL | 1.000000 | 
BasePeople | AWPerson | TakesDervishDamage | NOT_IN_ORIGINAL | 1.000000 | 
BasePeople | AWPerson | TakesZombieSmashDamage | NOT_IN_ORIGINAL | 1.000000 | 
BasePeople | AWPerson | BlockMeleeTime | NOT_IN_ORIGINAL | 2.000000 | 
BasePeople | AWPerson | AW_SPMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'AWCharacters.animAvg_AW' | 
BasePeople | AWPerson | StumpBigClass | NOT_IN_ORIGINAL | Class'StumpBigGuy' | 
BasePeople | AWPerson | LimbBigClass | NOT_IN_ORIGINAL | Class'LimbBigGuy' | 
BasePeople | AWPerson | HeadClass | NOT_IN_ORIGINAL | Class'AWHead' | 
BasePeople | AWPerson | Conscience | NOT_IN_ORIGINAL | 0.500000 | 
BasePeople | AWPerson | bCellUser | NOT_IN_ORIGINAL | True | 
BasePeople | AWPerson | bDoFootsteps | NOT_IN_ORIGINAL | True | 
BasePeople | AWPerson | CellPhoneClass | NOT_IN_ORIGINAL | class'CellPhoneWeapon' | 
BasePeople | AWPerson | CellBeep | NOT_IN_ORIGINAL | Sound'AWSoundFX.Phone.phonebeep' | 
BasePeople | AWPerson | CellRing | NOT_IN_ORIGINAL | Sound'AWSoundFX.Phone.cellring' | 
BasePeople | AWPerson | PLAnims | NOT_IN_ORIGINAL | MeshAnimation'Characters.animAvg_PL' | 
BasePeople | AWPerson | PLAnims_Fat | NOT_IN_ORIGINAL | MeshAnimation'Characters.animFat_PL' | 
BasePeople | AWPerson | PLAnims_Mini | NOT_IN_ORIGINAL | MeshAnimation'Gary_Characters.animMini_PL' | 
BasePeople | AWZombie | ActorID | NOT_IN_ORIGINAL | "Zombie" | 
BasePeople | AWZombie | ChargeFreq | NOT_IN_ORIGINAL | 0.400000 | 
BasePeople | AWZombie | VomitFreq | NOT_IN_ORIGINAL | 0.400000 | 
BasePeople | AWZombie | SpitSpeedMin | NOT_IN_ORIGINAL | 300.000000 | 
BasePeople | AWZombie | SpitSpeedMax | NOT_IN_ORIGINAL | 700.000000 | 
BasePeople | AWZombie | MoanFreq | NOT_IN_ORIGINAL | 0.500000 | 
BasePeople | AWZombie | TouretteFreq | NOT_IN_ORIGINAL | 1.000000 | 
BasePeople | AWZombie | WalkAttackTimeHalf | NOT_IN_ORIGINAL | 2.000000 | 
BasePeople | AWZombie | ChargeAttackTimeHalf | NOT_IN_ORIGINAL | 1.000000 | 
BasePeople | AWZombie | CrawlAttackTimeHalf | NOT_IN_ORIGINAL | 3.000000 | 
BasePeople | AWZombie | PreSledgeChargeFreq | NOT_IN_ORIGINAL | 0.400000 | 
BasePeople | AWZombie | PreSledgeAttackFreq | NOT_IN_ORIGINAL | 0.400000 | 
BasePeople | AWZombie | PreSledgeFleeFreq | NOT_IN_ORIGINAL | 0.500000 | 
BasePeople | AWZombie | MyDamage | NOT_IN_ORIGINAL | Class'SwipeDamage' | 
BasePeople | AWZombie | BigSmashDamage | NOT_IN_ORIGINAL | Class'SwipeSmashDamage' | 
BasePeople | AWZombie | vomitclass | NOT_IN_ORIGINAL | Class'VomitProjectile' | 
BasePeople | AWZombie | DissolveTime | NOT_IN_ORIGINAL | 6.000000 | 
BasePeople | AWZombie | DissolveRate | NOT_IN_ORIGINAL | 0.200000 | 
BasePeople | AWZombie | MinDissolveSize | NOT_IN_ORIGINAL | 0.300000 | 
BasePeople | AWZombie | dissolveclass | NOT_IN_ORIGINAL | Class'ZDissolvePuddle' | 
BasePeople | AWZombie | DissolveSound | NOT_IN_ORIGINAL | Sound'LevelSounds.potBoil' | 
BasePeople | AWZombie | StartingFloatTime | NOT_IN_ORIGINAL | 130.000000 | 
BasePeople | AWZombie | FloatTimeInc | NOT_IN_ORIGINAL | 1.000000 | 
BasePeople | AWZombie | PissReqTime | NOT_IN_ORIGINAL | 20.000000 | 
BasePeople | AWZombie | ShakeMag | NOT_IN_ORIGINAL | 8500.000000 | 
BasePeople | AWZombie | PissInc | NOT_IN_ORIGINAL | 0.300000 | 
BasePeople | AWZombie | StartPissTime | NOT_IN_ORIGINAL | 5.000000 | 
BasePeople | AWZombie | zfstartclass | NOT_IN_ORIGINAL | Class'ZFloatStart' | 
BasePeople | AWZombie | zfmoveclass | NOT_IN_ORIGINAL | Class'ZFloatMove' | 
BasePeople | AWZombie | zfblastclass | NOT_IN_ORIGINAL | Class'ZFloatBlast' | 
BasePeople | AWZombie | zfreviveclass | NOT_IN_ORIGINAL | Class'ZFloatRevive' | 
BasePeople | AWZombie | zfzapclass | NOT_IN_ORIGINAL | Class'ZFloatZap' | 
BasePeople | AWZombie | zfzapminiclass | NOT_IN_ORIGINAL | Class'ZFloatZapMini' | 
BasePeople | AWZombie | GenAnimSpeed | NOT_IN_ORIGINAL | 1.000000 | 
BasePeople | AWZombie | DefAnimSpeed | NOT_IN_ORIGINAL | 1.000000 | 
BasePeople | AWZombie | ZapSound | NOT_IN_ORIGINAL | Sound'AWSoundFX.Level.ThunderQuick' | 
BasePeople | AWZombie | StumpBloodClass | NOT_IN_ORIGINAL | Class'StumpBlood' | 
BasePeople | AWZombie | TimeTillDissolve | NOT_IN_ORIGINAL | 15.000000 | 
BasePeople | AWZombie | bCheapBloodSpouts | NOT_IN_ORIGINAL | True | 
BasePeople | AWZombie | bZombie | NOT_IN_ORIGINAL | True | 
BasePeople | AWZombie | HeadClass | NOT_IN_ORIGINAL | Class'ZombieHead' | 
BasePeople | AWZombie | Cajones | NOT_IN_ORIGINAL | 1.000000 | 
BasePeople | AWZombie | Twitch | NOT_IN_ORIGINAL | 5.000000 | 
BasePeople | AWZombie | PainThreshold | NOT_IN_ORIGINAL | 1.000000 | 
BasePeople | AWZombie | bGunCrazy | NOT_IN_ORIGINAL | True | 
BasePeople | AWZombie | TwitchFar | NOT_IN_ORIGINAL | 5.000000 | 
BasePeople | AWZombie | dialogclass | NOT_IN_ORIGINAL | Class'DialogZombie' | 
BasePeople | AWZombie | HealthMax | NOT_IN_ORIGINAL | 80.000000 | 
BasePeople | AWZombie | AttackRange | NOT_IN_ORIGINAL | (Min=120.000000) | 
BasePeople | AWZombie | DeathCrawlingPct | NOT_IN_ORIGINAL | 0.100000 | 
BasePeople | AWZombie | DeathCrawlRotationRate | NOT_IN_ORIGINAL | (Yaw=25000) | 
BasePeople | AWZombie | WalkingPct | NOT_IN_ORIGINAL | 0.150000 | 
BasePeople | AWZombie | TurnLeftAnim | NOT_IN_ORIGINAL | "z_walk1" | 
BasePeople | AWZombie | TurnRightAnim | NOT_IN_ORIGINAL | "z_walk1" | 
BasePeople | AWZombie | bNoChamelBoltons | NOT_IN_ORIGINAL | True | 
BasePeople | AWZombie | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'AW7Characters.Avg_Zombie' | 
BasePeople | AWZombie | HeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'AW_Heads.AW_Zombie' | 
BasePeople | AWZombie | Airspeed | NOT_IN_ORIGINAL | 1200 | 
BasePeople | AuthorityFigure | bAuthorityFigure | NOT_IN_ORIGINAL | true | 
BasePeople | AuthorityFigure | bIsTrained | NOT_IN_ORIGINAL | true | 
BasePeople | AuthorityFigure | BlockMeleeFreq | NOT_IN_ORIGINAL | 0.7 | 
BasePeople | BandMembers | ActorID | NOT_IN_ORIGINAL | "BandMember" | 
BasePeople | BandMembers | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__141__Avg_M_Jacket_Pants' | 
BasePeople | BandMembers | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_Jacket_Pants' | 
BasePeople | BandMembers | ControllerClass | NOT_IN_ORIGINAL | class'BandController' | 
BasePeople | BandMembers | Boltons[0] | NOT_IN_ORIGINAL | (bone="instrument",staticmesh=staticmesh'timb_mesh.instruments.saxophone_dj',bCanDrop=true) | 
BasePeople | BandMembers | bInnocent | NOT_IN_ORIGINAL | true | 
BasePeople | BandMembers | bNoChamelBoltons | NOT_IN_ORIGINAL | True | 
BasePeople | BandMembers | Tag | NOT_IN_ORIGINAL | "None" | 
BasePeople | BloodSpoutFeeder | Acceleration | NOT_IN_ORIGINAL | (Z=-1800.000000) | 
BasePeople | BloodSpoutFeeder | UseColorScale | NOT_IN_ORIGINAL | True | 
BasePeople | BloodSpoutFeeder | FadeInEndTime | NOT_IN_ORIGINAL | 0.300000 | 
BasePeople | BloodSpoutFeeder | FadeIn | NOT_IN_ORIGINAL | True | 
BasePeople | BloodSpoutFeeder | FadeOut | NOT_IN_ORIGINAL | True | 
BasePeople | BloodSpoutFeeder | MaxParticles | NOT_IN_ORIGINAL | 20 | 
BasePeople | BloodSpoutFeeder | UseSizeScale | NOT_IN_ORIGINAL | True | 
BasePeople | BloodSpoutFeeder | SizeScaleRepeats | NOT_IN_ORIGINAL | 3.000000 | 
BasePeople | BloodSpoutFeeder | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=1.800000),Y=(Min=0.800000,Max=1.800000)) | 
BasePeople | BloodSpoutFeeder | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
BasePeople | BloodSpoutFeeder | Texture | VALUE_DIFF | Texture'nathans.Skins.drips1' | Texture'Engine.S_Emitter'
BasePeople | BloodSpoutFeeder | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.300000,Max=1.600000) | 
BasePeople | BloodSpoutFeeder | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=150.000000,Max=150.000000),Z=(Min=200.000000,Max=200.000000)) | 
BasePeople | BloodSpoutFeeder | Name | NOT_IN_ORIGINAL | "SpriteEmitter1" | 
BasePeople | BloodSpoutFeeder | FadeOutStartTime | NOT_IN_ORIGINAL | 1.100000 | 
BasePeople | BloodSpoutFeeder | SpinParticles | NOT_IN_ORIGINAL | True | 
BasePeople | BloodSpoutFeeder | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.200000,Max=0.500000)) | 
BasePeople | BloodSpoutFeeder | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
BasePeople | BloodSpoutFeeder | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
BasePeople | BloodSpoutFeeder | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
BasePeople | BloodSpoutFeeder | SecondsBeforeInactive | NOT_IN_ORIGINAL | 100.000000 | 
BasePeople | BloodSpoutFeederCheap | Acceleration | NOT_IN_ORIGINAL | (Z=-1800.000000) | 
BasePeople | BloodSpoutFeederCheap | UseColorScale | NOT_IN_ORIGINAL | True | 
BasePeople | BloodSpoutFeederCheap | FadeOut | NOT_IN_ORIGINAL | True | 
BasePeople | BloodSpoutFeederCheap | FadeInEndTime | NOT_IN_ORIGINAL | 0.300000 | 
BasePeople | BloodSpoutFeederCheap | FadeIn | NOT_IN_ORIGINAL | True | 
BasePeople | BloodSpoutFeederCheap | MaxParticles | NOT_IN_ORIGINAL | 20 | 
BasePeople | BloodSpoutFeederCheap | UseSizeScale | NOT_IN_ORIGINAL | True | 
BasePeople | BloodSpoutFeederCheap | SizeScaleRepeats | NOT_IN_ORIGINAL | 3.000000 | 
BasePeople | BloodSpoutFeederCheap | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=1.800000),Y=(Min=0.800000,Max=1.800000)) | 
BasePeople | BloodSpoutFeederCheap | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
BasePeople | BloodSpoutFeederCheap | Texture | VALUE_DIFF | Texture'nathans.Skins.drips1' | Texture'Engine.S_Emitter'
BasePeople | BloodSpoutFeederCheap | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.300000,Max=1.600000) | 
BasePeople | BloodSpoutFeederCheap | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=150.000000,Max=150.000000),Z=(Min=200.000000,Max=200.000000)) | 
BasePeople | BloodSpoutFeederCheap | Name | NOT_IN_ORIGINAL | "SpriteEmitter53" | 
BasePeople | BloodSpoutFeederCheap | FadeOutStartTime | NOT_IN_ORIGINAL | 1.100000 | 
BasePeople | BloodSpoutFeederCheap | SpinParticles | NOT_IN_ORIGINAL | True | 
BasePeople | BloodSpoutFeederCheap | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.200000,Max=0.500000)) | 
BasePeople | BloodSpoutFeederCheap | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
BasePeople | BloodSpoutFeederCheap | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
BasePeople | BloodSpoutFeederCheap | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
BasePeople | BloodSpoutFeederCheap | SecondsBeforeInactive | NOT_IN_ORIGINAL | 100.000000 | 
BasePeople | BookProtestors | ActorID | NOT_IN_ORIGINAL | "BookProtestor" | 
BasePeople | BookProtestors | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__160__Fem_LS_Skirt' | 
BasePeople | BookProtestors | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Fem_LS_Skirt' | 
BasePeople | BookProtestors | Glaucoma | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | BookProtestors | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.ShotgunWeapon') | 
BasePeople | BookProtestors | Gang | NOT_IN_ORIGINAL | "BookProtestors" | 
BasePeople | Bums | ActorID | NOT_IN_ORIGINAL | "Bum" | 
BasePeople | Bums | bUsePawnSlider | NOT_IN_ORIGINAL | true | 
BasePeople | Bums | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__143__Avg_M_Jacket_Pants' | 
BasePeople | Bums | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_Jacket_Pants' | 
BasePeople | Bums | DonutLove | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | Bums | Greed | NOT_IN_ORIGINAL | 0.9 | 
BasePeople | Bums | bInnocent | NOT_IN_ORIGINAL | true | 
BasePeople | Bystander | Conscience | NOT_IN_ORIGINAL | 0.2 | 
BasePeople | Bystander | SafeRangeMin | NOT_IN_ORIGINAL | 1024 | 
BasePeople | Bystander | HealthMax | NOT_IN_ORIGINAL | 55 | 
BasePeople | Bystander | ControllerClass | NOT_IN_ORIGINAL | class'BystanderController' | 
BasePeople | Bystanders | bUsePawnSlider | NOT_IN_ORIGINAL | true | 
BasePeople | Bystanders | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.BystandersF.XX__096__Fem_SS_Shorts' | 
BasePeople | Bystanders | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Fem_SS_Shorts' | 
BasePeople | Bystanders | bInnocent | NOT_IN_ORIGINAL | true | 
BasePeople | Bystanders | bCellUser | NOT_IN_ORIGINAL | True | 
BasePeople | Bystanders | bAllowRandomGuns | NOT_IN_ORIGINAL | True | 
BasePeople | CopBlack | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__144__Avg_M_SS_Pants' | 
BasePeople | CopBlack | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
BasePeople | CopBlack | UseChance | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | CopBlack | Gender | NOT_IN_ORIGINAL | Gender_Female | 
BasePeople | CopBlack | BodyType | NOT_IN_ORIGINAL | Body_Avg | 
BasePeople | CopBlack | Tag | NOT_IN_ORIGINAL | "Hat" | 
BasePeople | CopBlue | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__146__Avg_M_SS_Pants' | 
BasePeople | CopBlue | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
BasePeople | CopBlue | HealthMax | NOT_IN_ORIGINAL | 125 | 
BasePeople | CopBlue | Reactivity | NOT_IN_ORIGINAL | 0.2 | 
BasePeople | CopBlue | Glaucoma | NOT_IN_ORIGINAL | 0.85 | 
BasePeople | CopBlue | WillDodge | NOT_IN_ORIGINAL | 0.25 | 
BasePeople | CopBlue | DonutLove | NOT_IN_ORIGINAL | 0.9 | 
BasePeople | CopBlue | UseChance | NOT_IN_ORIGINAL | 0.75 | 
BasePeople | CopBlue | Gender | NOT_IN_ORIGINAL | Gender_Male | 
BasePeople | CopBlue | BodyType | NOT_IN_ORIGINAL | Body_Fat | 
BasePeople | CopBlue | Tag | NOT_IN_ORIGINAL | "Hat" | 
BasePeople | CopBrown | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__145__Avg_M_SS_Pants' | 
BasePeople | CopBrown | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
BasePeople | CopBrown | HealthMax | NOT_IN_ORIGINAL | 160 | 
BasePeople | CopBrown | WillDodge | NOT_IN_ORIGINAL | 0.4 | 
BasePeople | CopBrown | WillKneel | NOT_IN_ORIGINAL | 0.1 | 
BasePeople | CopBrown | WillUseCover | NOT_IN_ORIGINAL | 0.7 | 
BasePeople | CopBrown | Champ | NOT_IN_ORIGINAL | 0.45 | 
BasePeople | CopBrown | Cajones | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | CopBrown | DonutLove | NOT_IN_ORIGINAL | 0.3 | 
BasePeople | CopBrown | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.HandCuffsWeapon') | 
BasePeople | CopBrown | BaseEquipment[1] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.BatonWeapon') | 
BasePeople | CopBrown | BaseEquipment[2] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.ShotgunWeapon') | 
BasePeople | CopBrown | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.2 | 
BasePeople | CopBrown | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | CopBrown | TakesShovelHeadShot | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | CopBrown | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | CopBrown | TakesAnthraxDamage | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | CopBrown | TakesShockerDamage | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | CopBrown | TakesChemDamage | NOT_IN_ORIGINAL | 0.9 | 
BasePeople | CopBrown | UseChance | NOT_IN_ORIGINAL | 0.75 | 
BasePeople | CopBrown | Gender | NOT_IN_ORIGINAL | Gender_Male | 
BasePeople | CopBrown | BodyType | NOT_IN_ORIGINAL | Body_Fat | 
BasePeople | CopBrown | Tag | NOT_IN_ORIGINAL | "Hat" | 
BasePeople | Dude | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.UrethraWeapon') | 
BasePeople | Dude | BaseEquipment[1] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.FootWeapon') | 
BasePeople | Dude | BaseEquipment[2] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.MatchesWeapon') | 
BasePeople | Dude | HealthMax | NOT_IN_ORIGINAL | 300 | 
BasePeople | Dude | DamageMult | NOT_IN_ORIGINAL | 2.4 | 
BasePeople | Dude | TakesMachinegunDamage | NOT_IN_ORIGINAL | 0.75 | 
BasePeople | Dude | ReportLooksRadius | NOT_IN_ORIGINAL | 2048 | 
BasePeople | Dude | bCanPickupInventory | NOT_IN_ORIGINAL | true | 
BasePeople | Dude | bIsTrained | NOT_IN_ORIGINAL | true | 
BasePeople | Dude | VoicePitch | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Dude | FootStepSounds[0] | NOT_IN_ORIGINAL | Sound'MoreMiscSounds.QuietFootsteps.footstep1q' | 
BasePeople | Dude | FootStepSounds[1] | NOT_IN_ORIGINAL | Sound'MoreMiscSounds.QuietFootsteps.footstep2q' | 
BasePeople | Dude | FootStepSounds[2] | NOT_IN_ORIGINAL | Sound'MoreMiscSounds.QuietFootsteps.footstep4q' | 
BasePeople | Dude | FootStepSounds[3] | NOT_IN_ORIGINAL | Sound'MoreMiscSounds.QuietFootsteps.footstep5q' | 
BasePeople | Dude | FootStepSounds[4] | NOT_IN_ORIGINAL | Sound'MoreMiscSounds.QuietFootsteps.footstep6q' | 
BasePeople | Dude | MPFootStepSounds[0] | NOT_IN_ORIGINAL | Sound'MoreMiscSounds.LoudFootsteps.footstep1h' | 
BasePeople | Dude | MPFootStepSounds[1] | NOT_IN_ORIGINAL | Sound'MoreMiscSounds.LoudFootsteps.footstep2h' | 
BasePeople | Dude | MPFootStepSounds[2] | NOT_IN_ORIGINAL | Sound'MoreMiscSounds.LoudFootsteps.footstep4h' | 
BasePeople | Dude | MPFootStepSounds[3] | NOT_IN_ORIGINAL | Sound'MoreMiscSounds.LoudFootsteps.footstep5h' | 
BasePeople | Dude | MPFootStepSounds[4] | NOT_IN_ORIGINAL | Sound'MoreMiscSounds.LoudFootsteps.footstep6h' | 
BasePeople | Dude | grenade | NOT_IN_ORIGINAL | StaticMesh'stuff.stuff1.grenade' | 
BasePeople | Dude | TransientSoundRadius | NOT_IN_ORIGINAL | 1024 | 
BasePeople | Dude | CoreMPMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'MP_Characters.anim_MP' | 
BasePeople | Dude | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_Dude' | 
BasePeople | Dude | bNoChamelBoltons | NOT_IN_ORIGINAL | True | 
BasePeople | Dude | CrouchHeight | NOT_IN_ORIGINAL | +40.0 | 
BasePeople | Fanatics | ActorID | NOT_IN_ORIGINAL | "Terrorist" | 
BasePeople | Fanatics | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__147__Avg_Dude' | 
BasePeople | Fanatics | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_Dude' | 
BasePeople | Fanatics | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogFanatic' | 
BasePeople | Fanatics | ViolenceRankTolerance | NOT_IN_ORIGINAL | 1 | 
BasePeople | Fanatics | bIsTrained | NOT_IN_ORIGINAL | true | 
BasePeople | Fanatics | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.MachinegunWeapon') | 
BasePeople | Fanatics | Gang | NOT_IN_ORIGINAL | "Fanatics" | 
BasePeople | Fanatics | HealthMax | NOT_IN_ORIGINAL | 80 | 
BasePeople | Fanatics | Glaucoma | NOT_IN_ORIGINAL | 0.7 | 
BasePeople | Fanatics | PainThreshold | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Fanatics | Rebel | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Fanatics | Cajones | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Fanatics | Stomach | NOT_IN_ORIGINAL | 0.9 | 
BasePeople | Fanatics | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.4 | 
BasePeople | Fanatics | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Fanatics | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | Fanatics | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.1 | 
BasePeople | Fanatics | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.7 | 
BasePeople | Fanatics | TakesShockerDamage | NOT_IN_ORIGINAL | 0.2 | 
BasePeople | Fanatics | bNoChamelBoltons | NOT_IN_ORIGINAL | True | 
BasePeople | Fanatics | BlockMeleeFreq | NOT_IN_ORIGINAL | 0.6 | 
BasePeople | Fanatics | ControllerClass | NOT_IN_ORIGINAL | class'FanaticController' | 
BasePeople | Fanatics | bAllowRandomGuns | NOT_IN_ORIGINAL | True | 
BasePeople | GangMembers | ActorID | NOT_IN_ORIGINAL | "Gangster" | 
BasePeople | GangMembers | bUsePawnSlider | NOT_IN_ORIGINAL | true | 
BasePeople | GangMembers | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__149__Fem_LS_Pants' | 
BasePeople | GangMembers | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Fem_LS_Pants' | 
BasePeople | GangMembers | bInnocent | NOT_IN_ORIGINAL | true | 
BasePeople | GangMembers | bAllowRandomGuns | NOT_IN_ORIGINAL | True | 
BasePeople | Head | SpinStartRate | VALUE_DIFF | 100000 | 15000.000000
BasePeople | Limb | SpinStartRate | VALUE_DIFF | 70000.000000 | 15000.000000
BasePeople | LimbExplode | Acceleration | NOT_IN_ORIGINAL | (Z=-800.000000) | 
BasePeople | LimbExplode | MaxParticles | NOT_IN_ORIGINAL | 5 | 
BasePeople | LimbExplode | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-5.000000,Max=5.000000)) | 
BasePeople | LimbExplode | SpinParticles | NOT_IN_ORIGINAL | True | 
BasePeople | LimbExplode | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000),Y=(Max=1.000000),Z=(Max=1.000000)) | 
BasePeople | LimbExplode | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000),Y=(Max=1.000000),Z=(Max=1.000000)) | 
BasePeople | LimbExplode | UseSizeScale | NOT_IN_ORIGINAL | True | 
BasePeople | LimbExplode | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.100000,Max=0.300000),Y=(Min=0.100000,Max=0.300000),Z=(Min=0.300000,Max=0.500000)) | 
BasePeople | LimbExplode | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
BasePeople | LimbExplode | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
BasePeople | LimbExplode | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
BasePeople | LimbExplode | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
BasePeople | LimbExplode | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
BasePeople | LimbExplode | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
BasePeople | LimbExplode | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
BasePeople | LimbExplode | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-200.000000,Max=200.000000),Y=(Min=-200.000000,Max=200.000000),Z=(Max=200.000000)) | 
BasePeople | LimbExplode | Name | NOT_IN_ORIGINAL | "MeshEmitter1" | 
BasePeople | LimbExplode | UseColorScale | NOT_IN_ORIGINAL | True | 
BasePeople | LimbExplode | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
BasePeople | LimbExplode | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'Timb_mesh.fooo.nasty_deli2_timb' | 
BasePeople | LimbExplode | UseCollision | NOT_IN_ORIGINAL | True | 
BasePeople | LimbExplode | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.500000),Y=(Min=0.500000,Max=0.500000),Z=(Min=0.500000,Max=0.500000)) | 
BasePeople | MallWorkers | ActorID | NOT_IN_ORIGINAL | "Employee" | 
BasePeople | MallWorkers | bUsePawnSlider | NOT_IN_ORIGINAL | true | 
BasePeople | MallWorkers | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__150__Fem_LS_Pants' | 
BasePeople | MallWorkers | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Fem_LS_Pants' | 
BasePeople | MallWorkers | bInnocent | NOT_IN_ORIGINAL | true | 
BasePeople | Marchers | ControllerClass | NOT_IN_ORIGINAL | class'MarcherController' | 
BasePeople | Marchers | Gang | NOT_IN_ORIGINAL | "Marchers" | 
BasePeople | MeatProtestors | ActorID | NOT_IN_ORIGINAL | "MeatProtestor" | 
BasePeople | MeatProtestors | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__151__Avg_M_SS_Pants' | 
BasePeople | MeatProtestors | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
BasePeople | MeatProtestors | Glaucoma | NOT_IN_ORIGINAL | 0.7 | 
BasePeople | MeatProtestors | Gang | NOT_IN_ORIGINAL | "MeatProtestors" | 
BasePeople | Military | ActorID | NOT_IN_ORIGINAL | "Soldier" | 
BasePeople | Military | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__152__Big_M_LS_Pants' | 
BasePeople | Military | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Big_M_LS_Pants' | 
BasePeople | Military | HealthMax | NOT_IN_ORIGINAL | 130 | 
BasePeople | Military | Psychic | NOT_IN_ORIGINAL | 0.3 | 
BasePeople | Military | Rat | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Military | Temper | NOT_IN_ORIGINAL | 0.2 | 
BasePeople | Military | Compassion | NOT_IN_ORIGINAL | 0.3 | 
BasePeople | Military | WarnPeople | NOT_IN_ORIGINAL | 0.3 | 
BasePeople | Military | Champ | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | Military | Cajones | NOT_IN_ORIGINAL | 0.7 | 
BasePeople | Military | Conscience | NOT_IN_ORIGINAL | 0.3 | 
BasePeople | Military | Beg | NOT_IN_ORIGINAL | 0.05 | 
BasePeople | Military | Reactivity | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | Military | PainThreshold | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | Military | Glaucoma | NOT_IN_ORIGINAL | 0.65 | 
BasePeople | Military | Rebel | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Military | WillDodge | NOT_IN_ORIGINAL | 0.2 | 
BasePeople | Military | WillKneel | NOT_IN_ORIGINAL | 0.1 | 
BasePeople | Military | WillUseCover | NOT_IN_ORIGINAL | 0.2 | 
BasePeople | Military | Stomach | NOT_IN_ORIGINAL | 0.9 | 
BasePeople | Military | Fitness | NOT_IN_ORIGINAL | 0.7 | 
BasePeople | Military | AttackRange | NOT_IN_ORIGINAL | (Min=256,Max=4096) | 
BasePeople | Military | ControllerClass | NOT_IN_ORIGINAL | class'MilitaryController' | 
BasePeople | Military | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMaleMilitary' | 
BasePeople | Military | Gang | NOT_IN_ORIGINAL | "Military" | 
BasePeople | Military | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.MachineGunWeapon') | 
BasePeople | Military | BaseEquipment[1] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.PistolWeapon') | 
BasePeople | Military | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.4 | 
BasePeople | Military | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Military | TakesPistolHeadShot | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | Military | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.6 | 
BasePeople | Military | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.6 | 
BasePeople | Military | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | Military | TakesShockerDamage | NOT_IN_ORIGINAL | 0.4 | 
BasePeople | Military | TakesChemDamage | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | Military | Boltons[0] | NOT_IN_ORIGINAL | (bone="NODE_Parent",staticmesh=staticmesh'boltons.Swat_Helmet',skin=texture'BoltonSkins.Military_Helmet',bCanDrop=false,bAttachToHead=true) | 
BasePeople | Military | Boltons[1] | NOT_IN_ORIGINAL | (bone="MALE01 spine1",staticmesh=staticmesh'boltons.Military_Pack') | 
BasePeople | Military | bNoChamelBoltons | NOT_IN_ORIGINAL | True | 
BasePeople | Military | BlockMeleeFreq | NOT_IN_ORIGINAL | 0.9 | 
BasePeople | Military | TakesDervishDamage | NOT_IN_ORIGINAL | 0.500000 | 
BasePeople | Nurses | ActorID | NOT_IN_ORIGINAL | "Nurse" | 
BasePeople | Nurses | bUsePawnSlider | NOT_IN_ORIGINAL | true | 
BasePeople | Nurses | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.FW__086__Fem_LS_Skirt' | 
BasePeople | Nurses | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Fem_LS_Skirt' | 
BasePeople | Nurses | ControllerClass | NOT_IN_ORIGINAL | class'NurseController' | 
BasePeople | Nurses | bIsFemale | NOT_IN_ORIGINAL | true | 
BasePeople | Nurses | bInnocent | NOT_IN_ORIGINAL | true | 
BasePeople | ParcelWorkers | ActorID | NOT_IN_ORIGINAL | "Carrier" | 
BasePeople | ParcelWorkers | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__153__Fem_SS_Shorts' | 
BasePeople | ParcelWorkers | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Fem_SS_Shorts' | 
BasePeople | ParcelWorkers | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.PistolWeapon') | 
BasePeople | ParcelWorkers | bIsTrained | NOT_IN_ORIGINAL | true | 
BasePeople | ParcelWorkers | Gang | NOT_IN_ORIGINAL | "ParcelGang" | 
BasePeople | ParcelWorkers | HealthMax | NOT_IN_ORIGINAL | 120 | 
BasePeople | ParcelWorkers | PainThreshold | NOT_IN_ORIGINAL | 0.95 | 
BasePeople | ParcelWorkers | Rebel | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | ParcelWorkers | Cajones | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | ParcelWorkers | Stomach | NOT_IN_ORIGINAL | 0.95 | 
BasePeople | ParcelWorkers | BlockMeleeFreq | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | ParcelWorkers | bAllowRandomGuns | NOT_IN_ORIGINAL | True | 
BasePeople | PersonPawn | HeadClass | NOT_IN_ORIGINAL | class'Head' | 
BasePeople | PersonPawn | FarWeaponIndex | NOT_IN_ORIGINAL | 1 | 
BasePeople | PersonPawn | RicHit[0] | NOT_IN_ORIGINAL | Sound'WeaponSounds.bullet_ricochet1' | 
BasePeople | PersonPawn | RicHit[1] | NOT_IN_ORIGINAL | Sound'WeaponSounds.bullet_ricochet2' | 
BasePeople | PersonPawn | PeeBody | NOT_IN_ORIGINAL | class'UrineBodyDrip' | 
BasePeople | PersonPawn | GasBody | NOT_IN_ORIGINAL | class'GasBodyDrip' | 
BasePeople | PersonPawn | HandsClass | NOT_IN_ORIGINAL | class'Inventory.HandsWeapon' | 
BasePeople | PersonPawn | ADJUST_RELATIVE_HEAD_X | NOT_IN_ORIGINAL | -0.8 | 
BasePeople | PersonPawn | ColemansCrewSkin | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Colemans_Crew' | 
BasePeople | PersonPawn | GibsClass | NOT_IN_ORIGINAL | class'PawnExplosion' | 
BasePeople | PersonPawn | HandsClassEnhanced | NOT_IN_ORIGINAL | "Postal2Extras.P2EHandsWeapon" | 
BasePeople | PersonPawn | HandsClassNormal | NOT_IN_ORIGINAL | "Inventory.HandsWeapon" | 
BasePeople | PersonPawn | UrethraClass | NOT_IN_ORIGINAL | class'NPCUrethraWeapon' | 
BasePeople | PersonPawn | RandomDrops[0] | NOT_IN_ORIGINAL | (DropItem=((DropClass=class'DogTreatPickup')),DropRate=0.1,DropInExpertMode=1) | 
BasePeople | PersonPawn | RandomDrops[1] | NOT_IN_ORIGINAL | (DropItem=((DropClass=class'DonutPickup',DropMesh=(StaticMesh'Timb_mesh.fast_food.donut1_timb',StaticMesh'Timb_mesh.fast_food.donut2_timb',StaticMesh'Timb_mesh.fast_food.donut3_timb',StaticMesh'Timb_mesh.fast_food.donut4_timb',StaticMesh'Timb_mesh.fast_food.donut5_timb',))),DropRate=0.2,DropInExpertMode=1) | 
BasePeople | PersonPawn | RandomDrops[2] | NOT_IN_ORIGINAL | (DropItem=((DropClass=class'PizzaPickup')),DropRate=0.15,DropInExpertMode=1) | 
BasePeople | PersonPawn | RandomDrops[3] | NOT_IN_ORIGINAL | (DropItem=((DropClass=class'FastFoodPickup'),(DropClass=class'PizzaPickup'),(DropClass=class'DonutPickup',DropMesh=(StaticMesh'Timb_mesh.fast_food.donut1_timb',StaticMesh'Timb_mesh.fast_food.donut2_timb',StaticMesh'Timb_mesh.fast_food.donut3_timb',StaticMesh'Timb_mesh.fast_food.donut4_timb',StaticMesh'Timb_mesh.fast_food.donut5_timb',))),DropRate=0.1) | 
BasePeople | PersonPawn | RandomDrops[4] | NOT_IN_ORIGINAL | (DropItem=((DropClass=class'CrackColaPickup')),DropRate=0.05,DropInEnhancedMode=1) | 
BasePeople | PersonPawn | RandomGuns[0] | NOT_IN_ORIGINAL | (Replacements=((RandomWeaponStr="EDStuff.GselectWeapon")),DefaultWeapon=class'PistolWeapon',Chance=0.35) | 
BasePeople | PersonPawn | RandomGuns[1] | NOT_IN_ORIGINAL | (Replacements=((RandomWeaponStr="EDStuff.MP5Weapon_NPC")),DefaultWeapon=class'MachineGunWeapon',Chance=0.25) | 
BasePeople | Police | ActorID | NOT_IN_ORIGINAL | "Cop" | 
BasePeople | Police | bHasRadio | NOT_IN_ORIGINAL | true | 
BasePeople | Police | bFriendWithAuthority | NOT_IN_ORIGINAL | true | 
BasePeople | Police | HealthMax | NOT_IN_ORIGINAL | 140 | 
BasePeople | Police | Psychic | NOT_IN_ORIGINAL | 0.2 | 
BasePeople | Police | Rat | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Police | Compassion | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Police | WarnPeople | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Police | Conscience | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Police | Reactivity | NOT_IN_ORIGINAL | 0.4 | 
BasePeople | Police | Champ | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | Police | Cajones | NOT_IN_ORIGINAL | 0.6 | 
BasePeople | Police | PainThreshold | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Police | Glaucoma | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | Police | Rebel | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Police | Temper | NOT_IN_ORIGINAL | 0.12 | 
BasePeople | Police | WillDodge | NOT_IN_ORIGINAL | 0.3 | 
BasePeople | Police | WillKneel | NOT_IN_ORIGINAL | 0.1 | 
BasePeople | Police | WillUseCover | NOT_IN_ORIGINAL | 0.6 | 
BasePeople | Police | DonutLove | NOT_IN_ORIGINAL | 0.75 | 
BasePeople | Police | Fitness | NOT_IN_ORIGINAL | 0.55 | 
BasePeople | Police | AttackRange | NOT_IN_ORIGINAL | (Min=256,Max=4096) | 
BasePeople | Police | ControllerClass | NOT_IN_ORIGINAL | class'PoliceController' | 
BasePeople | Police | Gang | NOT_IN_ORIGINAL | "Police" | 
BasePeople | Police | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.HandCuffsWeapon') | 
BasePeople | Police | BaseEquipment[1] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.BatonWeapon') | 
BasePeople | Police | BaseEquipment[2] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.PistolWeapon') | 
BasePeople | Police | CloseWeaponIndex | NOT_IN_ORIGINAL | 2 | 
BasePeople | Police | FarWeaponIndex | NOT_IN_ORIGINAL | 3 | 
BasePeople | Police | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.2 | 
BasePeople | Police | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Police | TakesShovelHeadShot | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Police | TakesOnFireDamage | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Police | TakesAnthraxDamage | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Police | TakesShockerDamage | NOT_IN_ORIGINAL | 0.7 | 
BasePeople | Police | Boltons[0] | NOT_IN_ORIGINAL | (bone="cop_badge",staticmesh=staticmesh'boltons.cop_badge',bCanDrop=false) | 
BasePeople | Police | Boltons[1] | NOT_IN_ORIGINAL | (bone="MALE01 spine",StaticMesh=StaticMesh'Boltons_Package.Cop.Gunbelt_M_Avg',bCanDrop=false) | 
BasePeople | Police | InvisiblePistolTex | NOT_IN_ORIGINAL | Shader'AW7Tex.Weapons.InvisiblePistol' | 
BasePeople | Police | VisiblePistolTex | NOT_IN_ORIGINAL | Texture'WeaponSkins.desert_eagle_timb' | 
BasePeople | Protestors | ActorID | NOT_IN_ORIGINAL | "Protestor" | 
BasePeople | Protestors | ControllerClass | NOT_IN_ORIGINAL | class'ProtestorController' | 
BasePeople | Protestors | Boltons[0] | NOT_IN_ORIGINAL | (staticmesh=staticmesh'timb_mesh.items.picket_timb',bCanDrop=true) | 
BasePeople | Protestors | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.PistolWeapon') | 
BasePeople | Protestors | Gang | NOT_IN_ORIGINAL | "Protestors" | 
BasePeople | Protestors | Psychic | NOT_IN_ORIGINAL | 0.15 | 
BasePeople | Protestors | Cajones | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Protestors | Rebel | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Protestors | PainThreshold | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Protestors | ViolenceRankTolerance | NOT_IN_ORIGINAL | 1 | 
BasePeople | Protestors | ExpectedProtestSign | NOT_IN_ORIGINAL | StaticMesh'Timb_mesh.Items.picket_timb' | 
BasePeople | Protestors | DefaultProtestTex | NOT_IN_ORIGINAL | Texture'Timb.picket.protest19' | 
BasePeople | Protestors | ProtestSignClass | NOT_IN_ORIGINAL | "P2R.ProtestSignWeapon" | 
BasePeople | Protestors | bAllowRandomGuns | NOT_IN_ORIGINAL | True | 
BasePeople | RWSProtestors | ActorID | NOT_IN_ORIGINAL | "RWSProtestor" | 
BasePeople | RWSProtestors | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__155__Avg_M_SS_Pants' | 
BasePeople | RWSProtestors | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
BasePeople | RWSProtestors | Glaucoma | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | RWSProtestors | Gang | NOT_IN_ORIGINAL | "RWSProtestors" | 
BasePeople | RWSStaff | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins2.RWS.XX__204__Avg_M_SS_Shorts' | 
BasePeople | RWSStaff | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Shorts' | 
BasePeople | RWSStaff | ChameleonSkins[0] | NOT_IN_ORIGINAL | "ChameleonSkins2.RWS.MW__202__Avg_M_SS_Pants_D" | 
BasePeople | RWSStaff | ChameleonSkins[1] | NOT_IN_ORIGINAL | "ChameleonSkins2.RWS.MW__203__Avg_M_SS_Pants_D" | 
BasePeople | RWSStaff | ChameleonSkins[2] | NOT_IN_ORIGINAL | "ChameleonSkins2.RWS.MW__205__Avg_M_SS_Pants" | 
BasePeople | RWSStaff | ChameleonSkins[3] | NOT_IN_ORIGINAL | "End" | 
BasePeople | RWSStaff | ControllerClass | NOT_IN_ORIGINAL | class'RWSController' | 
BasePeople | RWSStaff | bIsTrained | NOT_IN_ORIGINAL | true | 
BasePeople | RWSStaff | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.PistolWeapon') | 
BasePeople | RWSStaff | BaseEquipment[1] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.MachinegunWeapon') | 
BasePeople | RWSStaff | bPlayerIsFriend | NOT_IN_ORIGINAL | true | 
BasePeople | RWSStaff | Gang | NOT_IN_ORIGINAL | "RWSStaff" | 
BasePeople | RWSStaff | HealthMax | NOT_IN_ORIGINAL | 200 | 
BasePeople | RWSStaff | PainThreshold | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | RWSStaff | Rebel | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | RWSStaff | DamageMult | NOT_IN_ORIGINAL | 2.5 | 
BasePeople | RWSStaff | Cajones | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | RWSStaff | Stomach | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | RWSStaff | Psychic | NOT_IN_ORIGINAL | 0.4 | 
BasePeople | RWSStaff | Glaucoma | NOT_IN_ORIGINAL | 0.3 | 
BasePeople | RWSStaff | FriendDamageThreshold | NOT_IN_ORIGINAL | 170 | 
BasePeople | RWSStaff | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.25 | 
BasePeople | RWSStaff | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.35 | 
BasePeople | RWSStaff | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.4 | 
BasePeople | RWSStaff | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | RWSStaff | TakesShockerDamage | NOT_IN_ORIGINAL | 0.3 | 
BasePeople | RWSStaff | TakesChemDamage | NOT_IN_ORIGINAL | 0.6 | 
BasePeople | RWSStaff | UseChance | NOT_IN_ORIGINAL | 0.75 | 
BasePeople | RWSStaff | Gender | NOT_IN_ORIGINAL | Gender_Male | 
BasePeople | RWSStaff | Tag | NOT_IN_ORIGINAL | "Hat" | 
BasePeople | RWSStaff | BlockMeleeFreq | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | RWSStaff | bAllowRandomGuns | NOT_IN_ORIGINAL | True | 
BasePeople | Rednecks | ActorID | NOT_IN_ORIGINAL | "Redneck" | 
BasePeople | Rednecks | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__154__Avg_M_SS_Pants' | 
BasePeople | Rednecks | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
BasePeople | Rednecks | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.ShotgunWeapon') | 
BasePeople | Rednecks | Gang | NOT_IN_ORIGINAL | "Rednecks" | 
BasePeople | Rednecks | HealthMax | NOT_IN_ORIGINAL | 100 | 
BasePeople | Rednecks | PainThreshold | NOT_IN_ORIGINAL | 0.95 | 
BasePeople | Rednecks | Glaucoma | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | Rednecks | Rebel | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Rednecks | Cajones | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | Rednecks | Stomach | NOT_IN_ORIGINAL | 0.9 | 
BasePeople | Rednecks | Greed | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | Rednecks | ViolenceRankTolerance | NOT_IN_ORIGINAL | 1 | 
BasePeople | Rednecks | TalkWhileFighting | NOT_IN_ORIGINAL | 0.3 | 
BasePeople | Rednecks | TalkBeforeFighting | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | Rednecks | ControllerClass | NOT_IN_ORIGINAL | class'RedneckController' | 
BasePeople | Rednecks | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogRedneck' | 
BasePeople | Rednecks | UseChance | NOT_IN_ORIGINAL | 0.25 | 
BasePeople | Rednecks | Gender | NOT_IN_ORIGINAL | Gender_Male | 
BasePeople | Rednecks | BodyType | NOT_IN_ORIGINAL | Body_Avg | 
BasePeople | Rednecks | Tag | NOT_IN_ORIGINAL | "Mouth" | 
BasePeople | Rednecks | bAllowRandomGuns | NOT_IN_ORIGINAL | True | 
BasePeople | SWAT | ActorID | NOT_IN_ORIGINAL | "SWAT" | 
BasePeople | SWAT | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__159__Big_M_LS_Pants' | 
BasePeople | SWAT | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Big_M_LS_Pants' | 
BasePeople | SWAT | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Robber' | 
BasePeople | SWAT | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.Masked' | 
BasePeople | SWAT | HealthMax | NOT_IN_ORIGINAL | 225 | 
BasePeople | SWAT | Psychic | NOT_IN_ORIGINAL | 0.4 | 
BasePeople | SWAT | Rat | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | SWAT | Temper | NOT_IN_ORIGINAL | 0.35 | 
BasePeople | SWAT | Champ | NOT_IN_ORIGINAL | 0.7 | 
BasePeople | SWAT | Cajones | NOT_IN_ORIGINAL | 0.7 | 
BasePeople | SWAT | Reactivity | NOT_IN_ORIGINAL | 0.75 | 
BasePeople | SWAT | PainThreshold | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | SWAT | Glaucoma | NOT_IN_ORIGINAL | 0.45 | 
BasePeople | SWAT | Rebel | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | SWAT | WillDodge | NOT_IN_ORIGINAL | 0.4 | 
BasePeople | SWAT | WillKneel | NOT_IN_ORIGINAL | 0.2 | 
BasePeople | SWAT | WillUseCover | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | SWAT | Stomach | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | SWAT | Fitness | NOT_IN_ORIGINAL | 0.9 | 
BasePeople | SWAT | Armor | NOT_IN_ORIGINAL | 100 | 
BasePeople | SWAT | ArmorMax | NOT_IN_ORIGINAL | 100 | 
BasePeople | SWAT | AttackRange | NOT_IN_ORIGINAL | (Min=512,Max=4096) | 
BasePeople | SWAT | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.MachineGunWeapon') | 
BasePeople | SWAT | BaseEquipment[1] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.PistolWeapon') | 
BasePeople | SWAT | TalkWhileFighting | NOT_IN_ORIGINAL | 0.1 | 
BasePeople | SWAT | TalkBeforeFighting | NOT_IN_ORIGINAL | 0.1 | 
BasePeople | SWAT | ControllerClass | NOT_IN_ORIGINAL | class'MilitaryController' | 
BasePeople | SWAT | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMaleMilitary' | 
BasePeople | SWAT | Gang | NOT_IN_ORIGINAL | "SWAT" | 
BasePeople | SWAT | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.25 | 
BasePeople | SWAT | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | SWAT | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.35 | 
BasePeople | SWAT | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.4 | 
BasePeople | SWAT | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | SWAT | TakesShockerDamage | NOT_IN_ORIGINAL | 0.1 | 
BasePeople | SWAT | TakesPistolHeadShot | NOT_IN_ORIGINAL | 0.25 | 
BasePeople | SWAT | Boltons[0] | NOT_IN_ORIGINAL | (bone="NODE_Parent",staticmesh=staticmesh'boltons.Swat_Goggles',bCanDrop=false,bAttachToHead=true) | 
BasePeople | SWAT | bNoChamelBoltons | NOT_IN_ORIGINAL | True | 
BasePeople | SWAT | TakesDervishDamage | NOT_IN_ORIGINAL | 0.500000 | 
BasePeople | SWAT | BlockMeleeFreq | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | SWATElite | HealthMax | NOT_IN_ORIGINAL | 225 | 
BasePeople | SWATElite | Psychic | NOT_IN_ORIGINAL | 0.5 | 
BasePeople | SWATElite | Rat | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | SWATElite | Temper | NOT_IN_ORIGINAL | 0.35 | 
BasePeople | SWATElite | Champ | NOT_IN_ORIGINAL | 0.7 | 
BasePeople | SWATElite | Reactivity | NOT_IN_ORIGINAL | 0.75 | 
BasePeople | SWATElite | PainThreshold | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | SWATElite | Glaucoma | NOT_IN_ORIGINAL | 0.45 | 
BasePeople | SWATElite | Rebel | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | SWATElite | WillDodge | NOT_IN_ORIGINAL | 0.4 | 
BasePeople | SWATElite | WillKneel | NOT_IN_ORIGINAL | 0.2 | 
BasePeople | SWATElite | WillUseCover | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | SWATElite | Stomach | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | SWATElite | Fitness | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | SWATElite | Armor | NOT_IN_ORIGINAL | 100 | 
BasePeople | SWATElite | ArmorMax | NOT_IN_ORIGINAL | 100 | 
BasePeople | SWATElite | AttackRange | NOT_IN_ORIGINAL | (Min=512,Max=4096) | 
BasePeople | SWATElite | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.MachineGunWeapon') | 
BasePeople | SWATElite | BaseEquipment[1] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.PistolWeapon') | 
BasePeople | Scientist | ActorID | NOT_IN_ORIGINAL | "Scientist" | 
BasePeople | Scientist | bUsePawnSlider | NOT_IN_ORIGINAL | true | 
BasePeople | Scientist | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__156__Avg_Dude' | 
BasePeople | Scientist | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_Dude' | 
BasePeople | Scientist | bInnocent | NOT_IN_ORIGINAL | true | 
BasePeople | Scientist | bNoChamelBoltons | NOT_IN_ORIGINAL | True | 
BasePeople | Slaughterers | ActorID | NOT_IN_ORIGINAL | "Butcher" | 
BasePeople | Slaughterers | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__157__Avg_M_SS_Pants' | 
BasePeople | Slaughterers | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
BasePeople | Slaughterers | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.PistolWeapon') | 
BasePeople | Slaughterers | Gang | NOT_IN_ORIGINAL | "ButcherGang" | 
BasePeople | Slaughterers | HealthMax | NOT_IN_ORIGINAL | 100 | 
BasePeople | Slaughterers | PainThreshold | NOT_IN_ORIGINAL | 0.95 | 
BasePeople | Slaughterers | Rebel | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Slaughterers | Cajones | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Slaughterers | Stomach | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Slaughterers | ViolenceRankTolerance | NOT_IN_ORIGINAL | 1 | 
BasePeople | Slaughterers | bNoChamelBoltons | NOT_IN_ORIGINAL | True | 
BasePeople | Slaughterers | bAllowRandomGuns | NOT_IN_ORIGINAL | True | 
BasePeople | SuicideBomber | TimedMarkerMade | NOT_IN_ORIGINAL | class'SuicideBomberMarker' | 
BasePeople | ThroatBloodSpoutFeeder | Acceleration | NOT_IN_ORIGINAL | (Z=-300.000000) | 
BasePeople | ThroatBloodSpoutFeeder | UseColorScale | NOT_IN_ORIGINAL | True | 
BasePeople | ThroatBloodSpoutFeeder | FadeOut | NOT_IN_ORIGINAL | True | 
BasePeople | ThroatBloodSpoutFeeder | FadeInEndTime | NOT_IN_ORIGINAL | 0.300000 | 
BasePeople | ThroatBloodSpoutFeeder | FadeIn | NOT_IN_ORIGINAL | True | 
BasePeople | ThroatBloodSpoutFeeder | MaxParticles | NOT_IN_ORIGINAL | 20 | 
BasePeople | ThroatBloodSpoutFeeder | UseSizeScale | NOT_IN_ORIGINAL | True | 
BasePeople | ThroatBloodSpoutFeeder | SizeScaleRepeats | NOT_IN_ORIGINAL | 3.000000 | 
BasePeople | ThroatBloodSpoutFeeder | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=4.000000,Max=7.000000)) | 
BasePeople | ThroatBloodSpoutFeeder | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
BasePeople | ThroatBloodSpoutFeeder | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodchunks1' | Texture'Engine.S_Emitter'
BasePeople | ThroatBloodSpoutFeeder | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=1.500000) | 
BasePeople | ThroatBloodSpoutFeeder | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-30.000000,Max=30.000000)) | 
BasePeople | ThroatBloodSpoutFeeder | Name | NOT_IN_ORIGINAL | "SpriteEmitterThroat126" | 
BasePeople | ThroatBloodSpoutFeeder | FadeOutStartTime | NOT_IN_ORIGINAL | 1.100000 | 
BasePeople | ThroatBloodSpoutFeeder | SpinParticles | NOT_IN_ORIGINAL | True | 
BasePeople | ThroatBloodSpoutFeeder | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
BasePeople | ThroatBloodSpoutFeeder | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
BasePeople | ThroatBloodSpoutFeeder | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
BasePeople | ThroatBloodSpoutFeeder | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
BasePeople | ThroatBloodSpoutFeeder | SecondsBeforeInactive | NOT_IN_ORIGINAL | 90.000000 | 
BasePeople | ThroatBloodSpoutFeeder | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
BasePeople | ThroatBloodSpoutFeeder | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
BasePeople | TorsoGuts | RelativeRotation | NOT_IN_ORIGINAL | (Pitch=0) | 
BasePeople | TorsoGuts | DrawScale3D | VALUE_DIFF | (X=0.100000) | (X=0.100000,Y=1.000000,Z=1.000000)
BasePeople | ZFloatBlast | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
BasePeople | ZFloatBlast | Acceleration | NOT_IN_ORIGINAL | (Z=100.000000) | 
BasePeople | ZFloatBlast | UseColorScale | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatBlast | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
BasePeople | ZFloatBlast | FadeOut | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatBlast | FadeInEndTime | NOT_IN_ORIGINAL | 0.200000 | 
BasePeople | ZFloatBlast | FadeIn | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatBlast | MaxParticles | NOT_IN_ORIGINAL | 12 | 
BasePeople | ZFloatBlast | StartLocationOffset | NOT_IN_ORIGINAL | (Z=-30.000000) | 
BasePeople | ZFloatBlast | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-45.000000,Max=45.000000),Y=(Min=-45.000000,Max=45.000000),Z=(Min=-5.000000,Max=5.000000)) | 
BasePeople | ZFloatBlast | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.400000,Max=0.600000)) | 
BasePeople | ZFloatBlast | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
BasePeople | ZFloatBlast | UseSizeScale | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatBlast | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=140.000000,Max=180.000000)) | 
BasePeople | ZFloatBlast | DrawStyle | NOT_IN_ORIGINAL | PTDS_Darken | 
BasePeople | ZFloatBlast | Texture | VALUE_DIFF | Texture'nathans.Skins.bigfluidripple' | Texture'Engine.S_Emitter'
BasePeople | ZFloatBlast | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
BasePeople | ZFloatBlast | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
BasePeople | ZFloatBlast | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatBlast | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.600000,Max=0.700000) | 
BasePeople | ZFloatBlast | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000)) | 
BasePeople | ZFloatBlast | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Max=1.500000)) | 
BasePeople | ZFloatBlast | Name | NOT_IN_ORIGINAL | "SpriteEmitter88" | 
BasePeople | ZFloatBlast | SpinParticles | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatBlast | SpinCCWorCW | NOT_IN_ORIGINAL | (X=1.000000) | 
BasePeople | ZFloatBlast | UniformSize | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatRevive | LowFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=-1.000000,Max=1.000000)) | 
BasePeople | ZFloatRevive | LowFrequencyPoints | NOT_IN_ORIGINAL | 5 | 
BasePeople | ZFloatRevive | HighFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=1.000000,Max=3.000000)) | 
BasePeople | ZFloatRevive | UseColorScale | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatRevive | ColorScaleRepeats | NOT_IN_ORIGINAL | 1.000000 | 
BasePeople | ZFloatRevive | FadeOut | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatRevive | MaxParticles | NOT_IN_ORIGINAL | 30 | 
BasePeople | ZFloatRevive | UseSizeScale | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatRevive | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=2.000000,Max=5.000000),Y=(Min=15.000000,Max=30.000000)) | 
BasePeople | ZFloatRevive | Texture | VALUE_DIFF | Texture'nathans.Skins.waterblobs' | Texture'Engine.S_Emitter'
BasePeople | ZFloatRevive | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
BasePeople | ZFloatRevive | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-80.000000,Max=80.000000),Y=(Min=-80.000000,Max=80.000000),Z=(Min=-80.000000,Max=80.000000)) | 
BasePeople | ZFloatRevive | Name | NOT_IN_ORIGINAL | "SpriteEmitter96" | 
BasePeople | ZFloatRevive | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-5.000000,Max=5.000000)) | 
BasePeople | ZFloatRevive | SpinParticles | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatRevive | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
BasePeople | ZFloatRevive | DrawStyle | NOT_IN_ORIGINAL | PTDS_Darken | 
BasePeople | ZFloatRevive | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
BasePeople | ZFloatRevive | FadeOutStartTime | NOT_IN_ORIGINAL | 0.600000 | 
BasePeople | ZFloatRevive | FadeInEndTime | NOT_IN_ORIGINAL | 0.400000 | 
BasePeople | ZFloatRevive | FadeIn | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatRevive | StartLocationShape | NOT_IN_ORIGINAL | PTLS_Sphere | 
BasePeople | ZFloatRevive | SphereRadiusRange | NOT_IN_ORIGINAL | (Min=15.000000,Max=15.000000) | 
BasePeople | ZFloatRevive | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
BasePeople | ZFloatRevive | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
BasePeople | ZFloatRevive | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatRevive | StartVelocityRadialRange | NOT_IN_ORIGINAL | (Min=-30.000000,Max=-40.000000) | 
BasePeople | ZFloatRevive | GetVelocityDirectionFrom | NOT_IN_ORIGINAL | PTVD_AddRadial | 
BasePeople | ZFloatStart | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
BasePeople | ZFloatStart | Acceleration | NOT_IN_ORIGINAL | (Z=100.000000) | 
BasePeople | ZFloatStart | UseColorScale | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatStart | FadeOutStartTime | NOT_IN_ORIGINAL | 1.000000 | 
BasePeople | ZFloatStart | FadeOut | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatStart | FadeInEndTime | NOT_IN_ORIGINAL | 0.500000 | 
BasePeople | ZFloatStart | FadeIn | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatStart | MaxParticles | NOT_IN_ORIGINAL | 6 | 
BasePeople | ZFloatStart | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-5.000000,Max=5.000000)) | 
BasePeople | ZFloatStart | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
BasePeople | ZFloatStart | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
BasePeople | ZFloatStart | UseSizeScale | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatStart | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=105.000000,Max=110.000000)) | 
BasePeople | ZFloatStart | DrawStyle | NOT_IN_ORIGINAL | PTDS_Darken | 
BasePeople | ZFloatStart | Texture | VALUE_DIFF | Texture'nathans.Skins.bigfluidripple' | Texture'Engine.S_Emitter'
BasePeople | ZFloatStart | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
BasePeople | ZFloatStart | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
BasePeople | ZFloatStart | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatStart | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=2.000000) | 
BasePeople | ZFloatStart | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000)) | 
BasePeople | ZFloatStart | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Max=1.500000)) | 
BasePeople | ZFloatStart | Name | NOT_IN_ORIGINAL | "SpriteEmitter94" | 
BasePeople | ZFloatStart | SpinParticles | NOT_IN_ORIGINAL | True | 
BasePeople | ZFloatStart | SpinCCWorCW | NOT_IN_ORIGINAL | (X=1.000000) | 
BasePeople | ZFloatStart | UniformSize | NOT_IN_ORIGINAL | True | 
BasePeople | Zealot | ActorID | NOT_IN_ORIGINAL | "Zealot" | 
BasePeople | Zealot | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.XX__161__Avg_M_SS_Pants' | 
BasePeople | Zealot | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
BasePeople | Zealot | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.MachinegunWeapon') | 
BasePeople | Zealot | Gang | NOT_IN_ORIGINAL | "DaveGang" | 
BasePeople | Zealot | Psychic | NOT_IN_ORIGINAL | 0.4 | 
BasePeople | Zealot | HealthMax | NOT_IN_ORIGINAL | 100 | 
BasePeople | Zealot | PainThreshold | NOT_IN_ORIGINAL | 0.95 | 
BasePeople | Zealot | Glaucoma | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | Zealot | Rebel | NOT_IN_ORIGINAL | 1.0 | 
BasePeople | Zealot | Cajones | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | Zealot | Stomach | NOT_IN_ORIGINAL | 0.9 | 
BasePeople | Zealot | Greed | NOT_IN_ORIGINAL | 0.8 | 
BasePeople | Zealot | ViolenceRankTolerance | NOT_IN_ORIGINAL | 1 | 
BasePeople | Zealot | bNoChamelBoltons | NOT_IN_ORIGINAL | True | 
BasePeople | Zealot | BlockMeleeFreq | NOT_IN_ORIGINAL | 0.25 | 
BasePeople | Zealot | bAllowRandomGuns | NOT_IN_ORIGINAL | True | 
EDStuff | AxeWeapon | ShakeOffsetTime | VALUE_DIFF | 6.000000 | 2.000000
EDStuff | AxeWeapon | FireOffset | VALUE_DIFF | (X=0.000000,Z=0.000000) | (Y=-1.000000)
EDStuff | BaliWeapon | ShakeOffsetTime | VALUE_DIFF | 6.000000 | 2.000000
EDStuff | BaliWeapon | FireOffset | VALUE_DIFF | (X=0.000000,Z=0.000000) | (Y=-1.000000)
EDStuff | BetaShotgunAttachment | MuzzleRotationOffset | NOT_IN_ORIGINAL | (Pitch=0,Yaw=0,Roll=0) | 
EDStuff | BetaShotgunAttachment | MuzzleOffset | VALUE_DIFF | (X=75.000000,Y=0.000000,Z=5.000000) | (X=75.000000,Z=5.000000)
EDStuff | BetaShotgunPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=2,Max=5) | (Min=0.000000,Max=0.000000)
EDStuff | BetaShotgunWeapon | Mesh | VALUE_DIFF | Mesh'ED_Weapons.Hidden_Shotgun' | SkeletalMesh'ED_Weapons.Hidden_Shotgun'
EDStuff | BetaShotgunWeapon | ShakeOffsetMag | VALUE_DIFF | (X=20.0,Y=4.0,Z=4.0) | (X=20.000000,Y=4.000000,Z=4.000000)
EDStuff | BetaShotgunWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
EDStuff | BetaShotgunWeapon | ShakeOffsetTime | VALUE_DIFF | 2.5 | 2.000000
EDStuff | BetaShotgunWeapon | ShakeRotMag | VALUE_DIFF | (X=400.0,Y=50.0,Z=50.0) | (X=400.000000,Y=50.000000,Z=50.000000)
EDStuff | BetaShotgunWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
EDStuff | BetaShotgunWeapon | ThirdPersonRelativeLocation | VALUE_DIFF | (X=14,Z=1) | (X=14.000000,Z=1.000000)
EDStuff | BetaShotgunWeapon | PlayerViewOffset | VALUE_DIFF | (X=-2.5,Z=-7.5,Y=-0.75) | (X=-2.500000,Y=-0.750000,Z=-7.500000)
EDStuff | BetaShotgunWeapon | MFRelativeLocation | VALUE_DIFF | (X=-73,Y=-3.5,Z=0) | (X=-73.000000,Y=-3.500000)
EDStuff | BetaShotgunWeapon | MFScale[0] | VALUE_DIFF | (Min=1.3,Max=1.3) | (Min=271702147504863514198016.000000,Max=0.000000)
EDStuff | BetaShotgunWeapon | MFSizeRange[0] | VALUE_DIFF | (Min=25,Max=30) | (Min=0.000000,Max=0.000000)
EDStuff | BetaShotgunWeapon | MFLifetime[0] | VALUE_DIFF | (Min=0.05,Max=0.05) | (Min=-107552792.000000,Max=0.000000)
EDStuff | BetaShotgunWeapon | MFScale[1] | VALUE_DIFF | (Min=2.2,Max=2.2) | (Min=-107552792.000000,Max=0.000000)
EDStuff | BetaShotgunWeapon | MFSizeRange[1] | VALUE_DIFF | (Min=50,Max=60) | (Min=0.000000,Max=0.000000)
EDStuff | BetaShotgunWeapon | MFLifetime[1] | VALUE_DIFF | (Min=0.05,Max=0.05) | (Min=-107552792.000000,Max=0.000000)
EDStuff | BetaShotgunWeapon | CatRelativeLocation | VALUE_DIFF | (X=-70,Y=-8,Z=0) | (X=-70.000000,Y=-8.000000)
EDStuff | DynamiteSparkler | FadeOut | NOT_IN_ORIGINAL | True | 
EDStuff | DynamiteSparkler | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
EDStuff | DynamiteSparkler | MaxParticles | NOT_IN_ORIGINAL | 20 | 
EDStuff | DynamiteSparkler | StartLocationOffset | NOT_IN_ORIGINAL | (Y=9.000000) | 
EDStuff | DynamiteSparkler | UseSizeScale | NOT_IN_ORIGINAL | True | 
EDStuff | DynamiteSparkler | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=6.000000,Max=12.000000)) | 
EDStuff | DynamiteSparkler | UniformSize | NOT_IN_ORIGINAL | True | 
EDStuff | DynamiteSparkler | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
EDStuff | DynamiteSparkler | Texture | VALUE_DIFF | Texture'xPatchTex.FX.FuseSparkler' | Texture'Engine.S_Emitter'
EDStuff | DynamiteSparkler | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
EDStuff | DynamiteSparkler | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
EDStuff | DynamiteSparkler | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
EDStuff | DynamiteSparkler | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.100000,Max=0.200000) | 
EDStuff | DynamiteSparkler | StartVelocityRange | NOT_IN_ORIGINAL | (Y=(Min=0.0,Max=125.0),Z=(Min=0.0,Max=-75.0)) | 
EDStuff | DynamiteSparkler | VelocityLossRange | NOT_IN_ORIGINAL | (Y=(Min=5.0,Max=5.0),Z=(Min=5.0,Max=5.0)) | 
EDStuff | DynamiteSparkler | Name | NOT_IN_ORIGINAL | "SpriteEmitter67" | 
EDStuff | DynamiteWeapon | PlayerViewOffset | VALUE_DIFF | (X=1.000000,Z=-16.000000,Y=0.000000) | (X=1.000000,Z=-16.000000)
EDStuff | GSelectAttachment | CatOffset | VALUE_DIFF | (X=24.000000,Y=0.000000,Z=10.000000) | (X=24.000000,Z=10.000000)
EDStuff | GSelectPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=10,Max=20) | (Min=0.000000,Max=0.000000)
EDStuff | GSelectWeapon | FireMode | NOT_IN_ORIGINAL | FM_Semi | 
EDStuff | GSelectWeapon | ShakeRotMag | VALUE_DIFF | (X=120.0,Y=30.0,Z=30.0) | (X=120.000000,Y=30.000000,Z=30.000000)
EDStuff | GSelectWeapon | ShakeOffsetMag | VALUE_DIFF | (X=3.0,Y=2.5,Z=2.5) | (X=3.000000,Y=2.500000,Z=2.500000)
EDStuff | GSelectWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
EDStuff | GSelectWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
EDStuff | GSelectWeapon | PlayerViewOffset | VALUE_DIFF | (X=0.000000,Y=0.00,Z=-8.000000) | (Z=-8.000000)
EDStuff | GSelectWeapon | MFRelativeLocation | NOT_IN_ORIGINAL | (X=0,Y=0,Z=0) | 
EDStuff | GSelectWeapon | CatRelativeLocation | VALUE_DIFF | (X=0,Y=-2,Z=0) | (Y=-2.000000)
EDStuff | GSelectWeapon | CatRelativeRotation | VALUE_DIFF | (Pitch=33000,Yaw=0,Roll=-16384) | (Pitch=33000,Roll=-16384)
EDStuff | GSelectWeapon | SlideSnapSound | NOT_IN_ORIGINAL | Sound'EDWeaponSounds.Pistol.Glock_slidesnap' | 
EDStuff | GrenadeLauncherAttachment | CatOffset | VALUE_DIFF | (X=52.000000,Y=-2,Z=11.000000) | (X=52.000000,Y=-2.000000,Z=11.000000)
EDStuff | GrenadeLauncherPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=2.000000,Max=5.000000) | (Min=0.000000,Max=0.000000)
EDStuff | GrenadeLauncherWeapon | ShakeOffsetTime | VALUE_DIFF | 2.200000 | 2.000000
EDStuff | GrenadeLauncherWeapon | MFClass | NOT_IN_ORIGINAL | class'EDPistolPuff' | 
EDStuff | GrenadeLauncherWeapon | MFRelativeLocation | NOT_IN_ORIGINAL | (X=0,Y=0,Z=0) | 
EDStuff | GrenadeLauncherWeapon | CatRelativeLocation | VALUE_DIFF | (X=0,Y=-0.7,Z=15) | (Y=-0.700000,Z=15.000000)
EDStuff | GrenadeLauncherWeapon | CatRelativeRotation | VALUE_DIFF | (Pitch=16384,Yaw=0,Roll=-16384) | (Pitch=16384,Roll=-16384)
EDStuff | GrenadeLauncherWeapon | AttachLocation | VALUE_DIFF | (X=-3.3,Y=1.96,Z=-3) | (X=-3.300000,Y=1.960000,Z=-3.000000)
EDStuff | GrenadeLauncherWeapon | AttachLocation2 | VALUE_DIFF | (X=-5,Y=4,Z=-3) | (X=-5.000000,Y=4.000000,Z=-3.000000)
EDStuff | GrenadeLauncherWeapon | GrenadeRotation | VALUE_DIFF | (Pitch=0,Yaw=16384,Roll=-16384) | (Yaw=16384,Roll=-16384)
EDStuff | MP5Pickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=15,Max=30) | (Min=0.000000,Max=0.000000)
EDStuff | MP5Weapon | ShakeRotMag | VALUE_DIFF | (X=60.0,Y=15.0,Z=15.0) | (X=60.000000,Y=15.000000,Z=15.000000)
EDStuff | MP5Weapon | ShakeOffsetMag | VALUE_DIFF | (X=3.0,Y=2.5,Z=2.5) | (X=3.000000,Y=2.500000,Z=2.500000)
EDStuff | MP5Weapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
EDStuff | MP5Weapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
EDStuff | MP5Weapon | PlayerViewOffset | VALUE_DIFF | (X=0.000000,Y=0.300000,Z=-7) | (Y=0.300000,Z=-7.000000)
EDStuff | MP5Weapon | ThirdPersonRelativeLocation | VALUE_DIFF | (X=1) | (X=1.000000)
EDStuff | MP5Weapon | MFRelativeLocation | NOT_IN_ORIGINAL | (X=0,Y=0,Z=0) | 
EDStuff | MP5Weapon | MFScale[0] | VALUE_DIFF | (Min=0.25,Max=0.75) | (Min=0.000000,Max=0.000000)
EDStuff | MP5Weapon | MFSizeRange[0] | VALUE_DIFF | (Min=15,Max=20) | (Min=0.000000,Max=0.000000)
EDStuff | MP5Weapon | MFLifetime[0] | VALUE_DIFF | (Min=0.07,Max=0.07) | (Min=190435465470410752.000000,Max=0.000000)
EDStuff | MP5Weapon | CatRelativeLocation | VALUE_DIFF | (X=1,Y=-3,Z=-2) | (X=1.000000,Y=-3.000000,Z=-2.000000)
EDStuff | MP5Weapon_NPC | ShellClass | NOT_IN_ORIGINAL | Class'Postal2Game.P2Shell_9mm' | 
EDStuff | ShearsWeapon | ShakeOffsetTime | VALUE_DIFF | 6.000000 | 2.000000
EDStuff | ShearsWeapon | FireOffset | VALUE_DIFF | (X=0.000000,Z=0.000000) | (Y=-1.000000)
EDStuff | ShearsWeapon | PlayerViewOffset | VALUE_DIFF | (X=-2,Y=0,Z=-20) | (X=-2.000000,Z=-20.000000)
EDStuff | ShearsWeapon | ThirdPersonRelativeLocation | VALUE_DIFF | (Z=4) | (Z=4.000000)
Editor | ConeBuilder | GroupName | VALUE_DIFF | Cone | "Cone"
Editor | CubeBuilder | GroupName | VALUE_DIFF | Cube | "Cube"
Editor | CylinderBuilder | GroupName | VALUE_DIFF | Cylinder | "Cylinder"
Editor | EditorEngine | Bad | VALUE_DIFF | Bad | Texture'Editor.Bad'
Editor | EditorEngine | Bkgnd | VALUE_DIFF | Bkgnd | Texture'Editor.Bkgnd'
Editor | EditorEngine | BkgndHi | VALUE_DIFF | BkgndHi | Texture'Editor.BkgndHi'
Editor | EditorEngine | MaterialArrow | VALUE_DIFF | MaterialArrow | Texture'Editor.MaterialArrow'
Editor | EditorEngine | MaterialBackdrop | VALUE_DIFF | MaterialBackdrop | Texture'Editor.MaterialBackdrop'
Editor | EditorEngine | BadHighlight | VALUE_DIFF | BadHighlight | Texture'Editor.BadHighlight'
Editor | EditorEngine | GridSize | VALUE_DIFF | (X=16,Y=16,Z=16) | (X=16.000000,Y=16.000000,Z=16.000000)
Editor | FractalTextureFactory | Class | NOT_IN_ORIGINAL | WetTexture | 
Editor | LinearStairBuilder | GroupName | VALUE_DIFF | LinearStair | "LinearStair"
Editor | SheetBuilder | Axis | NOT_IN_ORIGINAL | SHEETAXIS_FloorCeiling | 
Editor | SheetBuilder | GroupName | VALUE_DIFF | Sheet | "Sheet"
Editor | TerrainBuilder | GroupName | VALUE_DIFF | Terrain | "Terrain"
Editor | TetrahedronBuilder | GroupName | VALUE_DIFF | Tetrahedron | "Tetrahedron"
Editor | VolumetricBuilder | GroupName | VALUE_DIFF | Volumetric | "Volumetric"
Engine | AIController | MinHitWall | VALUE_DIFF | -0.5f | -0.500000
Engine | AIScript | Texture | VALUE_DIFF | S_AIScript | Texture'Engine.S_AIScript'
Engine | ActionMoveCamera | PathStyle | NOT_IN_ORIGINAL | PATHSTYLE_Linear | 
Engine | Actor | Texture | VALUE_DIFF | S_Actor | Texture'Engine.S_Actor'
Engine | Actor | DrawScale3D | VALUE_DIFF | (X=1,Y=1,Z=1) | (X=1.000000,Y=1.000000,Z=1.000000)
Engine | AmbientSound | Texture | VALUE_DIFF | S_Ambient | Texture'Engine.S_Ambient'
Engine | Ammo | Texture | VALUE_DIFF | Engine.S_Ammo | Texture'Engine.S_Ammo'
Engine | AnimNotify_Effect | DrawScale3D | VALUE_DIFF | (X=1,Y=1,Z=1) | (X=1.000000,Y=1.000000,Z=1.000000)
Engine | Brush | MainScale | VALUE_DIFF | (Scale=(X=1,Y=1,Z=1),SheerRate=0,SheerAxis=SHEER_None) | (Scale=(X=0.000000,Y=1.000000,Z=1.000000),SheerRate=1.000000)
Engine | Brush | PostScale | VALUE_DIFF | (Scale=(X=1,Y=1,Z=1),SheerRate=0,SheerAxis=SHEER_None) | (Scale=(X=0.000000,Y=1.000000,Z=1.000000),SheerRate=1.000000)
Engine | Brush | TempScale | VALUE_DIFF | (Scale=(X=1,Y=1,Z=1),SheerRate=0,SheerAxis=SHEER_None) | (Scale=(X=0.000000,Y=1.000000,Z=1.000000),SheerRate=1.000000)
Engine | Camera | Texture | VALUE_DIFF | S_Camera | Texture'Engine.S_Camera'
Engine | Camera | bDirectional | VALUE_DIFF | 1 | True
Engine | CameraOverlay | OverlayColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Engine | Canvas | DrawColor | VALUE_DIFF | (R=127,G=127,B=127,A=255) | (B=127,G=127,R=127,A=255)
Engine | ColorModifier | Color | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Engine | Combiner | AlphaOperation | NOT_IN_ORIGINAL | AO_Use_Mask | 
Engine | Controller | MinHitWall | VALUE_DIFF | -1.f | -1.000000
Engine | CubemapMaker | Rotations[0] | VALUE_DIFF | (pitch=0,yaw=0,roll=16384) | (Roll=16384)
Engine | CubemapMaker | Rotations[1] | VALUE_DIFF | (pitch=0,yaw=32768,roll=-16384) | (Yaw=32768,Roll=-16384)
Engine | CubemapMaker | Rotations[2] | VALUE_DIFF | (pitch=0,yaw=16384,roll=32768) | (Yaw=16384,Roll=32768)
Engine | CubemapMaker | Rotations[3] | VALUE_DIFF | (pitch=0,yaw=-16384,roll=0) | (Yaw=-16384)
Engine | CubemapMaker | Rotations[4] | VALUE_DIFF | (pitch=16384,yaw=0,roll=16384) | (Pitch=16384,Roll=16384)
Engine | DecorationList | Texture | VALUE_DIFF | S_DecorationList | Texture'Engine.S_DecorationList'
Engine | DefaultPhysicsVolume | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Engine | Door | Texture | VALUE_DIFF | S_Door | Texture'Engine.S_Door'
Engine | Door | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Engine | Effects | Physics | NOT_IN_ORIGINAL | PHYS_None | 
Engine | Effects | CollisionRadius | NOT_IN_ORIGINAL | +0.00000 | 
Engine | Effects | CollisionHeight | NOT_IN_ORIGINAL | +0.00000 | 
Engine | Effects | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Engine | Emitter | Texture | VALUE_DIFF | S_Emitter | Texture'Engine.S_Emitter'
Engine | Engine | C_WorldBox | VALUE_DIFF | (R=0,G=0,B=107,A=255) | (B=107,A=255)
Engine | Engine | C_GroundPlane | VALUE_DIFF | (R=0,G=0,B=63,A=255) | (B=63,A=255)
Engine | Engine | C_GroundHighlight | VALUE_DIFF | (R=0,G=0,B=127,A=255) | (B=127,A=255)
Engine | Engine | C_BrushWire | VALUE_DIFF | (R=255,G=63,B=63,A=255) | (B=63,G=63,R=255,A=255)
Engine | Engine | C_Pivot | VALUE_DIFF | (R=0,G=255,B=0,A=255) | (G=255,A=255)
Engine | Engine | C_Select | VALUE_DIFF | (R=0,G=0,B=127,A=255) | (B=127,A=255)
Engine | Engine | C_AddWire | VALUE_DIFF | (R=127,G=127,B=255,A=255) | (B=255,G=127,R=127,A=255)
Engine | Engine | C_SubtractWire | VALUE_DIFF | (R=255,G=192,B=63,A=255) | (B=63,G=192,R=255,A=255)
Engine | Engine | C_GreyWire | VALUE_DIFF | (R=163,G=163,B=163,A=255) | (B=163,G=163,R=163,A=255)
Engine | Engine | C_Invalid | VALUE_DIFF | (R=163,G=163,B=163,A=255) | (B=163,G=163,R=163,A=255)
Engine | Engine | C_ActorWire | VALUE_DIFF | (R=127,G=63,B=0,A=255) | (G=63,R=127,A=255)
Engine | Engine | C_ActorHiWire | VALUE_DIFF | (R=255,G=127,B=0,A=255) | (G=127,R=255,A=255)
Engine | Engine | C_White | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Engine | Engine | C_SemiSolidWire | VALUE_DIFF | (R=127,G=255,B=0,A=255) | (G=255,R=127,A=255)
Engine | Engine | C_NonSolidWire | VALUE_DIFF | (R=63,G=192,B=32,A=255) | (B=32,G=192,R=63,A=255)
Engine | Engine | C_WireGridAxis | VALUE_DIFF | (R=119,G=119,B=119,A=255) | (B=119,G=119,R=119,A=255)
Engine | Engine | C_ActorArrow | VALUE_DIFF | (R=163,G=0,B=0,A=255) | (R=163,A=255)
Engine | Engine | C_ScaleBox | VALUE_DIFF | (R=151,G=67,B=11,A=255) | (B=11,G=67,R=151,A=255)
Engine | Engine | C_ScaleBoxHi | VALUE_DIFF | (R=223,G=149,B=157,A=255) | (B=157,G=149,R=223,A=255)
Engine | Engine | C_Mover | VALUE_DIFF | (R=255,G=0,B=255,A=255) | (B=255,R=255,A=255)
Engine | Engine | C_OrthoBackground | VALUE_DIFF | (R=163,G=163,B=163,A=255) | (B=163,G=163,R=163,A=255)
Engine | Engine | C_Current | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
Engine | Engine | C_BrushVertex | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
Engine | Engine | C_BrushSnap | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
Engine | Engine | C_Black | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
Engine | Engine | C_Mask | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
Engine | Engine | C_WireBackground | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
Engine | Engine | C_ZoneWire | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
Engine | Engine | C_StaticMesh | VALUE_DIFF | (R=0,G=255,B=255,A=255) | (B=255,G=255,A=255)
Engine | Engine | C_VolumeBrush | VALUE_DIFF | (R=255,G=196,B=225,A=255) | (B=225,G=196,R=255,A=255)
Engine | Engine | C_AnimMesh | VALUE_DIFF | (R=221,G=221,B=28,A=255) | (B=28,G=221,R=221,A=255)
Engine | Engine | C_ConstraintLine | VALUE_DIFF | (R=0,G=255,B=0,A=255) | (G=255,A=255)
Engine | Engine | C_TerrainWire | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Engine | Engine | C_ExplodableActor | VALUE_DIFF | (R=255,G=128,A=255) | (G=128,R=255,A=255)
Engine | Engine | C_DayBlocker | VALUE_DIFF | (R=132,G=132,B=132,A=255) | (B=132,G=132,R=132,A=255)
Engine | FadeColor | ColorFadeType | NOT_IN_ORIGINAL | FC_Linear | 
Engine | FinalBlend | FrameBufferBlending | NOT_IN_ORIGINAL | FB_Overwrite | 
Engine | FluidSurfaceInfo | Texture | VALUE_DIFF | S_FluidSurfaceInfo | Texture'Engine.S_FluidSurfaceInfo'
Engine | FluidSurfaceInfo | FluidNoiseStrength | VALUE_DIFF | (Min=-100,Max=100) | (Min=0.000000,Max=0.000000)
Engine | Fragment | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Engine | GameReplicationInfo | FlagState[0] | NOT_IN_ORIGINAL | FLAG_Home | 
Engine | GameReplicationInfo | FlagState[1] | NOT_IN_ORIGINAL | FLAG_Home | 
Engine | HUD | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Engine | InterpolationPoint | Skins[0] | VALUE_DIFF | InterpCamera_Tex | Texture'Engine.InterpCamera_Tex'
Engine | Inventory | DrawType | NOT_IN_ORIGINAL | DT_None | 
Engine | Inventory | Physics | NOT_IN_ORIGINAL | PHYS_None | 
Engine | JumpPad | JumpVelocity | VALUE_DIFF | (x=0.0,y=0.0,z=1200.0) | (Z=1200.000000)
Engine | KBSJoint | Texture | VALUE_DIFF | S_KBSJoint | Texture'Engine.S_KBSJoint'
Engine | KCarWheelJoint | Texture | VALUE_DIFF | S_KCarWheelJoint | Texture'Engine.S_KCarWheelJoint'
Engine | KConeLimit | Texture | VALUE_DIFF | S_KConeLimit | Texture'Engine.S_KConeLimit'
Engine | KConstraint | KPos1 | NOT_IN_ORIGINAL | (X=0,Y=0,Z=0) | 
Engine | KConstraint | KPriAxis1 | VALUE_DIFF | (X=1,Y=0,Z=0) | (X=1.000000)
Engine | KConstraint | KSecAxis1 | VALUE_DIFF | (X=0,Y=1,Z=0) | (Y=1.000000)
Engine | KConstraint | KPos2 | NOT_IN_ORIGINAL | (X=0,Y=0,Z=0) | 
Engine | KConstraint | KPriAxis2 | VALUE_DIFF | (X=1,Y=0,Z=0) | (X=1.000000)
Engine | KConstraint | KSecAxis2 | VALUE_DIFF | (X=0,Y=1,Z=0) | (Y=1.000000)
Engine | KConstraint | Texture | VALUE_DIFF | S_KConstraint | Texture'Engine.S_KConstraint'
Engine | KHinge | KHingeType | NOT_IN_ORIGINAL | HT_Normal | 
Engine | KHinge | Texture | VALUE_DIFF | S_KHinge | Texture'Engine.S_KHinge'
Engine | KVehicle | ExitPos | NOT_IN_ORIGINAL | (X=0,Y=0,Z=0) | 
Engine | KVehicle | ExitRot | NOT_IN_ORIGINAL | () | 
Engine | KVehicle | DrivePos | NOT_IN_ORIGINAL | (X=0,Y=0,Z=0) | 
Engine | KVehicle | DriveRot | NOT_IN_ORIGINAL | () | 
Engine | KarmaParamsRBFull | KCOMOffset | NOT_IN_ORIGINAL | (X=0,Y=0,Z=0) | 
Engine | Keypoint | Texture | VALUE_DIFF | S_Keypoint | Texture'Engine.S_Keypoint'
Engine | Ladder | Texture | VALUE_DIFF | S_Ladder | Texture'Engine.S_Ladder'
Engine | LadderVolume | ClimbDir | VALUE_DIFF | (X=+0.0,Y=+0.0,Z=+1.0) | (Z=1.000000)
Engine | LevelInfo | DefaultTexture | VALUE_DIFF | DefaultTexture | Texture'Engine.DefaultTexture'
Engine | LevelInfo | WireframeTexture | VALUE_DIFF | WireframeTexture | Texture'Engine.WireframeTexture'
Engine | LevelInfo | WhiteSquareTexture | VALUE_DIFF | WhiteSquareTexture | Texture'Engine.WhiteSquareTexture'
Engine | LevelInfo | LargeVertex | VALUE_DIFF | LargeVertex | Texture'Engine.LargeVertex'
Engine | LiftCenter | Texture | VALUE_DIFF | S_LiftCenter | Texture'Engine.S_LiftCenter'
Engine | LiftCenter | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Engine | LiftExit | Texture | VALUE_DIFF | S_LiftExit | Texture'Engine.S_LiftExit'
Engine | Light | Texture | VALUE_DIFF | S_Light | Texture'Engine.S_Light'
Engine | LineOfSightTrigger | Texture | VALUE_DIFF | S_LineOfSightTrigger | Texture'Engine.S_LineOfSightTrigger'
Engine | LookTarget | Texture | VALUE_DIFF | S_Target | Texture'Engine.S_Target'
Engine | MatAction | StartControlPoint | VALUE_DIFF | (X=800,Y=800,Z=0) | (X=800.000000,Y=800.000000)
Engine | MatAction | EndControlPoint | VALUE_DIFF | (X=-800,Y=-800,Z=0) | (X=-800.000000,Y=-800.000000)
Engine | MatSubAction | Status | NOT_IN_ORIGINAL | SASTATUS_Waiting | 
Engine | Material | DefaultMaterial | VALUE_DIFF | DefaultTexture | Texture'Engine.DefaultTexture'
Engine | MaterialTrigger | Texture | VALUE_DIFF | S_MaterialTrigger | Texture'Engine.S_MaterialTrigger'
Engine | MeshEmitter | StartSizeRange | VALUE_DIFF | (X=(Min=1,Max=1),Y=(Min=1,Max=1),Z=(Min=1,Max=1)) | (X=(Min=0.000832,Max=0.000000),Y=(Min=0.000011,Max=-0.000000),Z=(Min=0.000000,Max=0.000135))
Engine | Mover | InitialState | VALUE_DIFF | BumpOpenTimed | "BumpOpenTimed"
Engine | NavigationPoint | Texture | VALUE_DIFF | S_NavP | Texture'Engine.S_NavP'
Engine | Note | Texture | VALUE_DIFF | S_Note | Texture'Engine.S_Note'
Engine | Note | TextColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Engine | ParticleEmitter | Texture | VALUE_DIFF | S_Emitter | Texture'Engine.S_Emitter'
Engine | ParticleEmitter | FadeOutFactor | VALUE_DIFF | (X=1,Y=1,Z=1,W=1) | (W=0.000000,X=14469330903512592934764544.000000,Y=0.000000,Z=0.000000)
Engine | ParticleEmitter | FadeInFactor | VALUE_DIFF | (X=1,Y=1,Z=1,W=1) | (W=0.000000,X=14469330903512592934764544.000000,Y=0.000000,Z=0.000000)
Engine | ParticleEmitter | SpinCCWorCW | VALUE_DIFF | (X=0.5,Y=0.5,Z=0.5) | (X=0.500000,Y=0.500000,Z=0.500000)
Engine | ParticleEmitter | ExtentMultiplier | VALUE_DIFF | (X=1,Y=1,Z=1) | (X=1.000000,Y=1.000000,Z=1.000000)
Engine | ParticleEmitter | AutomaticInitialSpawning | VALUE_DIFF | 1 | True
Engine | ParticleEmitter | StartSizeRange | VALUE_DIFF | (X=(Min=100,Max=100),Y=(Min=100,Max=100),Z=(Min=100,Max=100)) | (X=(Min=0.000832,Max=0.000000),Y=(Min=0.000012,Max=-131072.562500),Z=(Min=0.000000,Max=0.000135))
Engine | ParticleEmitter | DampingFactorRange | VALUE_DIFF | (X=(Min=1,Max=1),Y=(Min=1,Max=1),Z=(Min=1,Max=1)) | (X=(Min=0.000832,Max=0.000000),Y=(Min=0.000011,Max=-0.000000),Z=(Min=0.000000,Max=0.000135))
Engine | ParticleEmitter | StartMassRange | VALUE_DIFF | (Min=1,Max=1) | (Min=0.000000,Max=0.000000)
Engine | ParticleEmitter | LifetimeRange | VALUE_DIFF | (Min=4,Max=4) | (Min=0.000000,Max=0.000000)
Engine | ParticleEmitter | AlphaTest | VALUE_DIFF | 1 | True
Engine | ParticleEmitter | ColorMultiplierRange | VALUE_DIFF | (X=(Min=1,Max=1),Y=(Min=1,Max=1),Z=(Min=1,Max=1)) | (X=(Min=0.000832,Max=0.000000),Y=(Min=0.000011,Max=-0.000000),Z=(Min=0.000000,Max=0.000135))
Engine | ParticleEmitter | AddVelocityMultiplierRange | VALUE_DIFF | (X=(Min=1,Max=1),Y=(Min=1,Max=1),Z=(Min=1,Max=1)) | (X=(Min=0.000832,Max=0.000000),Y=(Min=0.000011,Max=-0.000000),Z=(Min=0.000000,Max=0.000135))
Engine | PathNode | Texture | VALUE_DIFF | S_PathNode | Texture'Engine.S_PathNode'
Engine | Pawn | Texture | VALUE_DIFF | S_Pawn | Texture'Engine.S_Pawn'
Engine | Pawn | LandMovementState | VALUE_DIFF | PlayerWalking | "PlayerWalking"
Engine | Pawn | WaterMovementState | VALUE_DIFF | PlayerStartSwimming | "PlayerStartSwimming"
Engine | Pawn | ForwardStrafeBias | NOT_IN_ORIGINAL | +0.0 | 
Engine | Pawn | BackwardStrafeBias | NOT_IN_ORIGINAL | +0.0 | 
Engine | PhysicsVolume | Gravity | VALUE_DIFF | (X=0.000000,Y=0.000000,Z=-1500.000000) | (Z=-1500.000000)
Engine | PhysicsVolume | BrushColor | VALUE_DIFF | (A=255,B=105,G=105,R=105) | (B=105,G=105,R=105,A=255)
Engine | PlayerController | Physics | NOT_IN_ORIGINAL | PHYS_None | 
Engine | PlayerStart | Texture | VALUE_DIFF | S_Player | Texture'Engine.S_Player'
Engine | Projectile | Texture | VALUE_DIFF | S_Camera | Texture'Engine.S_Camera'
Engine | Projectile | CollisionRadius | NOT_IN_ORIGINAL | +00000.000000 | 
Engine | Projectile | CollisionHeight | NOT_IN_ORIGINAL | +00000.000000 | 
Engine | Projector | MaterialBlendingOp | NOT_IN_ORIGINAL | PB_None | 
Engine | Projector | Texture | VALUE_DIFF | Proj_Icon | Texture'Engine.Proj_Icon'
Engine | Projector | GradientTexture | VALUE_DIFF | GRADIENT_Fade | Texture'Engine.GRADIENT_Fade'
Engine | SUNOBJ | Style | NOT_IN_ORIGINAL | STY_None | 
Engine | SceneManager | Style | VALUE_DIFF | STY_Sprite | STY_Normal
Engine | SceneManager | Texture | VALUE_DIFF | S_SceneManager | Texture'Engine.S_SceneManager'
Engine | SceneManager | Affect | NOT_IN_ORIGINAL | AFFECT_ViewportCamera | 
Engine | SceneManager | SceneSpeed | NOT_IN_ORIGINAL | 1 | 
Engine | ShadowBitmapMaterial | BlobShadow | VALUE_DIFF | BlobTexture | Texture'Engine.BlobTexture'
Engine | SparkEmitter | LineSegmentsRange | VALUE_DIFF | (Min=5,Max=5) | (Min=0.000000,Max=0.000000)
Engine | SpriteEmitter | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_None | 
Engine | SpriteEmitter | ProjectionNormal | VALUE_DIFF | (X=0,Y=0,Z=1) | (Z=1.000000)
Engine | StationaryWeapons | Physics | NOT_IN_ORIGINAL | PHYS_None | 
Engine | StationaryWeapons | RotationRate | NOT_IN_ORIGINAL | (Yaw=0) | 
Engine | StationaryWeapons | DesiredRotation | NOT_IN_ORIGINAL | (Yaw=0) | 
Engine | SubActionCameraEffect | Icon | VALUE_DIFF | SubActionFade | Texture'Engine.SubActionFade'
Engine | SubActionCameraShake | Icon | VALUE_DIFF | SubActionCameraShake | Texture'Engine.SubActionCameraShake'
Engine | SubActionFOV | Icon | VALUE_DIFF | SubActionFOV | Texture'Engine.SubActionFOV'
Engine | SubActionFade | Icon | VALUE_DIFF | SubActionFade | Texture'Engine.SubActionFade'
Engine | SubActionGameSpeed | Icon | VALUE_DIFF | SubActionGameSpeed | Texture'Engine.SubActionGameSpeed'
Engine | SubActionOrientation | Icon | VALUE_DIFF | SubActionOrientation | Texture'Engine.SubActionOrientation'
Engine | SubActionSceneSpeed | Icon | VALUE_DIFF | SubActionSceneSpeed | Texture'Engine.SubActionSceneSpeed'
Engine | SubActionTrigger | Icon | VALUE_DIFF | SubActionTrigger | Texture'Engine.SubActionTrigger'
Engine | Suicided | GibModifier | NOT_IN_ORIGINAL | +0.0 | 
Engine | TeamInfo | TeamColor | VALUE_DIFF | (R=255,G=0,B=0,A=255) | (R=255,A=255)
Engine | TeamInfo | AltTeamColor | VALUE_DIFF | (R=200,G=0,B=0,A=255) | (R=200,A=255)
Engine | TeamInfo | TeamIcon | VALUE_DIFF | S_Actor | Texture'Engine.S_Actor'
Engine | Teleporter | Texture | VALUE_DIFF | S_Teleport | Texture'Engine.S_Teleport'
Engine | TerrainInfo | Texture | VALUE_DIFF | S_TerrainInfo | Texture'Engine.S_TerrainInfo'
Engine | TerrainInfo | TerrainScale | VALUE_DIFF | (X=64,Y=64,Z=64) | (X=64.000000,Y=64.000000,Z=64.000000)
Engine | TexCoordSource | TexCoordSource | NOT_IN_ORIGINAL | TCS_Stream0 | 
Engine | TexModifier | TexCoordCount | NOT_IN_ORIGINAL | TCN_2DCoords | 
Engine | TexOscillator | UOscillationType | NOT_IN_ORIGINAL | OT_Pan | 
Engine | TexOscillator | VOscillationType | NOT_IN_ORIGINAL | OT_Pan | 
Engine | TexPanner | PanDirection | NOT_IN_ORIGINAL | (Yaw=0) | 
Engine | TexRotator | TexRotationType | NOT_IN_ORIGINAL | TR_FixedRotation | 
Engine | Texture | Specular | NOT_IN_ORIGINAL | 1 | 
Engine | Texture | EnvMapTransformType | NOT_IN_ORIGINAL | EMTT_ViewSpace | 
Engine | Texture | MipZero | VALUE_DIFF | (R=64,G=128,B=64,A=0) | (B=64,G=128,R=64)
Engine | Texture | MaxColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Engine | Trigger | Texture | VALUE_DIFF | S_Trigger | Texture'Engine.S_Trigger'
Engine | Trigger | InitialState | VALUE_DIFF | NormalTrigger | "NormalTrigger"
Engine | UseTrigger | Texture | VALUE_DIFF | S_UseTrigger | Texture'Engine.S_UseTrigger'
Engine | UseTrigger | HUDIcon | VALUE_DIFF | S_UseTrigger | Texture'Engine.S_UseTrigger'
Engine | VoicePack | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Engine | VolumeTimer | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Engine | WarpZoneInfo | Texture | VALUE_DIFF | S_WarpZoneInfo | Texture'Engine.S_WarpZoneInfo'
Engine | Weapon | NameColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Engine | Weapon | ShakeOffsetMag | VALUE_DIFF | (X=1.0,Y=1.0,Z=1.0) | (X=1.000000,Y=1.000000,Z=1.000000)
Engine | Weapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
Engine | Weapon | ShakeRotMag | VALUE_DIFF | (X=50.0,Y=50.0,Z=50.0) | (X=50.000000,Y=50.000000,Z=50.000000)
Engine | Weapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Engine | ZoneInfo | Texture | VALUE_DIFF | S_ZoneInfo | Texture'Engine.S_ZoneInfo'
Engine | ZoneInfo | DistanceFogColor | VALUE_DIFF | (R=128,G=128,B=128,A=0) | (B=128,G=128,R=128)
Engine | ZoneTrigger | Texture | VALUE_DIFF | S_ZoneTrigger | Texture'Engine.S_ZoneTrigger'
FPSGame | ACTION_DisplayMessage | MessageType | VALUE_DIFF | CriticalEvent | "CriticalEvent"
FPSGame | ACTION_FadeView | TargetFlash | VALUE_DIFF | (X=-2,Y=-2,Z=-2) | (X=-2.000000,Y=-2.000000,Z=-2.000000)
FPSGame | ACTION_SetAlertness | Alertness | NOT_IN_ORIGINAL | ALERTNESS_Normal | 
FPSGame | ACTION_ShakeCamera | ShakeOffsetMag | VALUE_DIFF | (X=30.0,Y=30.0,Z=30.0) | (X=30.000000,Y=30.000000,Z=30.000000)
FPSGame | ACTION_ShakeCamera | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
FPSGame | ACTION_ShakeCamera | ShakeRotMag | VALUE_DIFF | (X=300.0,Y=300.0,Z=300.0) | (X=300.000000,Y=300.000000,Z=300.000000)
FPSGame | ACTION_ShakeCamera | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
FPSGame | ChameleonTuner | Balance | VALUE_DIFF | (Gender=(Females=50,Males=50),RacialFemale=(Blacks=10,Mexicans=15,Whites=75),RacialMale=(Blacks=10,Mexicans=15,Whites=75),OverallMaleGay=3,OverallFemaleFem=10,OverallFat=5,OverallTall=3) | (Gender=(Females=1952058959,Males=239865601),RacialFemale=(Blacks=12834,Mexicans=571362560,Whites=50),RacialMale=(Blacks=1510887424,Mexicans=1108738374,Whites=664069),OverallMaleGay=88342528,OverallFemaleFem=3874,OverallFat=570770688,OverallTall=75)
FPSGame | CullVolume | BrushColor | VALUE_DIFF | (A=255,B=255,G=192,R=64) | (B=255,G=192,R=64,A=255)
FPSGame | FPSButtonInfo | JoystickType | NOT_IN_ORIGINAL | JT_Generic | 
FPSGame | FPSButtonInfo | JoystickName[0] | NOT_IN_ORIGINAL | "Generic/PC Gamepad" | 
FPSGame | FPSButtonInfo | JoystickName[1] | NOT_IN_ORIGINAL | "XBox 360 Controller" | 
FPSGame | FPSButtonInfo | JoystickName[2] | NOT_IN_ORIGINAL | "XBox One Controller" | 
FPSGame | FPSButtonInfo | JoystickName[3] | NOT_IN_ORIGINAL | "PlayStation 3 Controller" | 
FPSGame | FPSButtonInfo | JoystickName[4] | NOT_IN_ORIGINAL | "PlayStation 4 Controller" | 
FPSGame | FPSButtonInfo | JoystickName[5] | NOT_IN_ORIGINAL | "Wii/Wii U Controller" | 
FPSGame | FPSButtonInfo | JoystickName[6] | NOT_IN_ORIGINAL | "Steam Deck" | 
FPSGame | FPSButtonInfo | MissingButton | NOT_IN_ORIGINAL | Texture'ButtonIcons.blank' | 
FPSGame | FPSButtonInfo | MissingBinding | NOT_IN_ORIGINAL | Texture'ButtonIcons.blank' | 
FPSGame | FPSButtonInfo | JoyIcons[00] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_None,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[01] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_LeftMouse,Icon="ButtonIcons.Keyboard_White_Mouse_Left") | 
FPSGame | FPSButtonInfo | JoyIcons[02] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_RightMouse,Icon="ButtonIcons.Keyboard_White_Mouse_Right") | 
FPSGame | FPSButtonInfo | JoyIcons[03] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Cancel,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[04] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_MiddleMouse,Icon="ButtonIcons.Keyboard_White_Mouse_Middle") | 
FPSGame | FPSButtonInfo | JoyIcons[05] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown05,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[06] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown06,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[07] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown07,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[08] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Backspace,Icon="ButtonIcons.Keyboard_White_Backspace") | 
FPSGame | FPSButtonInfo | JoyIcons[09] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Tab,Icon="ButtonIcons.Keyboard_White_Tab") | 
FPSGame | FPSButtonInfo | JoyIcons[10] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown0A,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[11] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown0B,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[12] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown0C,Icon="ButtonIcons.Keyboard_Black_5") | 
FPSGame | FPSButtonInfo | JoyIcons[13] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Enter,Icon="ButtonIcons.Keyboard_White_Enter") | 
FPSGame | FPSButtonInfo | JoyIcons[14] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown0E,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[15] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown0F,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[16] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Shift,Icon="ButtonIcons.Keyboard_White_Shift") | 
FPSGame | FPSButtonInfo | JoyIcons[17] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Ctrl,Icon="ButtonIcons.Keyboard_White_Ctrl") | 
FPSGame | FPSButtonInfo | JoyIcons[18] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Alt,Icon="ButtonIcons.Keyboard_White_Alt") | 
FPSGame | FPSButtonInfo | JoyIcons[19] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Pause,Icon="ButtonIcons.Keyboard_White_Pause") | 
FPSGame | FPSButtonInfo | JoyIcons[20] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_CapsLock,Icon="ButtonIcons.Keyboard_White_Caps_Lock") | 
FPSGame | FPSButtonInfo | JoyIcons[21] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown15,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[22] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown16,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[23] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown17,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[24] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown18,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[25] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown19,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[26] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown1A,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[27] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Escape,Icon="ButtonIcons.Keyboard_White_Esc") | 
FPSGame | FPSButtonInfo | JoyIcons[28] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown1C,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[29] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown1D,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[30] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown1E,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[31] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown1F,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[32] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Space,Icon="ButtonIcons.Keyboard_White_Space") | 
FPSGame | FPSButtonInfo | JoyIcons[33] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_PageUp,Icon="ButtonIcons.Keyboard_White_Page_Up") | 
FPSGame | FPSButtonInfo | JoyIcons[34] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_PageDown,Icon="ButtonIcons.Keyboard_White_Page_Down") | 
FPSGame | FPSButtonInfo | JoyIcons[35] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_End,Icon="ButtonIcons.Keyboard_White_End") | 
FPSGame | FPSButtonInfo | JoyIcons[36] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Home,Icon="ButtonIcons.Keyboard_White_Home") | 
FPSGame | FPSButtonInfo | JoyIcons[37] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Left,Icon="ButtonIcons.Keyboard_White_Arrow_Left") | 
FPSGame | FPSButtonInfo | JoyIcons[38] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Up,Icon="ButtonIcons.Keyboard_White_Arrow_Up") | 
FPSGame | FPSButtonInfo | JoyIcons[39] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Right,Icon="ButtonIcons.Keyboard_White_Arrow_Right") | 
FPSGame | FPSButtonInfo | JoyIcons[40] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Down,Icon="ButtonIcons.Keyboard_White_Arrow_Down") | 
FPSGame | FPSButtonInfo | JoyIcons[41] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Select,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[42] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Print,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[43] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Execute,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[44] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_PrintScrn,Icon="ButtonIcons.Keyboard_White_Print_Screen") | 
FPSGame | FPSButtonInfo | JoyIcons[45] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Insert,Icon="ButtonIcons.Keyboard_White_Insert") | 
FPSGame | FPSButtonInfo | JoyIcons[46] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Delete,Icon="ButtonIcons.Keyboard_White_Del") | 
FPSGame | FPSButtonInfo | JoyIcons[47] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Help,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[48] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_0,Icon="ButtonIcons.Keyboard_White_0") | 
FPSGame | FPSButtonInfo | JoyIcons[49] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_1,Icon="ButtonIcons.Keyboard_White_1") | 
FPSGame | FPSButtonInfo | JoyIcons[50] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_2,Icon="ButtonIcons.Keyboard_White_2") | 
FPSGame | FPSButtonInfo | JoyIcons[51] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_3,Icon="ButtonIcons.Keyboard_White_3") | 
FPSGame | FPSButtonInfo | JoyIcons[52] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_4,Icon="ButtonIcons.Keyboard_White_4") | 
FPSGame | FPSButtonInfo | JoyIcons[53] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_5,Icon="ButtonIcons.Keyboard_White_5") | 
FPSGame | FPSButtonInfo | JoyIcons[54] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_6,Icon="ButtonIcons.Keyboard_White_6") | 
FPSGame | FPSButtonInfo | JoyIcons[55] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_7,Icon="ButtonIcons.Keyboard_White_7") | 
FPSGame | FPSButtonInfo | JoyIcons[56] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_8,Icon="ButtonIcons.Keyboard_White_8") | 
FPSGame | FPSButtonInfo | JoyIcons[57] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_9,Icon="ButtonIcons.Keyboard_White_9") | 
FPSGame | FPSButtonInfo | JoyIcons[58] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown3A,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[59] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown3B,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[60] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown3C,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[61] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown3D,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[62] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown3E,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[63] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown3F,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[64] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown40,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[65] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_A,Icon="ButtonIcons.Keyboard_White_A") | 
FPSGame | FPSButtonInfo | JoyIcons[66] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_B,Icon="ButtonIcons.Keyboard_White_B") | 
FPSGame | FPSButtonInfo | JoyIcons[67] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_C,Icon="ButtonIcons.Keyboard_White_C") | 
FPSGame | FPSButtonInfo | JoyIcons[68] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_D,Icon="ButtonIcons.Keyboard_White_D") | 
FPSGame | FPSButtonInfo | JoyIcons[69] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_E,Icon="ButtonIcons.Keyboard_White_E") | 
FPSGame | FPSButtonInfo | JoyIcons[70] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F,Icon="ButtonIcons.Keyboard_White_F") | 
FPSGame | FPSButtonInfo | JoyIcons[71] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_G,Icon="ButtonIcons.Keyboard_White_G") | 
FPSGame | FPSButtonInfo | JoyIcons[72] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_H,Icon="ButtonIcons.Keyboard_White_H") | 
FPSGame | FPSButtonInfo | JoyIcons[73] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_I,Icon="ButtonIcons.Keyboard_White_I") | 
FPSGame | FPSButtonInfo | JoyIcons[74] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_J,Icon="ButtonIcons.Keyboard_White_J") | 
FPSGame | FPSButtonInfo | JoyIcons[75] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_K,Icon="ButtonIcons.Keyboard_White_K") | 
FPSGame | FPSButtonInfo | JoyIcons[76] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_L,Icon="ButtonIcons.Keyboard_White_L") | 
FPSGame | FPSButtonInfo | JoyIcons[77] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_M,Icon="ButtonIcons.Keyboard_White_M") | 
FPSGame | FPSButtonInfo | JoyIcons[78] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_N,Icon="ButtonIcons.Keyboard_White_N") | 
FPSGame | FPSButtonInfo | JoyIcons[79] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_O,Icon="ButtonIcons.Keyboard_White_O") | 
FPSGame | FPSButtonInfo | JoyIcons[80] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_P,Icon="ButtonIcons.Keyboard_White_P") | 
FPSGame | FPSButtonInfo | JoyIcons[81] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Q,Icon="ButtonIcons.Keyboard_White_Q") | 
FPSGame | FPSButtonInfo | JoyIcons[82] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_R,Icon="ButtonIcons.Keyboard_White_R") | 
FPSGame | FPSButtonInfo | JoyIcons[83] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_S,Icon="ButtonIcons.Keyboard_White_S") | 
FPSGame | FPSButtonInfo | JoyIcons[84] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_T,Icon="ButtonIcons.Keyboard_White_T") | 
FPSGame | FPSButtonInfo | JoyIcons[85] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_U,Icon="ButtonIcons.Keyboard_White_U") | 
FPSGame | FPSButtonInfo | JoyIcons[86] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_V,Icon="ButtonIcons.Keyboard_White_V") | 
FPSGame | FPSButtonInfo | JoyIcons[87] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_W,Icon="ButtonIcons.Keyboard_White_W") | 
FPSGame | FPSButtonInfo | JoyIcons[88] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_X,Icon="ButtonIcons.Keyboard_White_X") | 
FPSGame | FPSButtonInfo | JoyIcons[89] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Y,Icon="ButtonIcons.Keyboard_White_Y") | 
FPSGame | FPSButtonInfo | JoyIcons[90] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Z,Icon="ButtonIcons.Keyboard_White_Z") | 
FPSGame | FPSButtonInfo | JoyIcons[91] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown5B,Icon="ButtonIcons.Keyboard_White_Win") | 
FPSGame | FPSButtonInfo | JoyIcons[92] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown5C,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[93] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown5D,Icon="ButtonIcons.Keyboard_White_5D") | 
FPSGame | FPSButtonInfo | JoyIcons[94] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown5E,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[95] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown5F,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[96] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_NumPad0,Icon="ButtonIcons.Keyboard_Black_0") | 
FPSGame | FPSButtonInfo | JoyIcons[97] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_NumPad1,Icon="ButtonIcons.Keyboard_Black_1") | 
FPSGame | FPSButtonInfo | JoyIcons[98] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_NumPad2,Icon="ButtonIcons.Keyboard_Black_2") | 
FPSGame | FPSButtonInfo | JoyIcons[99] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_NumPad3,Icon="ButtonIcons.Keyboard_Black_3") | 
FPSGame | FPSButtonInfo | JoyIcons[100] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_NumPad4,Icon="ButtonIcons.Keyboard_Black_4") | 
FPSGame | FPSButtonInfo | JoyIcons[101] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_NumPad5,Icon="ButtonIcons.Keyboard_Black_5") | 
FPSGame | FPSButtonInfo | JoyIcons[102] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_NumPad6,Icon="ButtonIcons.Keyboard_Black_6") | 
FPSGame | FPSButtonInfo | JoyIcons[103] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_NumPad7,Icon="ButtonIcons.Keyboard_Black_7") | 
FPSGame | FPSButtonInfo | JoyIcons[104] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_NumPad8,Icon="ButtonIcons.Keyboard_Black_8") | 
FPSGame | FPSButtonInfo | JoyIcons[105] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_NumPad9,Icon="ButtonIcons.Keyboard_Black_9") | 
FPSGame | FPSButtonInfo | JoyIcons[106] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_GreyStar,Icon="ButtonIcons.Keyboard_Black_Asterisk") | 
FPSGame | FPSButtonInfo | JoyIcons[107] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_GreyPlus,Icon="ButtonIcons.Keyboard_Black_Plus_Tall") | 
FPSGame | FPSButtonInfo | JoyIcons[108] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Separator,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[109] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_GreyMinus,Icon="ButtonIcons.Keyboard_Black_Minus") | 
FPSGame | FPSButtonInfo | JoyIcons[110] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_NumPadPeriod,Icon="ButtonIcons.Keyboard_Black_Del") | 
FPSGame | FPSButtonInfo | JoyIcons[111] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_GreySlash,Icon="ButtonIcons.Keyboard_Black_ForwardSlash") | 
FPSGame | FPSButtonInfo | JoyIcons[112] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F1,Icon="ButtonIcons.Keyboard_White_F1") | 
FPSGame | FPSButtonInfo | JoyIcons[113] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F2,Icon="ButtonIcons.Keyboard_White_F2") | 
FPSGame | FPSButtonInfo | JoyIcons[114] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F3,Icon="ButtonIcons.Keyboard_White_F3") | 
FPSGame | FPSButtonInfo | JoyIcons[115] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F4,Icon="ButtonIcons.Keyboard_White_F4") | 
FPSGame | FPSButtonInfo | JoyIcons[116] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F5,Icon="ButtonIcons.Keyboard_White_F5") | 
FPSGame | FPSButtonInfo | JoyIcons[117] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F6,Icon="ButtonIcons.Keyboard_White_F6") | 
FPSGame | FPSButtonInfo | JoyIcons[118] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F7,Icon="ButtonIcons.Keyboard_White_F7") | 
FPSGame | FPSButtonInfo | JoyIcons[119] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F8,Icon="ButtonIcons.Keyboard_White_F8") | 
FPSGame | FPSButtonInfo | JoyIcons[120] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F9,Icon="ButtonIcons.Keyboard_White_F9") | 
FPSGame | FPSButtonInfo | JoyIcons[121] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F10,Icon="ButtonIcons.Keyboard_White_F10") | 
FPSGame | FPSButtonInfo | JoyIcons[122] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F11,Icon="ButtonIcons.Keyboard_White_F11") | 
FPSGame | FPSButtonInfo | JoyIcons[123] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F12,Icon="ButtonIcons.Keyboard_White_F12") | 
FPSGame | FPSButtonInfo | JoyIcons[124] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F13,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[125] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F14,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[126] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F15,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[127] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F16,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[128] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F17,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[129] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F18,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[130] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F19,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[131] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F20,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[132] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F21,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[133] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F22,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[134] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F23,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[135] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_F24,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[136] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown88,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[137] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown89,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[138] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown8A,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[139] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown8B,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[140] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown8C,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[141] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown8D,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[142] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown8E,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[143] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown8F,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[144] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_NumLock,Icon="ButtonIcons.Keyboard_Black_Num_Lock") | 
FPSGame | FPSButtonInfo | JoyIcons[145] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_ScrollLock,Icon="ButtonIcons.Keyboard_White_ScrollLock") | 
FPSGame | FPSButtonInfo | JoyIcons[146] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown92,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[147] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown93,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[148] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown94,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[149] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown95,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[150] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown96,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[151] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown97,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[152] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown98,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[153] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown99,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[154] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown9A,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[155] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown9B,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[156] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown9C,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[157] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown9D,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[158] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown9E,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[159] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown9F,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[160] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_LShift,Icon="ButtonIcons.Keyboard_White_Shift_Left") | 
FPSGame | FPSButtonInfo | JoyIcons[161] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_RShift,Icon="ButtonIcons.Keyboard_White_Shift_Right") | 
FPSGame | FPSButtonInfo | JoyIcons[162] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_LControl,Icon="ButtonIcons.Keyboard_White_Ctrl_Left") | 
FPSGame | FPSButtonInfo | JoyIcons[163] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_RControl,Icon="ButtonIcons.Keyboard_White_Ctrl_Right") | 
FPSGame | FPSButtonInfo | JoyIcons[164] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownA4,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[165] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownA5,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[166] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownA6,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[167] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownA7,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[168] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownA8,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[169] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownA9,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[170] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownAA,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[171] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownAB,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[172] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownAC,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[173] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownAD,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[174] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownAE,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[175] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownAF,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[176] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownB0,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[177] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownB1,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[178] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownB2,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[179] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownB3,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[180] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownB4,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[181] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownB5,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[182] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownB6,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[183] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownB7,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[184] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownB8,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[185] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unicode,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[186] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Semicolon,Icon="ButtonIcons.Keyboard_White_Semicolon") | 
FPSGame | FPSButtonInfo | JoyIcons[187] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Equals,Icon="ButtonIcons.Keyboard_White_Equals") | 
FPSGame | FPSButtonInfo | JoyIcons[188] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Comma,Icon="ButtonIcons.Keyboard_White_Comma") | 
FPSGame | FPSButtonInfo | JoyIcons[189] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Minus,Icon="ButtonIcons.Keyboard_White_Minus") | 
FPSGame | FPSButtonInfo | JoyIcons[190] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Period,Icon="ButtonIcons.Keyboard_White_Period") | 
FPSGame | FPSButtonInfo | JoyIcons[191] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Slash,Icon="ButtonIcons.Keyboard_White_ForwardSlash") | 
FPSGame | FPSButtonInfo | JoyIcons[192] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Tilde,Icon="ButtonIcons.Keyboard_White_Tilda") | 
FPSGame | FPSButtonInfo | JoyIcons[193] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Mouse4,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[194] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Mouse5,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[195] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Mouse6,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[196] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Mouse7,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[197] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Mouse8,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[198] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownC6,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[199] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownC7,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[200] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy1,Icon="ButtonIcons.Generic_1") | 
FPSGame | FPSButtonInfo | JoyIcons[201] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy2,Icon="ButtonIcons.Generic_2") | 
FPSGame | FPSButtonInfo | JoyIcons[202] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy3,Icon="ButtonIcons.Generic_3") | 
FPSGame | FPSButtonInfo | JoyIcons[203] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy4,Icon="ButtonIcons.Generic_4") | 
FPSGame | FPSButtonInfo | JoyIcons[204] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy5,Icon="ButtonIcons.Generic_5") | 
FPSGame | FPSButtonInfo | JoyIcons[205] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy6,Icon="ButtonIcons.Generic_6") | 
FPSGame | FPSButtonInfo | JoyIcons[206] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy7,Icon="ButtonIcons.Generic_7") | 
FPSGame | FPSButtonInfo | JoyIcons[207] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy8,Icon="ButtonIcons.Generic_8") | 
FPSGame | FPSButtonInfo | JoyIcons[208] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy9,Icon="ButtonIcons.Generic_9") | 
FPSGame | FPSButtonInfo | JoyIcons[209] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy10,Icon="ButtonIcons.Generic_10") | 
FPSGame | FPSButtonInfo | JoyIcons[210] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy11,Icon="ButtonIcons.Generic_11") | 
FPSGame | FPSButtonInfo | JoyIcons[211] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy12,Icon="ButtonIcons.Generic_12") | 
FPSGame | FPSButtonInfo | JoyIcons[212] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy13,Icon="ButtonIcons.Generic_13") | 
FPSGame | FPSButtonInfo | JoyIcons[213] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy14,Icon="ButtonIcons.Generic_14") | 
FPSGame | FPSButtonInfo | JoyIcons[214] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy15,Icon="ButtonIcons.Generic_15") | 
FPSGame | FPSButtonInfo | JoyIcons[215] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Joy16,Icon="ButtonIcons.Generic_16") | 
FPSGame | FPSButtonInfo | JoyIcons[216] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownD8,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[217] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownD9,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[218] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownDA,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[219] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_LeftBracket,Icon="ButtonIcons.Keyboard_White_Bracket_Left") | 
FPSGame | FPSButtonInfo | JoyIcons[220] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Backslash,Icon="ButtonIcons.Keyboard_White_Slash") | 
FPSGame | FPSButtonInfo | JoyIcons[221] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_RightBracket,Icon="ButtonIcons.Keyboard_White_Bracket_Right") | 
FPSGame | FPSButtonInfo | JoyIcons[222] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_SingleQuote,Icon="ButtonIcons.Keyboard_White_SingleQuote") | 
FPSGame | FPSButtonInfo | JoyIcons[223] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownDF,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[224] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownE0,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[225] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownE1,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[226] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownE2,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[227] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownE3,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[228] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_MouseX,Icon="ButtonIcons.Keyboard_White_Mouse_Simple") | 
FPSGame | FPSButtonInfo | JoyIcons[229] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_MouseY,Icon="ButtonIcons.Keyboard_White_Mouse_Simple") | 
FPSGame | FPSButtonInfo | JoyIcons[230] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_MouseZ,Icon="ButtonIcons.Keyboard_White_Mouse_Simple") | 
FPSGame | FPSButtonInfo | JoyIcons[231] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_MouseW,Icon="ButtonIcons.Keyboard_White_Mouse_Simple") | 
FPSGame | FPSButtonInfo | JoyIcons[232] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_JoyU,Icon="ButtonIcons.Generic_Axis_U") | 
FPSGame | FPSButtonInfo | JoyIcons[233] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_JoyV,Icon="ButtonIcons.Generic_Axis_V") | 
FPSGame | FPSButtonInfo | JoyIcons[234] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_JoySlider1,Icon="ButtonIcons.Generic_Axis_1") | 
FPSGame | FPSButtonInfo | JoyIcons[235] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_JoySlider2,Icon="ButtonIcons.Generic_Axis_2") | 
FPSGame | FPSButtonInfo | JoyIcons[236] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_MouseWheelUp,Icon="ButtonIcons.Keyboard_White_Mouse_WheelUp") | 
FPSGame | FPSButtonInfo | JoyIcons[237] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_MouseWheelDown,Icon="ButtonIcons.Keyboard_White_Mouse_WheelDown") | 
FPSGame | FPSButtonInfo | JoyIcons[238] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Unknown10E,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[239] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_None,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[240] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_JoyX,Icon="ButtonIcons.Generic_Axis_X") | 
FPSGame | FPSButtonInfo | JoyIcons[241] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_JoyY,Icon="ButtonIcons.Generic_Axis_Y") | 
FPSGame | FPSButtonInfo | JoyIcons[242] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_JoyZ,Icon="ButtonIcons.Generic_Axis_Z") | 
FPSGame | FPSButtonInfo | JoyIcons[243] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_JoyR,Icon="ButtonIcons.Generic_Axis_R") | 
FPSGame | FPSButtonInfo | JoyIcons[244] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownF4,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[245] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_UnknownF5,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[246] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Attn,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[247] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_CrSel,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[248] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_ExSel,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[249] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_ErEof,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[250] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Play,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[251] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_Zoom,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[252] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_NoName,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[253] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_PA1,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[254] | NOT_IN_ORIGINAL | (Type=JT_Generic,Key=IK_OEMClear,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[255] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy1,Icon="ButtonIcons.360_Dpad_Up") | 
FPSGame | FPSButtonInfo | JoyIcons[256] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy2,Icon="ButtonIcons.360_Dpad_Down") | 
FPSGame | FPSButtonInfo | JoyIcons[257] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy3,Icon="ButtonIcons.360_Dpad_Left") | 
FPSGame | FPSButtonInfo | JoyIcons[258] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy4,Icon="ButtonIcons.360_Dpad_Right") | 
FPSGame | FPSButtonInfo | JoyIcons[259] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy5,Icon="ButtonIcons.360_Start_Alt") | 
FPSGame | FPSButtonInfo | JoyIcons[260] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy6,Icon="ButtonIcons.360_Back_Alt") | 
FPSGame | FPSButtonInfo | JoyIcons[261] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy7,Icon="ButtonIcons.360_Left_Stick") | 
FPSGame | FPSButtonInfo | JoyIcons[262] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy8,Icon="ButtonIcons.360_Right_Stick") | 
FPSGame | FPSButtonInfo | JoyIcons[263] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy9,Icon="ButtonIcons.360_LB") | 
FPSGame | FPSButtonInfo | JoyIcons[264] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy10,Icon="ButtonIcons.360_RB") | 
FPSGame | FPSButtonInfo | JoyIcons[265] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy11,Icon="ButtonIcons.360_LT") | 
FPSGame | FPSButtonInfo | JoyIcons[266] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy12,Icon="ButtonIcons.360_RT") | 
FPSGame | FPSButtonInfo | JoyIcons[267] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy13,Icon="ButtonIcons.360_A") | 
FPSGame | FPSButtonInfo | JoyIcons[268] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy14,Icon="ButtonIcons.360_B") | 
FPSGame | FPSButtonInfo | JoyIcons[269] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy15,Icon="ButtonIcons.360_X") | 
FPSGame | FPSButtonInfo | JoyIcons[270] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_Joy16,Icon="ButtonIcons.360_Y") | 
FPSGame | FPSButtonInfo | JoyIcons[271] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_JoyX,Icon="ButtonIcons.360_Left_Stick_Horizontal") | 
FPSGame | FPSButtonInfo | JoyIcons[272] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_JoyY,Icon="ButtonIcons.360_Left_Stick_Vertical") | 
FPSGame | FPSButtonInfo | JoyIcons[273] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_JoyU,Icon="ButtonIcons.360_Right_Stick_Horizontal") | 
FPSGame | FPSButtonInfo | JoyIcons[274] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_JoyV,Icon="ButtonIcons.360_Right_Stick_Vertical") | 
FPSGame | FPSButtonInfo | JoyIcons[275] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_JoySlider1,Icon="ButtonIcons.360_LT") | 
FPSGame | FPSButtonInfo | JoyIcons[276] | NOT_IN_ORIGINAL | (Type=JT_Xbox360,Key=IK_JoySlider2,Icon="ButtonIcons.360_RT") | 
FPSGame | FPSButtonInfo | JoyIcons[277] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy1,Icon="ButtonIcons.XboxOne_Dpad_Up") | 
FPSGame | FPSButtonInfo | JoyIcons[278] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy2,Icon="ButtonIcons.XboxOne_Dpad_Down") | 
FPSGame | FPSButtonInfo | JoyIcons[279] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy3,Icon="ButtonIcons.XboxOne_Dpad_Left") | 
FPSGame | FPSButtonInfo | JoyIcons[280] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy4,Icon="ButtonIcons.XboxOne_Dpad_Right") | 
FPSGame | FPSButtonInfo | JoyIcons[281] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy5,Icon="ButtonIcons.XboxOne_Menu") | 
FPSGame | FPSButtonInfo | JoyIcons[282] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy6,Icon="ButtonIcons.XboxOne_Windows") | 
FPSGame | FPSButtonInfo | JoyIcons[283] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy7,Icon="ButtonIcons.XboxOne_Left_Stick") | 
FPSGame | FPSButtonInfo | JoyIcons[284] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy8,Icon="ButtonIcons.XboxOne_Right_Stick") | 
FPSGame | FPSButtonInfo | JoyIcons[285] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy9,Icon="ButtonIcons.XboxOne_LB") | 
FPSGame | FPSButtonInfo | JoyIcons[286] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy10,Icon="ButtonIcons.XboxOne_RB") | 
FPSGame | FPSButtonInfo | JoyIcons[287] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy11,Icon="ButtonIcons.XboxOne_LT") | 
FPSGame | FPSButtonInfo | JoyIcons[288] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy12,Icon="ButtonIcons.XboxOne_RT") | 
FPSGame | FPSButtonInfo | JoyIcons[289] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy13,Icon="ButtonIcons.XboxOne_A") | 
FPSGame | FPSButtonInfo | JoyIcons[290] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy14,Icon="ButtonIcons.XboxOne_B") | 
FPSGame | FPSButtonInfo | JoyIcons[291] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy15,Icon="ButtonIcons.XboxOne_X") | 
FPSGame | FPSButtonInfo | JoyIcons[292] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_Joy16,Icon="ButtonIcons.XboxOne_Y") | 
FPSGame | FPSButtonInfo | JoyIcons[293] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_JoyX,Icon="ButtonIcons.XboxOne_Left_Stick_Horizontal") | 
FPSGame | FPSButtonInfo | JoyIcons[294] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_JoyY,Icon="ButtonIcons.XboxOne_Left_Stick_Vertical") | 
FPSGame | FPSButtonInfo | JoyIcons[295] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_JoyU,Icon="ButtonIcons.XboxOne_Right_Stick_Horizontal") | 
FPSGame | FPSButtonInfo | JoyIcons[296] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_JoyV,Icon="ButtonIcons.XboxOne_Right_Stick_Vertical") | 
FPSGame | FPSButtonInfo | JoyIcons[297] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_JoySlider1,Icon="ButtonIcons.XboxOne_LT") | 
FPSGame | FPSButtonInfo | JoyIcons[298] | NOT_IN_ORIGINAL | (Type=JT_XboxOne,Key=IK_JoySlider2,Icon="ButtonIcons.XboxOne_RT") | 
FPSGame | FPSButtonInfo | JoyIcons[299] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy1,Icon="ButtonIcons.PS3_Dpad_Up") | 
FPSGame | FPSButtonInfo | JoyIcons[300] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy2,Icon="ButtonIcons.PS3_Dpad_Down") | 
FPSGame | FPSButtonInfo | JoyIcons[301] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy3,Icon="ButtonIcons.PS3_Dpad_Left") | 
FPSGame | FPSButtonInfo | JoyIcons[302] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy4,Icon="ButtonIcons.PS3_Dpad_Right") | 
FPSGame | FPSButtonInfo | JoyIcons[303] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy5,Icon="ButtonIcons.PS3_Start") | 
FPSGame | FPSButtonInfo | JoyIcons[304] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy6,Icon="ButtonIcons.PS3_Select") | 
FPSGame | FPSButtonInfo | JoyIcons[305] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy7,Icon="ButtonIcons.PS3_Left_Stick") | 
FPSGame | FPSButtonInfo | JoyIcons[306] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy8,Icon="ButtonIcons.PS3_Right_Stick") | 
FPSGame | FPSButtonInfo | JoyIcons[307] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy9,Icon="ButtonIcons.PS3_L1") | 
FPSGame | FPSButtonInfo | JoyIcons[308] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy10,Icon="ButtonIcons.PS3_R1") | 
FPSGame | FPSButtonInfo | JoyIcons[309] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy11,Icon="ButtonIcons.PS3_L2") | 
FPSGame | FPSButtonInfo | JoyIcons[310] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy12,Icon="ButtonIcons.PS3_R2") | 
FPSGame | FPSButtonInfo | JoyIcons[311] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy13,Icon="ButtonIcons.PS3_Cross") | 
FPSGame | FPSButtonInfo | JoyIcons[312] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy14,Icon="ButtonIcons.PS3_Circle") | 
FPSGame | FPSButtonInfo | JoyIcons[313] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy15,Icon="ButtonIcons.PS3_Square") | 
FPSGame | FPSButtonInfo | JoyIcons[314] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_Joy16,Icon="ButtonIcons.PS3_Triangle") | 
FPSGame | FPSButtonInfo | JoyIcons[315] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_JoyX,Icon="ButtonIcons.PS3_Left_Stick_Horizontal") | 
FPSGame | FPSButtonInfo | JoyIcons[316] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_JoyY,Icon="ButtonIcons.PS3_Left_Stick_Vertical") | 
FPSGame | FPSButtonInfo | JoyIcons[317] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_JoyU,Icon="ButtonIcons.PS3_Right_Stick_Horizontal") | 
FPSGame | FPSButtonInfo | JoyIcons[318] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_JoyV,Icon="ButtonIcons.PS3_Right_Stick_Vertical") | 
FPSGame | FPSButtonInfo | JoyIcons[319] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_JoySlider1,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[320] | NOT_IN_ORIGINAL | (Type=JT_PS3,Key=IK_JoySlider2,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[321] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy1,Icon="ButtonIcons.PS4_Dpad_Up") | 
FPSGame | FPSButtonInfo | JoyIcons[322] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy2,Icon="ButtonIcons.PS4_Dpad_Down") | 
FPSGame | FPSButtonInfo | JoyIcons[323] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy3,Icon="ButtonIcons.PS4_Dpad_Left") | 
FPSGame | FPSButtonInfo | JoyIcons[324] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy4,Icon="ButtonIcons.PS4_Dpad_Right") | 
FPSGame | FPSButtonInfo | JoyIcons[325] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy5,Icon="ButtonIcons.PS4_Options") | 
FPSGame | FPSButtonInfo | JoyIcons[326] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy6,Icon="ButtonIcons.PS4_Share") | 
FPSGame | FPSButtonInfo | JoyIcons[327] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy7,Icon="ButtonIcons.PS4_Left_Stick") | 
FPSGame | FPSButtonInfo | JoyIcons[328] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy8,Icon="ButtonIcons.PS4_Right_Stick") | 
FPSGame | FPSButtonInfo | JoyIcons[329] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy9,Icon="ButtonIcons.PS4_L1") | 
FPSGame | FPSButtonInfo | JoyIcons[330] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy10,Icon="ButtonIcons.PS4_R1") | 
FPSGame | FPSButtonInfo | JoyIcons[331] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy11,Icon="ButtonIcons.PS4_L2") | 
FPSGame | FPSButtonInfo | JoyIcons[332] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy12,Icon="ButtonIcons.PS4_R2") | 
FPSGame | FPSButtonInfo | JoyIcons[333] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy13,Icon="ButtonIcons.PS4_Cross") | 
FPSGame | FPSButtonInfo | JoyIcons[334] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy14,Icon="ButtonIcons.PS4_Circle") | 
FPSGame | FPSButtonInfo | JoyIcons[335] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy15,Icon="ButtonIcons.PS4_Square") | 
FPSGame | FPSButtonInfo | JoyIcons[336] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_Joy16,Icon="ButtonIcons.PS4_Triangle") | 
FPSGame | FPSButtonInfo | JoyIcons[337] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_JoyX,Icon="ButtonIcons.PS4_Left_Stick_Horizontal") | 
FPSGame | FPSButtonInfo | JoyIcons[338] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_JoyY,Icon="ButtonIcons.PS4_Left_Stick_Vertical") | 
FPSGame | FPSButtonInfo | JoyIcons[339] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_JoyU,Icon="ButtonIcons.PS4_Right_Stick_Horizontal") | 
FPSGame | FPSButtonInfo | JoyIcons[340] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_JoyV,Icon="ButtonIcons.PS4_Right_Stick_Vertical") | 
FPSGame | FPSButtonInfo | JoyIcons[341] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_JoySlider1,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[342] | NOT_IN_ORIGINAL | (Type=JT_PS4,Key=IK_JoySlider2,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[343] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy1,Icon="ButtonIcons.WiiU_Dpad_Up") | 
FPSGame | FPSButtonInfo | JoyIcons[344] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy2,Icon="ButtonIcons.WiiU_Dpad_Down") | 
FPSGame | FPSButtonInfo | JoyIcons[345] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy3,Icon="ButtonIcons.WiiU_Dpad_Left") | 
FPSGame | FPSButtonInfo | JoyIcons[346] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy4,Icon="ButtonIcons.WiiU_Dpad_Right") | 
FPSGame | FPSButtonInfo | JoyIcons[347] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy5,Icon="ButtonIcons.WiiU_Plus") | 
FPSGame | FPSButtonInfo | JoyIcons[348] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy6,Icon="ButtonIcons.WiiU_Minus") | 
FPSGame | FPSButtonInfo | JoyIcons[349] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy7,Icon="ButtonIcons.WiiU_Left_Stick") | 
FPSGame | FPSButtonInfo | JoyIcons[350] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy8,Icon="ButtonIcons.WiiU_Right_Stick") | 
FPSGame | FPSButtonInfo | JoyIcons[351] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy9,Icon="ButtonIcons.WiiU_L") | 
FPSGame | FPSButtonInfo | JoyIcons[352] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy10,Icon="ButtonIcons.WiiU_R") | 
FPSGame | FPSButtonInfo | JoyIcons[353] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy11,Icon="ButtonIcons.WiiU_ZL") | 
FPSGame | FPSButtonInfo | JoyIcons[354] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy12,Icon="ButtonIcons.WiiU_ZR") | 
FPSGame | FPSButtonInfo | JoyIcons[355] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy13,Icon="ButtonIcons.WiiU_B") | 
FPSGame | FPSButtonInfo | JoyIcons[356] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy14,Icon="ButtonIcons.WiiU_A") | 
FPSGame | FPSButtonInfo | JoyIcons[357] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy15,Icon="ButtonIcons.WiiU_Y") | 
FPSGame | FPSButtonInfo | JoyIcons[358] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_Joy16,Icon="ButtonIcons.WiiU_X") | 
FPSGame | FPSButtonInfo | JoyIcons[359] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_JoyX,Icon="ButtonIcons.WiiU_Left_Stick_Horizontal") | 
FPSGame | FPSButtonInfo | JoyIcons[360] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_JoyY,Icon="ButtonIcons.WiiU_Left_Stick_Vertical") | 
FPSGame | FPSButtonInfo | JoyIcons[361] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_JoyU,Icon="ButtonIcons.WiiU_Right_Stick_Horizontal") | 
FPSGame | FPSButtonInfo | JoyIcons[362] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_JoyV,Icon="ButtonIcons.WiiU_Right_Stick_Vertical") | 
FPSGame | FPSButtonInfo | JoyIcons[363] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_JoySlider1,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[364] | NOT_IN_ORIGINAL | (Type=JT_Wii,Key=IK_JoySlider2,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[365] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy1,Icon="ButtonIcons.SteamDeck_DPad_Up") | 
FPSGame | FPSButtonInfo | JoyIcons[366] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy2,Icon="ButtonIcons.SteamDeck_DPad_Down") | 
FPSGame | FPSButtonInfo | JoyIcons[367] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy3,Icon="ButtonIcons.SteamDeck_DPad_Left") | 
FPSGame | FPSButtonInfo | JoyIcons[368] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy4,Icon="ButtonIcons.SteamDeck_DPad_Right") | 
FPSGame | FPSButtonInfo | JoyIcons[369] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy5,Icon="ButtonIcons.SteamDeck_Start") | 
FPSGame | FPSButtonInfo | JoyIcons[370] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy6,Icon="ButtonIcons.SteamDeck_Select") | 
FPSGame | FPSButtonInfo | JoyIcons[371] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy7,Icon="ButtonIcons.SteamDeck_Left_Stick_L3") | 
FPSGame | FPSButtonInfo | JoyIcons[372] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy8,Icon="ButtonIcons.SteamDeck_Right_Stick_R3") | 
FPSGame | FPSButtonInfo | JoyIcons[373] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy9,Icon="ButtonIcons.SteamDeck_L1") | 
FPSGame | FPSButtonInfo | JoyIcons[374] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy10,Icon="ButtonIcons.SteamDeck_R1") | 
FPSGame | FPSButtonInfo | JoyIcons[375] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy11,Icon="ButtonIcons.SteamDeck_L2") | 
FPSGame | FPSButtonInfo | JoyIcons[376] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy12,Icon="ButtonIcons.SteamDeck_R2") | 
FPSGame | FPSButtonInfo | JoyIcons[377] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy13,Icon="ButtonIcons.SteamDeck_A") | 
FPSGame | FPSButtonInfo | JoyIcons[378] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy14,Icon="ButtonIcons.SteamDeck_B") | 
FPSGame | FPSButtonInfo | JoyIcons[379] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy15,Icon="ButtonIcons.SteamDeck_X") | 
FPSGame | FPSButtonInfo | JoyIcons[380] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy16,Icon="ButtonIcons.SteamDeck_Y") | 
FPSGame | FPSButtonInfo | JoyIcons[381] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy17,Icon="ButtonIcons.SteamDeck_L4") | 
FPSGame | FPSButtonInfo | JoyIcons[382] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy18,Icon="ButtonIcons.SteamDeck_R4") | 
FPSGame | FPSButtonInfo | JoyIcons[383] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy19,Icon="ButtonIcons.SteamDeck_L5") | 
FPSGame | FPSButtonInfo | JoyIcons[384] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Joy20,Icon="ButtonIcons.SteamDeck_R5") | 
FPSGame | FPSButtonInfo | JoyIcons[385] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_JoyX,Icon="ButtonIcons.SteamDeck_Left_Stick_Horizontal") | 
FPSGame | FPSButtonInfo | JoyIcons[386] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_JoyY,Icon="ButtonIcons.SteamDeck_Left_Stick_Vertical") | 
FPSGame | FPSButtonInfo | JoyIcons[387] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_JoyU,Icon="ButtonIcons.SteamDeck_Right_Stick_Horizontal") | 
FPSGame | FPSButtonInfo | JoyIcons[388] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_JoyV,Icon="ButtonIcons.SteamDeck_Right_Stick_Vertical") | 
FPSGame | FPSButtonInfo | JoyIcons[389] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_JoyZ,Icon="ButtonIcons.SteamDeck_Left_Touchpad_Horizontal") | 
FPSGame | FPSButtonInfo | JoyIcons[390] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_JoyR,Icon="ButtonIcons.SteamDeck_Left_Touchpad_Vertical") | 
FPSGame | FPSButtonInfo | JoyIcons[391] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_JoyH,Icon="ButtonIcons.SteamDeck_Right_Touchpad_Horizontal ") | 
FPSGame | FPSButtonInfo | JoyIcons[392] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_JoyB,Icon="ButtonIcons.SteamDeck_Right_Touchpad_Vertical") | 
FPSGame | FPSButtonInfo | JoyIcons[393] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_JoySlider1,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[394] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_JoySlider2,Icon="") | 
FPSGame | FPSButtonInfo | JoyIcons[395] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Tab,Icon="ButtonIcons.SteamDeck_L4") | 
FPSGame | FPSButtonInfo | JoyIcons[397] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_K,Icon="ButtonIcons.SteamDeck_R4") | 
FPSGame | FPSButtonInfo | JoyIcons[398] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_T,Icon="ButtonIcons.SteamDeck_L5") | 
FPSGame | FPSButtonInfo | JoyIcons[399] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_Y,Icon="ButtonIcons.SteamDeck_R5") | 
FPSGame | FPSButtonInfo | JoyIcons[400] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_LeftBracket,Icon="ButtonIcons.SteamDeck_DPad_Left") | 
FPSGame | FPSButtonInfo | JoyIcons[401] | NOT_IN_ORIGINAL | (Type=JT_SteamDeck,Key=IK_RightBracket,Icon="ButtonIcons.SteamDeck_DPad_Right") | 
FPSGame | FPSButtonInfo | bTestLoad | NOT_IN_ORIGINAL | true | 
FPSGame | FPSHUD | CategoryFormats[0] | VALUE_DIFF | (XP=0.2,YP=0.2,HAlign=THA_Left,VAlign=TVA_Top,Stack=TS_Down,FontSize=1,bPlainFont=false,bAlwaysUseColor=true,Color=(R=180,G=10,B=10,A=255)) | (XP=-171997152.000000,YP=15809504460746362980766134025846784000.000000,HAlign=(INVALID),VAlign=(INVALID),Stack=(INVALID),FontSize=2084457676,bPlainFont=True,bAlwaysUseColor=True,Color=(B=2,G=114,R=5,A=34))
FPSGame | FPSHUD | SayColor | VALUE_DIFF | (R=211,G=199,B=156,A=255) | (B=156,G=199,R=211,A=255)
FPSGame | FPSHUD | TeamSayColor | VALUE_DIFF | (R=111,G=199,B=111,A=255) | (B=111,G=199,R=111,A=255)
FPSGame | FPSPawn | RotationRate | VALUE_DIFF | (Pitch=0,Yaw=65000,Roll=2048) | (Yaw=65000,Roll=2048)
FPSGame | FPSPlayer | JoyMouseInteractionClass | VALUE_DIFF | "UWindow.JoyMouseInteraction" | Class'UWindow.JoyMouseInteraction'
FPSGame | FPSPlayer | InputTrackerInteractionClass | VALUE_DIFF | "FPSGame.InputTrackerInteraction" | Class'FPSGame.InputTrackerInteraction'
FPSGame | FontInfo | ShadowOffsets[0] | NOT_IN_ORIGINAL | (X=0,Y=0) | 
FPSGame | FontInfo | ShadowOffsets[1] | NOT_IN_ORIGINAL | (X=0,Y=0) | 
FPSGame | FontInfo | ShadowOffsets[2] | NOT_IN_ORIGINAL | (X=0,Y=0) | 
FPSGame | FontInfo | ShadowOffsets[3] | VALUE_DIFF | (X=1,Y=0) | (X=1.000000)
FPSGame | FontInfo | ShadowOffsets[4] | VALUE_DIFF | (X=1,Y=1) | (X=1.000000,Y=1.000000)
FPSGame | FontInfo | ShadowOffsets[5] | VALUE_DIFF | (X=1,Y=1) | (X=1.000000,Y=1.000000)
FPSGame | FontInfo | ShadowOffsets[6] | VALUE_DIFF | (X=1,Y=1) | (X=1.000000,Y=1.000000)
FPSGame | FontInfo | ShadowOffsets[7] | VALUE_DIFF | (X=1,Y=1) | (X=1.000000,Y=1.000000)
FPSGame | FontInfo | ShadowOffsets[8] | VALUE_DIFF | (X=2,Y=2) | (X=2.000000,Y=2.000000)
FPSGame | FontInfo | ShadowOffsets[9] | VALUE_DIFF | (X=2,Y=2) | (X=2.000000,Y=2.000000)
FPSGame | FontInfo | ShadowOffsets[10] | VALUE_DIFF | (X=2,Y=2) | (X=2.000000,Y=2.000000)
FPSGame | FontInfo | ShadowOffsets[11] | NOT_IN_ORIGINAL | (X=0,Y=0) | 
FPSGame | FontInfo | ShadowOffsets[12] | NOT_IN_ORIGINAL | (X=0,Y=0) | 
FPSGame | FontInfo | ShadowOffsets[13] | NOT_IN_ORIGINAL | (X=0,Y=0) | 
FPSGame | FontInfo | ShadowOffsets[14] | VALUE_DIFF | (X=1,Y=0) | (X=1.000000)
FPSGame | FontInfo | ShadowOffsets[15] | VALUE_DIFF | (X=1,Y=1) | (X=1.000000,Y=1.000000)
FPSGame | FontInfo | ShadowOffsets[16] | VALUE_DIFF | (X=1,Y=1) | (X=1.000000,Y=1.000000)
FPSGame | FontInfo | ShadowOffsets[17] | VALUE_DIFF | (X=1,Y=1) | (X=1.000000,Y=1.000000)
FPSGame | FontInfo | ShadowOffsets[18] | VALUE_DIFF | (X=1,Y=1) | (X=1.000000,Y=1.000000)
FPSGame | FontInfo | ShadowOffsets[19] | VALUE_DIFF | (X=2,Y=2) | (X=2.000000,Y=2.000000)
FPSGame | FontInfo | ShadowOffsets[20] | VALUE_DIFF | (X=2,Y=2) | (X=2.000000,Y=2.000000)
FPSGame | FontInfo | ShadowOffsets[21] | VALUE_DIFF | (X=2,Y=2) | (X=2.000000,Y=2.000000)
FPSGame | FontInfo | TextColor | VALUE_DIFF | (R=180,G=10,B=10,A=255) | (B=10,G=10,R=180,A=255)
FPSGame | FontInfo | ShadowColor | VALUE_DIFF | (R=25,G=25,B=25,A=180) | (B=25,G=25,R=25,A=180)
FPSGame | KarmaBlockingVolume | BrushColor | VALUE_DIFF | (A=255,B=192,G=192,R=192) | (B=192,G=192,R=192,A=255)
FPSGame | MatTypeModifier | MatType | NOT_IN_ORIGINAL | Wood | 
FPSGame | PathBlockingVolume | BrushColor | VALUE_DIFF | (A=255,B=0,G=0,R=150) | (R=150,A=255)
FPSGame | PawnSpawner | Mesh | VALUE_DIFF | Mesh'Characters.Fem_SS_Shorts' | SkeletalMesh'Characters.Fem_SS_Shorts'
FPSGame | SoundRepeater | Texture | NOT_IN_ORIGINAL | Texture'PostEd.Icons_256.SoundRepeater' | 
FPSGame | SoundRepeater | DrawScale | NOT_IN_ORIGINAL | 0.25 | 
FPSGame | SoundThing | bHidden | NOT_IN_ORIGINAL | True | 
FPSGame | SoundThing | Texture | NOT_IN_ORIGINAL | Texture'PostEd.Icons_256.SoundThing' | 
FPSGame | SoundThing | bInitiallyTurnedOn | NOT_IN_ORIGINAL | true | 
FPSGame | SoundThing | bPickRandomSound | NOT_IN_ORIGINAL | true | 
FPSGame | SoundThing | Settings | NOT_IN_ORIGINAL | (General=(bAttenuate=true),PerSound=(PitchRange=(Min=1,Max=1),RadiusRange=(Min=100,Max=100),VolumeRange=(Min=1,Max=1))) | 
FPSGame | SoundThing | DrawScale | NOT_IN_ORIGINAL | 0.25 | 
FPSGame | TriggerLight | InitialState | VALUE_DIFF | TriggerControl | "TriggerControl"
FPSGame | WaterVolume | DistanceFogColor | VALUE_DIFF | (R=32,G=64,B=128,A=64) | (B=128,G=64,R=32,A=64)
FX | AnthBall | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | AnthBall | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | AnthBall | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=0.000000,Max=30.000000)) | 
FX | AnthBall | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | AnthBall | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.050000)) | 
FX | AnthBall | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | AnthBall | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | AnthBall | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=60.000000,Max=90.000000)) | 
FX | AnthBall | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | AnthBall | Texture | VALUE_DIFF | Texture'nathans.Skins.wispsmoke' | Texture'Engine.S_Emitter'
FX | AnthBall | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | AnthBall | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | AnthBall | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | AnthBall | LifetimeRange | NOT_IN_ORIGINAL | (Min=3.000000,Max=4.000000) | 
FX | AnthBall | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=-20.000000,Max=20.000000)) | 
FX | AnthBall | MaxAbsVelocity | NOT_IN_ORIGINAL | (X=50,Y=50,Z=50) | 
FX | AnthBall | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=0.200000,Max=0.200000)) | 
FX | AnthBall | Name | NOT_IN_ORIGINAL | "SpriteEmitter12" | 
FX | AnthCloud | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | AnthCloud | MaxParticles | NOT_IN_ORIGINAL | 6 | 
FX | AnthCloud | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-60.000000,Max=60.000000),Y=(Min=-60.000000,Max=60.000000),Z=(Min=-60.000000,Max=60.000000)) | 
FX | AnthCloud | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | AnthCloud | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.200000,Max=0.300000)) | 
FX | AnthCloud | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | AnthCloud | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | AnthCloud | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=5.000000)) | 
FX | AnthCloud | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
FX | AnthCloud | ParticlesPerSecond | NOT_IN_ORIGINAL | 1.000000 | 
FX | AnthCloud | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | AnthCloud | Texture | VALUE_DIFF | Texture'nathans.Skins.bubbles' | Texture'Engine.S_Emitter'
FX | AnthCloud | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | AnthCloud | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | AnthCloud | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | AnthCloud | LifetimeRange | NOT_IN_ORIGINAL | (Max=3.000000) | 
FX | AnthCloud | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=-3.000000,Max=3.000000)) | 
FX | AnthCloud | MaxAbsVelocity | NOT_IN_ORIGINAL | (X=50,Y=50,Z=50) | 
FX | AnthCloud | Name | NOT_IN_ORIGINAL | "SpriteEmitter14" | 
FX | AnthCloud | SizeScaleRepeats | NOT_IN_ORIGINAL | 2.000000 | 
FX | AnthPuff | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | AnthPuff | MaxParticles | NOT_IN_ORIGINAL | 5 | 
FX | AnthPuff | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | AnthPuff | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.200000,Max=0.300000)) | 
FX | AnthPuff | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | AnthPuff | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=2.000000,Max=4.000000)) | 
FX | AnthPuff | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 10.000000 | 
FX | AnthPuff | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | AnthPuff | Texture | VALUE_DIFF | Texture'nathans.Skins.bubbles' | Texture'Engine.S_Emitter'
FX | AnthPuff | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | AnthPuff | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | AnthPuff | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | AnthPuff | LifetimeRange | NOT_IN_ORIGINAL | (Max=3.000000) | 
FX | AnthPuff | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-9.000000,Max=30.000000)) | 
FX | AnthPuff | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=1.800000,Max=1.800000),Y=(Min=1.800000,Max=1.800000),Z=(Min=1.800000,Max=1.800000)) | 
FX | AnthPuff | Name | NOT_IN_ORIGINAL | "SpriteEmitter14" | 
FX | AnthPuff | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-130.000000,Max=130.000000),Y=(Min=-130.000000,Max=130.000000),Z=(Min=-130.000000,Max=130.000000)) | 
FX | AnthPuff | SizeScaleRepeats | NOT_IN_ORIGINAL | 2.000000 | 
FX | AnthTrailMidPoint | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | AnthTrailMidPoint | FadeOutStartTime | NOT_IN_ORIGINAL | 4.000000 | 
FX | AnthTrailMidPoint | FadeOut | NOT_IN_ORIGINAL | True | 
FX | AnthTrailMidPoint | MaxParticles | NOT_IN_ORIGINAL | 9 | 
FX | AnthTrailMidPoint | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-60.000000,Max=60.000000),Y=(Min=-60.000000,Max=60.000000),Z=(Min=-60.000000,Max=60.000000)) | 
FX | AnthTrailMidPoint | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | AnthTrailMidPoint | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.200000,Max=0.300000)) | 
FX | AnthTrailMidPoint | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | AnthTrailMidPoint | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=5.000000)) | 
FX | AnthTrailMidPoint | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | AnthTrailMidPoint | Texture | VALUE_DIFF | Texture'nathans.Skins.bubbles' | Texture'Engine.S_Emitter'
FX | AnthTrailMidPoint | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | AnthTrailMidPoint | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | AnthTrailMidPoint | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | AnthTrailMidPoint | LifetimeRange | NOT_IN_ORIGINAL | (Max=5.000000) | 
FX | AnthTrailMidPoint | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=-3.000000,Max=3.000000)) | 
FX | AnthTrailMidPoint | MaxAbsVelocity | NOT_IN_ORIGINAL | (X=50,Y=50,Z=50) | 
FX | AnthTrailMidPoint | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter14" | 
FX | AnthTrailMidPoint | SizeScaleRepeats | NOT_IN_ORIGINAL | 2.000000 | 
FX | AnthTrailMidPoint | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 10.000000 | 
FX | AnthTrailMidPoint | ParticlesPerSecond | NOT_IN_ORIGINAL | 10.000000 | 
FX | BabeExplosion | MaxParticles | NOT_IN_ORIGINAL | 30 | 
FX | BabeExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Max=30.000000)) | 
FX | BabeExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | BabeExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX | BabeExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | BabeExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | BabeExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=40.000000,Max=60.000000)) | 
FX | BabeExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 400.000000 | 
FX | BabeExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | BabeExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | BabeExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | BabeExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | BabeExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | BabeExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.500000,Max=3.000000) | 
FX | BabeExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=20.000000,Max=250.000000)) | 
FX | BabeExplosion | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=1.000000,Max=1.000000)) | 
FX | BabeExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter64" | 
FX | BabeExplosion | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | BabeExplosion | FadeOutStartTime | NOT_IN_ORIGINAL | 2.000000 | 
FX | BabeExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
FX | BabeExplosion | FadeInEndTime | NOT_IN_ORIGINAL | 1.000000 | 
FX | BabeExplosion | FadeIn | NOT_IN_ORIGINAL | True | 
FX | BabeExplosion | StartLocationShape | NOT_IN_ORIGINAL | PTLS_Sphere | 
FX | BabeExplosion | SphereRadiusRange | NOT_IN_ORIGINAL | (Min=10.000000,Max=50.000000) | 
FX | BabeExplosion | StartVelocityRadialRange | NOT_IN_ORIGINAL | (Min=-30.000000,Max=-300.000000) | 
FX | BabeExplosion | GetVelocityDirectionFrom | NOT_IN_ORIGINAL | PTVD_AddRadial | 
FX | BabeExplosion | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | BabeExplosion | StartLocationOffset | NOT_IN_ORIGINAL | (Z=-50.000000) | 
FX | BarrelExplodable | Name | NOT_IN_ORIGINAL | "KarmaParams0" | 
FX | BarrelExplodable | KFriction | NOT_IN_ORIGINAL | 0.90000 | 
FX | BarrelExplodable | KParams | VALUE_DIFF | KarmaParams'KarmaParams0' | KarmaParams'FX.KarmaParams13'
FX | BloodChunksDripping | Acceleration | NOT_IN_ORIGINAL | (Z=-300.000000) | 
FX | BloodChunksDripping | MaxParticles | NOT_IN_ORIGINAL | 20 | 
FX | BloodChunksDripping | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
FX | BloodChunksDripping | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | BloodChunksDripping | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=2.000000)) | 
FX | BloodChunksDripping | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | BloodChunksDripping | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | BloodChunksDripping | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=9.000000,Max=15.000000)) | 
FX | BloodChunksDripping | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | BloodChunksDripping | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodchunks1' | Texture'Engine.S_Emitter'
FX | BloodChunksDripping | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | BloodChunksDripping | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | BloodChunksDripping | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | BloodChunksDripping | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.600000,Max=0.900000) | 
FX | BloodChunksDripping | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-30.000000,Max=30.000000)) | 
FX | BloodChunksDripping | Name | NOT_IN_ORIGINAL | "SpriteEmitter11" | 
FX | BloodDripFeeder | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | BloodDripFeeder | Acceleration | NOT_IN_ORIGINAL | (Z=-200.000000) | 
FX | BloodDripFeeder | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | BloodDripFeeder | ColorScaleRepeats | NOT_IN_ORIGINAL | 2.000000 | 
FX | BloodDripFeeder | FadeOutStartTime | NOT_IN_ORIGINAL | 0.150000 | 
FX | BloodDripFeeder | FadeOut | NOT_IN_ORIGINAL | True | 
FX | BloodDripFeeder | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | BloodDripFeeder | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | BloodDripFeeder | SizeScaleRepeats | NOT_IN_ORIGINAL | 2.000000 | 
FX | BloodDripFeeder | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=8.000000,Max=12.000000),Y=(Min=22.000000,Max=32.000000)) | 
FX | BloodDripFeeder | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | BloodDripFeeder | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodsplat' | Texture'Engine.S_Emitter'
FX | BloodDripFeeder | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | BloodDripFeeder | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | BloodDripFeeder | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | BloodDripFeeder | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.800000,Max=1.200000) | 
FX | BloodDripFeeder | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000),Z=(Min=20.000000,Max=40.000000)) | 
FX | BloodDripFeeder | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter6" | 
FX | BloodDripFeeder | FadeInEndTime | NOT_IN_ORIGINAL | 0.100000 | 
FX | BloodDripFeeder | FadeIn | NOT_IN_ORIGINAL | True | 
FX | BloodDripFeeder | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-7.000000,Max=7.000000),Y=(Min=-7.000000,Max=7.000000),Z=(Max=10.000000)) | 
FX | BloodDripFeeder | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | BloodDripTrail | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | BloodDripTrail | Acceleration | NOT_IN_ORIGINAL | (Z=-500.000000) | 
FX | BloodDripTrail | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | BloodDripTrail | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | BloodDripTrail | LocationShapeExtend | NOT_IN_ORIGINAL | PTLSE_Line | 
FX | BloodDripTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | BloodDripTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=3.000000),Y=(Min=1.500000,Max=3.000000)) | 
FX | BloodDripTrail | ParticlesPerSecond | NOT_IN_ORIGINAL | 2.000000 | 
FX | BloodDripTrail | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 2.000000 | 
FX | BloodDripTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | BloodDripTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.drip1' | Texture'Engine.S_Emitter'
FX | BloodDripTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=2.000000) | 
FX | BloodDripTrail | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter13" | 
FX | BloodFlowTrail | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | BloodFlowTrail | FadeOutStartTime | NOT_IN_ORIGINAL | 25.000000 | 
FX | BloodFlowTrail | FadeOut | NOT_IN_ORIGINAL | True | 
FX | BloodFlowTrail | MaxParticles | NOT_IN_ORIGINAL | 35 | 
FX | BloodFlowTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | BloodFlowTrail | UniformSize | NOT_IN_ORIGINAL | True | 
FX | BloodFlowTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=6.000000,Max=8.000000),Y=(Min=6.000000,Max=8.000000)) | 
FX | BloodFlowTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | BloodFlowTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodflowsplat' | Texture'Engine.S_Emitter'
FX | BloodFlowTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | BloodFlowTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | BloodFlowTrail | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | BloodFlowTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=30.000000,Max=30.000000) | 
FX | BloodFlowTrail | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter6" | 
FX | BloodPourFeeder | SecondsBeforeInactive | NOT_IN_ORIGINAL | 100.000000 | 
FX | BloodPourFeeder | Acceleration | NOT_IN_ORIGINAL | (Z=-1800.000000) | 
FX | BloodPourFeeder | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | BloodPourFeeder | FadeInEndTime | NOT_IN_ORIGINAL | 0.300000 | 
FX | BloodPourFeeder | FadeIn | NOT_IN_ORIGINAL | True | 
FX | BloodPourFeeder | FadeOut | NOT_IN_ORIGINAL | True | 
FX | BloodPourFeeder | MaxParticles | NOT_IN_ORIGINAL | 25 | 
FX | BloodPourFeeder | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | BloodPourFeeder | SizeScaleRepeats | NOT_IN_ORIGINAL | 3.000000 | 
FX | BloodPourFeeder | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=1.800000),Y=(Min=0.800000,Max=1.800000)) | 
FX | BloodPourFeeder | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | BloodPourFeeder | Texture | VALUE_DIFF | Texture'nathans.Skins.drips1' | Texture'Engine.S_Emitter'
FX | BloodPourFeeder | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.300000,Max=1.600000) | 
FX | BloodPourFeeder | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=150.000000,Max=150.000000),Z=(Min=200.000000,Max=200.000000)) | 
FX | BloodPourFeeder | Name | NOT_IN_ORIGINAL | "SpriteEmitter1" | 
FX | BloodPourFeeder | FadeOutStartTime | NOT_IN_ORIGINAL | 1.100000 | 
FX | BloodPourFeeder | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | BloodPourFeeder | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.200000,Max=0.500000)) | 
FX | BloodPourFeeder | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | BloodPourFeeder | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | BloodPourFeeder | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | BloodPuddle | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | BloodPuddle | FadeOutStartTime | NOT_IN_ORIGINAL | 0.500000 | 
FX | BloodPuddle | FadeOut | NOT_IN_ORIGINAL | True | 
FX | BloodPuddle | FadeInEndTime | NOT_IN_ORIGINAL | 0.200000 | 
FX | BloodPuddle | FadeIn | NOT_IN_ORIGINAL | True | 
FX | BloodPuddle | MaxParticles | NOT_IN_ORIGINAL | 4 | 
FX | BloodPuddle | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | BloodPuddle | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=20.000000),Y=(Min=20.000000,Max=20.000000)) | 
FX | BloodPuddle | Texture | VALUE_DIFF | Texture'nathans.Skins.Bloodpuddle1' | Texture'Engine.S_Emitter'
FX | BloodPuddle | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | BloodPuddle | Name | NOT_IN_ORIGINAL | "SpriteEmitter7" | 
FX | BloodRippleEmitter | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | BloodRippleEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | BloodRippleEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000)) | 
FX | BloodRippleEmitter | StartLocationOffset | NOT_IN_ORIGINAL | (Z=5.000000) | 
FX | BloodRippleEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | BloodRippleEmitter | UniformSize | NOT_IN_ORIGINAL | True | 
FX | BloodRippleEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.700000,Max=2.000000)) | 
FX | BloodRippleEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | BloodRippleEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.Bubble' | Texture'Engine.S_Emitter'
FX | BloodRippleEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.500000) | 
FX | BloodRippleEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter11" | 
FX | BloodRippleEmitter | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | BloodRippleEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-80.000000,Max=80.000000),Y=(Min=-80.000000,Max=80.000000)) | 
FX | BloodRippleEmitter | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=5.000000),Y=(Min=3.000000,Max=5.000000)) | 
FX | BloodSplashEmitter | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | BloodSplashEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | BloodSplashEmitter | MaxParticles | NOT_IN_ORIGINAL | 20 | 
FX | BloodSplashEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | BloodSplashEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=5.000000),Y=(Min=3.000000,Max=8.000000)) | 
FX | BloodSplashEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | BloodSplashEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodpour1' | Texture'Engine.S_Emitter'
FX | BloodSplashEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | BloodSplashEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | BloodSplashEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | BloodSplashEmitter | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | BloodSplashEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.300000,Max=0.600000) | 
FX | BloodSplashEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=1.000000,Max=10.000000)) | 
FX | BloodSplashEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter7" | 
FX | BloodTrail | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | BloodTrail | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | BloodTrail | FadeOut | NOT_IN_ORIGINAL | True | 
FX | BloodTrail | MaxParticles | NOT_IN_ORIGINAL | 50 | 
FX | BloodTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | BloodTrail | UniformSize | NOT_IN_ORIGINAL | True | 
FX | BloodTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=6.000000,Max=10.000000)) | 
FX | BloodTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | BloodTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.Bloodsplat' | Texture'Engine.S_Emitter'
FX | BloodTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | BloodTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | BloodTrail | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | BloodTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=30.000000,Max=30.000000) | 
FX | BloodTrail | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter8" | 
FX | BloodyUrinePourFeeder | Acceleration | NOT_IN_ORIGINAL | (Z=-1800.000000) | 
FX | BloodyUrinePourFeeder | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | BloodyUrinePourFeeder | FadeInEndTime | NOT_IN_ORIGINAL | 0.300000 | 
FX | BloodyUrinePourFeeder | FadeIn | NOT_IN_ORIGINAL | True | 
FX | BloodyUrinePourFeeder | FadeOut | NOT_IN_ORIGINAL | True | 
FX | BloodyUrinePourFeeder | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX | BloodyUrinePourFeeder | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | BloodyUrinePourFeeder | SizeScaleRepeats | NOT_IN_ORIGINAL | 3.000000 | 
FX | BloodyUrinePourFeeder | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=1.800000),Y=(Min=0.800000,Max=1.800000)) | 
FX | BloodyUrinePourFeeder | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | BloodyUrinePourFeeder | Texture | VALUE_DIFF | Texture'nathans.Skins.drips1' | Texture'Engine.S_Emitter'
FX | BloodyUrinePourFeeder | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.300000,Max=1.600000) | 
FX | BloodyUrinePourFeeder | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=150.000000,Max=150.000000),Z=(Min=200.000000,Max=200.000000)) | 
FX | BloodyUrinePourFeeder | Name | NOT_IN_ORIGINAL | "SpriteEmitter1" | 
FX | BloodyUrinePourFeeder | FadeOutStartTime | NOT_IN_ORIGINAL | 1.100000 | 
FX | BloodyUrinePourFeeder | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | BloodyUrinePourFeeder | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.200000,Max=0.500000)) | 
FX | BloodyUrinePourFeeder | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | BloodyUrinePourFeeder | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | BloodyUrinePourFeeder | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | BloodyUrinePourFeeder | MyType | VALUE_DIFF | FLUID_TYPE_BloodyUrinePourFeeder | FLUID_TYPE_Blood
FX | BulletSparkPack | mysparkclass | VALUE_DIFF | Fx.SparkHitMachineGun | Class'FX.SparkHitMachineGun'
FX | CarExplodable | Name | NOT_IN_ORIGINAL | "KarmaParams0" | 
FX | CarExplodable | KFriction | NOT_IN_ORIGINAL | 0.970000 | 
FX | CarExplodable | KImpactThreshold | NOT_IN_ORIGINAL | 600 | 
FX | CarExplodable | KParams | VALUE_DIFF | KarmaParams'KarmaParams0' | KarmaParams'FX.KarmaParams0'
FX | CarExplodable | ReplaceSkins[0] | VALUE_DIFF | (NewSkin=Shader'P2R_Tex_D.cars.police_car_d_shad',OldSkin=Texture'Timb.cars.car_copcar_new') | (NewSkin=IntProperty'FX.Window.Bump.Damage',OldSkin=ObjectProperty'FX.FluidFeeder.FStarter')
FX | CarExplodable | ReplaceSkins[1] | VALUE_DIFF | (NewSkin=Shader'P2R_Tex_D.cars.security_car_shader',OldSkin=Texture'Timb.cars.cop_car_security') | (NewSkin=Shader'P2R_Tex_D.cars.police_car_d_shad',OldSkin=Class'FX.GasTrail')
FX | CarExplodable | ReplaceSkins[2] | VALUE_DIFF | (NewSkin=Shader'P2R_Tex_D.cars.security_car_vandalized_shader',OldSkin=Texture'Timb.cars.cop_car_security_vandalized') | (NewSkin=ObjectProperty'FX.FluidFeeder.FStarter',OldSkin=Texture'Timb.cars.car_copcar_new')
FX | CarExplodable | ReplaceSkins[3] | VALUE_DIFF | (NewSkin=Texture'P2R_Tex_D.cars.police_car_d',OldSkin=Texture'Timb.cars.car_copcar_new') | (OldSkin=IntProperty'FX.Window.Bump.Damage')
FX | CarExplodable | ReplaceSkins[4] | VALUE_DIFF | (NewSkin=Texture'P2R_Tex_D.cars.security_car',OldSkin=Texture'Timb.cars.cop_car_security') | (NewSkin=ObjectProperty'FX.FluidFeeder.FStarter',OldSkin=Shader'P2R_Tex_D.cars.security_car_shader')
FX | CarExplodable | ReplaceSkins[5] | VALUE_DIFF | (NewSkin=Texture'P2R_Tex_D.cars.security_car_vandalized',OldSkin=Texture'Timb.cars.cop_car_security_vandalized') | (NewSkin=Class'FX.GasTrail',OldSkin=ObjectProperty'FX.FluidFeeder.FStarter')
FX | CarExplodable | ReplaceSkins[6] | VALUE_DIFF | (NewSkin=Shader'JW_textures.cars.polarbear_shader',OldSkin=Texture'Zo_Industrial.Other.zo_polarbear_car') | (NewSkin=Texture'Timb.cars.cop_car_security')
FX | CarExplodable | ReplaceDamagedSkins[0] | VALUE_DIFF | (NewSkin=Texture'P2R_Tex_D.cars.police_car_d_burnt',OldSkin=Texture'Timb.cars.car_copcar_new_burnt') | (NewSkin=IntProperty'FX.Window.Bump.Damage',OldSkin=ObjectProperty'FX.FluidFeeder.FStarter')
FX | CarExplodable | ReplaceDamagedSkins[1] | VALUE_DIFF | (NewSkin=Texture'P2R_Tex_D.cars.security_car_burnt',OldSkin=Texture'Timb.cars.car_copcar_security_burnt') | (NewSkin=Texture'P2R_Tex_D.cars.police_car_d_burnt',OldSkin=Class'FX.GasTrail')
FX | CarExplodable | ReplaceDamagedSkins[2] | VALUE_DIFF | (NewSkin=Texture'P2R_Tex_D.cars.security_car_vandalized_burnt',OldSkin=Texture'Timb.cars.car_copcar_security_vandalized_burnt') | (NewSkin=ObjectProperty'FX.FluidFeeder.FStarter',OldSkin=Texture'Timb.cars.car_copcar_new_burnt')
FX | CarExplodable | ReplaceDamagedSkins[3] | VALUE_DIFF | (NewSkin=Texture'JW_textures.cars.zo_polarbear_car_burnt_new',OldSkin=Texture'Timb.cars.car_copcar_new_burnt') | (OldSkin=IntProperty'FX.Window.Bump.Damage')
FX | CatExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-1000.000000) | 
FX | CatExplosion | MaxParticles | NOT_IN_ORIGINAL | 4 | 
FX | CatExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-15.000000,Max=15.000000)) | 
FX | CatExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | CatExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
FX | CatExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | CatExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | CatExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=60.000000,Max=100.000000)) | 
FX | CatExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | CatExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | CatExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | CatExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | CatExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | CatExplosion | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | CatExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=3.000000,Max=3.000000) | 
FX | CatExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-300.000000,Max=300.000000),Y=(Min=-300.000000,Max=300.000000),Z=(Max=300.000000)) | 
FX | CatExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter5" | 
FX | CatExplosion | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'Timb_mesh.fooo.nasty_deli2_timb' | 
FX | CatExplosion | UseCollision | NOT_IN_ORIGINAL | True | 
FX | CatExplosion | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.500000),Y=(Min=0.500000,Max=0.500000),Z=(Min=0.500000,Max=0.500000)) | 
FX | CatExplosion | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | CatExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | CatnipPuff | Acceleration | NOT_IN_ORIGINAL | (Z=-10.000000) | 
FX | CatnipPuff | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | CatnipPuff | FadeInEndTime | NOT_IN_ORIGINAL | 1.000000 | 
FX | CatnipPuff | FadeIn | NOT_IN_ORIGINAL | True | 
FX | CatnipPuff | MaxParticles | NOT_IN_ORIGINAL | 4 | 
FX | CatnipPuff | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=-10.000000,Max=-10.000000)) | 
FX | CatnipPuff | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | CatnipPuff | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
FX | CatnipPuff | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | CatnipPuff | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | CatnipPuff | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=25.000000)) | 
FX | CatnipPuff | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | CatnipPuff | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | CatnipPuff | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | CatnipPuff | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | CatnipPuff | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | CatnipPuff | LifetimeRange | NOT_IN_ORIGINAL | (Min=3.000000,Max=3.000000) | 
FX | CatnipPuff | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=20.000000,Max=25.000000)) | 
FX | CatnipPuff | Name | NOT_IN_ORIGINAL | "SpriteEmitter49" | 
FX | ChemBall | LocationShapeExtend | NOT_IN_ORIGINAL | PTLSE_Circle | 
FX | ChemBall | UseColorScale | NOT_IN_ORIGINAL | true | 
FX | ChemBall | Acceleration | NOT_IN_ORIGINAL | (Z=60.000000) | 
FX | ChemBall | FadeOut | NOT_IN_ORIGINAL | True | 
FX | ChemBall | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | ChemBall | StartLocationRange | NOT_IN_ORIGINAL | (Z=(Min=0.000000,Max=50.000000)) | 
FX | ChemBall | SphereRadiusRange | NOT_IN_ORIGINAL | (Max=40.000000) | 
FX | ChemBall | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | ChemBall | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | ChemBall | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.100000,Max=0.200000)) | 
FX | ChemBall | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | ChemBall | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=5.000000)) | 
FX | ChemBall | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 10.000000 | 
FX | ChemBall | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | ChemBall | Texture | VALUE_DIFF | Texture'nathans.Skins.bubbles' | Texture'Engine.S_Emitter'
FX | ChemBall | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | ChemBall | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | ChemBall | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | ChemBall | LifetimeRange | NOT_IN_ORIGINAL | (Min=6.000000,Max=8.000000) | 
FX | ChemBall | StartVelocityRange | NOT_IN_ORIGINAL | (Z=(Min=0.000000,Max=20.000000)) | 
FX | ChemBall | StartVelocityRadialRange | NOT_IN_ORIGINAL | (Min=-50.000000,Max=-150.000000) | 
FX | ChemBall | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=0.800000),Y=(Min=0.800000,Max=0.800000),Z=(Min=1.000000,Max=1.000000)) | 
FX | ChemBall | GetVelocityDirectionFrom | NOT_IN_ORIGINAL | PTVD_AddRadial | 
FX | ChemBall | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter14" | 
FX | ChemBall | SizeScaleRepeats | NOT_IN_ORIGINAL | 3.000000 | 
FX | ChemBase | MaxParticles | NOT_IN_ORIGINAL | 5 | 
FX | ChemBase | UseColorScale | NOT_IN_ORIGINAL | true | 
FX | ChemBase | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-30.000000,Max=30.000000)) | 
FX | ChemBase | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | ChemBase | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
FX | ChemBase | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | ChemBase | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | ChemBase | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=170.000000,Max=220.000000)) | 
FX | ChemBase | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | ChemBase | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | ChemBase | Texture | VALUE_DIFF | Texture'nathans.Skins.expl1color' | Texture'Engine.S_Emitter'
FX | ChemBase | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | ChemBase | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | ChemBase | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | ChemBase | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.00000,Max=2.500000) | 
FX | ChemBase | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-300.000000,Max=300.000000),Y=(Min=-300.000000,Max=300.000000),Z=(Min=-100.000000,Max=100.000000)) | 
FX | ChemBase | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=2.000000,Max=2.000000),Y=(Min=2.000000,Max=2.000000),Z=(Min=2.000000,Max=2.000000)) | 
FX | ChemBase | Name | NOT_IN_ORIGINAL | "SpriteEmitter21" | 
FX | ChemHeadEmitter | UseColorScale | NOT_IN_ORIGINAL | true | 
FX | ChemHeadEmitter | Acceleration | NOT_IN_ORIGINAL | (Z=-100.000000) | 
FX | ChemHeadEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | ChemHeadEmitter | MaxParticles | NOT_IN_ORIGINAL | 2 | 
FX | ChemHeadEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-5.000000,Max=5.000000)) | 
FX | ChemHeadEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | ChemHeadEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
FX | ChemHeadEmitter | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | ChemHeadEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | ChemHeadEmitter | UseRegularSizeScale | NOT_IN_ORIGINAL | True | 
FX | ChemHeadEmitter | SizeScaleRepeats | NOT_IN_ORIGINAL | 3.000000 | 
FX | ChemHeadEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=40.000000)) | 
FX | ChemHeadEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | ChemHeadEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | ChemHeadEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | ChemHeadEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | ChemHeadEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.200000,Max=1.400000) | 
FX | ChemHeadEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=0.000000,Max=30.000000)) | 
FX | ChemHeadEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter14" | 
FX | ChemHeadEmitter | FadeInEndTime | NOT_IN_ORIGINAL | 0.300000 | 
FX | ChemHeadEmitter | FadeIn | NOT_IN_ORIGINAL | True | 
FX | ChemHeadEmitter | FadeOutStartTime | NOT_IN_ORIGINAL | 0.300000 | 
FX | ChemHeadEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | ChemHurtEmitter | UseColorScale | NOT_IN_ORIGINAL | true | 
FX | ChemHurtEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | ChemHurtEmitter | MaxParticles | NOT_IN_ORIGINAL | 4 | 
FX | ChemHurtEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-15.000000,Max=15.000000)) | 
FX | ChemHurtEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | ChemHurtEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
FX | ChemHurtEmitter | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | ChemHurtEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | ChemHurtEmitter | UseRegularSizeScale | NOT_IN_ORIGINAL | True | 
FX | ChemHurtEmitter | SizeScaleRepeats | NOT_IN_ORIGINAL | 3.000000 | 
FX | ChemHurtEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=50.000000,Max=60.000000)) | 
FX | ChemHurtEmitter | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | ChemHurtEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | ChemHurtEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | ChemHurtEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | ChemHurtEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | ChemHurtEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.600000) | 
FX | ChemHurtEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-5.000000,Max=5.000000)) | 
FX | ChemHurtEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter14" | 
FX | ChemHurtEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | ChemPillar | UseColorScale | NOT_IN_ORIGINAL | true | 
FX | ChemPillar | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX | ChemPillar | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-30.000000,Max=30.000000)) | 
FX | ChemPillar | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | ChemPillar | StartLocationOffset | NOT_IN_ORIGINAL | (Z=-20.0) | 
FX | ChemPillar | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.100000,Max=0.200000)) | 
FX | ChemPillar | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | ChemPillar | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | ChemPillar | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=5.000000)) | 
FX | ChemPillar | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | ChemPillar | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | ChemPillar | Texture | VALUE_DIFF | Texture'nathans.Skins.bubbles' | Texture'Engine.S_Emitter'
FX | ChemPillar | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | ChemPillar | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | ChemPillar | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | ChemPillar | LifetimeRange | NOT_IN_ORIGINAL | (Min=5.000000,Max=7.000000) | 
FX | ChemPillar | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=10.000000,Max=30.000000)) | 
FX | ChemPillar | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.500000),Y=(Min=0.500000,Max=0.500000)) | 
FX | ChemPillar | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter15" | 
FX | ChemPillar | FadeOut | NOT_IN_ORIGINAL | True | 
FX | ChemPillar | SizeScaleRepeats | NOT_IN_ORIGINAL | 3.000000 | 
FX | ChemPillar | Velocity | VALUE_DIFF | (Z=1000) | (Z=1000.000000)
FX | DirtClodsMachineGun | Acceleration | NOT_IN_ORIGINAL | (Z=-1000.000000) | 
FX | DirtClodsMachineGun | UseCollision | NOT_IN_ORIGINAL | True | 
FX | DirtClodsMachineGun | DampingFactorRange | NOT_IN_ORIGINAL | (Z=(Min=0.500000)) | 
FX | DirtClodsMachineGun | MaxParticles | NOT_IN_ORIGINAL | 2 | 
FX | DirtClodsMachineGun | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | DirtClodsMachineGun | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=2.000000)) | 
FX | DirtClodsMachineGun | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | DirtClodsMachineGun | DampRotation | NOT_IN_ORIGINAL | True | 
FX | DirtClodsMachineGun | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | DirtClodsMachineGun | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=2.000000,Max=4.000000)) | 
FX | DirtClodsMachineGun | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 10.000000 | 
FX | DirtClodsMachineGun | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | DirtClodsMachineGun | Texture | VALUE_DIFF | Texture'nathans.Skins.darkchunks' | Texture'Engine.S_Emitter'
FX | DirtClodsMachineGun | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | DirtClodsMachineGun | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | DirtClodsMachineGun | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | DirtClodsMachineGun | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=2.000000) | 
FX | DirtClodsMachineGun | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-250.000000,Max=250.000000),Y=(Min=-250.000000,Max=250.000000),Z=(Min=-250.000000,Max=250.000000)) | 
FX | DirtClodsMachineGun | Name | NOT_IN_ORIGINAL | "SpriteEmitter12" | 
FX | DirtClodsMachineGun | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
FX | DogExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-1000.000000) | 
FX | DogExplosion | MaxParticles | NOT_IN_ORIGINAL | 5 | 
FX | DogExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-15.000000,Max=15.000000)) | 
FX | DogExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | DogExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
FX | DogExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | DogExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | DogExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=60.000000,Max=100.000000)) | 
FX | DogExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | DogExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | DogExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | DogExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | DogExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | DogExplosion | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | DogExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=3.000000,Max=3.000000) | 
FX | DogExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-300.000000,Max=300.000000),Y=(Min=-300.000000,Max=300.000000),Z=(Max=300.000000)) | 
FX | DogExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter5" | 
FX | DogExplosion | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'Timb_mesh.fooo.nasty_deli2_timb' | 
FX | DogExplosion | UseCollision | NOT_IN_ORIGINAL | True | 
FX | DogExplosion | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.500000),Y=(Min=0.500000,Max=0.500000),Z=(Min=0.500000,Max=0.500000)) | 
FX | DogExplosion | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | DogExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | DustHeadShotPuff | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | DustHeadShotPuff | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | DustHeadShotPuff | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | DustHeadShotPuff | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX | DustHeadShotPuff | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | DustHeadShotPuff | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | DustHeadShotPuff | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=15.000000,Max=30.000000)) | 
FX | DustHeadShotPuff | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | DustHeadShotPuff | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | DustHeadShotPuff | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | DustHeadShotPuff | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | DustHeadShotPuff | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | DustHeadShotPuff | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | DustHeadShotPuff | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.300000,Max=1.800000) | 
FX | DustHeadShotPuff | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=0.000000,Max=200.000000),) | 
FX | DustHeadShotPuff | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=1.000000,Max=1.000000)) | 
FX | DustHeadShotPuff | Name | NOT_IN_ORIGINAL | "SpriteEmitter10" | 
FX | DustHitPuff | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | DustHitPuff | MaxParticles | NOT_IN_ORIGINAL | 3 | 
FX | DustHitPuff | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | DustHitPuff | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX | DustHitPuff | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | DustHitPuff | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | DustHitPuff | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=15.000000,Max=30.000000)) | 
FX | DustHitPuff | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | DustHitPuff | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | DustHitPuff | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | DustHitPuff | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | DustHitPuff | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | DustHitPuff | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | DustHitPuff | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.700000,Max=1.000000) | 
FX | DustHitPuff | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-20.000000,Max=20.000000),) | 
FX | DustHitPuff | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX | DustHitPuff | Name | NOT_IN_ORIGINAL | "SpriteEmitter10" | 
FX | ExplodedHeadEffects | Acceleration | NOT_IN_ORIGINAL | (Z=-1000.000000) | 
FX | ExplodedHeadEffects | MaxParticles | NOT_IN_ORIGINAL | 4 | 
FX | ExplodedHeadEffects | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-5.000000,Max=5.000000)) | 
FX | ExplodedHeadEffects | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | ExplodedHeadEffects | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
FX | ExplodedHeadEffects | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | ExplodedHeadEffects | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=40.000000,Max=90.000000)) | 
FX | ExplodedHeadEffects | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
FX | ExplodedHeadEffects | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | ExplodedHeadEffects | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | ExplodedHeadEffects | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | ExplodedHeadEffects | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | ExplodedHeadEffects | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | ExplodedHeadEffects | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
FX | ExplodedHeadEffects | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-120.000000,Max=120.000000),Y=(Min=-120.000000,Max=120.000000),Z=(Max=240.000000)) | 
FX | ExplodedHeadEffects | Name | NOT_IN_ORIGINAL | "SpriteEmitter5" | 
FX | ExplodedHeadEffects | UseCollision | NOT_IN_ORIGINAL | True | 
FX | ExplodedHeadEffects | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.500000),Y=(Min=0.500000,Max=0.500000),Z=(Min=0.000000,Max=0.300000)) | 
FX | ExplodedHeadEffects | DampRotation | NOT_IN_ORIGINAL | True | 
FX | ExplodedHeadEffects | RotationDampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.100000,Max=0.300000)) | 
FX | ExplodedHeadEffects | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Forward | 
FX | ExplodedHeadEffects | UniformSize | NOT_IN_ORIGINAL | True | 
FX | ExplodedHeadEffects | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | ExplodedHeadEffects | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | ExplodedHeadEffects | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireBall | LocationShapeExtend | NOT_IN_ORIGINAL | PTLSE_Circle | 
FX | FireBall | Acceleration | NOT_IN_ORIGINAL | (Z=60.000000) | 
FX | FireBall | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireBall | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX | FireBall | SphereRadiusRange | NOT_IN_ORIGINAL | (Max=10.000000) | 
FX | FireBall | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireBall | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX | FireBall | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireBall | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=120.000000,Max=180.000000)) | 
FX | FireBall | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | FireBall | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | FireBall | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup2' | Texture'Engine.S_Emitter'
FX | FireBall | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireBall | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireBall | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireBall | LifetimeRange | NOT_IN_ORIGINAL | (Min=4.000000,Max=5.000000) | 
FX | FireBall | StartVelocityRange | NOT_IN_ORIGINAL | (Z=(Min=150.000000,Max=200.000000)) | 
FX | FireBall | StartVelocityRadialRange | NOT_IN_ORIGINAL | (Min=-150.000000,Max=-150.000000) | 
FX | FireBall | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=0.800000),Y=(Min=0.800000,Max=0.800000),Z=(Min=1.000000,Max=1.000000)) | 
FX | FireBall | GetVelocityDirectionFrom | NOT_IN_ORIGINAL | PTVD_AddRadial | 
FX | FireBall | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter13" | 
FX | FireCatEmitter | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
FX | FireCatEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireCatEmitter | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | FireCatEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireCatEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-20.000000,Max=100.000000)) | 
FX | FireCatEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX | FireCatEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireCatEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=50.000000,Max=100.000000)) | 
FX | FireCatEmitter | ParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
FX | FireCatEmitter | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
FX | FireCatEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | FireCatEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'PostEd.Icons_256.FireEmitter'
FX | FireCatEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireCatEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireCatEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireCatEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.500000,Max=2.500000) | 
FX | FireCatEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=70.000000,Max=120.000000)) | 
FX | FireCatEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter13" | 
FX | FireElephantEmitter | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
FX | FireElephantEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireElephantEmitter | MaxParticles | NOT_IN_ORIGINAL | 30 | 
FX | FireElephantEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireElephantEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-125.000000,Max=125.000000),Y=(Min=-125.000000,Max=125.000000),Z=(Max=150.000000)) | 
FX | FireElephantEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX | FireElephantEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireElephantEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=75.000000,Max=125.000000)) | 
FX | FireElephantEmitter | ParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
FX | FireElephantEmitter | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
FX | FireElephantEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | FireElephantEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'PostEd.Icons_256.FireEmitter'
FX | FireElephantEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireElephantEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireElephantEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireElephantEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.500000,Max=3.500000) | 
FX | FireElephantEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=70.000000,Max=120.000000)) | 
FX | FireElephantEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter13" | 
FX | FireElephantHeadEmitter | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
FX | FireElephantHeadEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireElephantHeadEmitter | MaxParticles | NOT_IN_ORIGINAL | 25 | 
FX | FireElephantHeadEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireElephantHeadEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-125.000000,Max=125.000000),Y=(Min=-125.000000,Max=125.000000),Z=(Min=50.000000,Max=150.000000)) | 
FX | FireElephantHeadEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX | FireElephantHeadEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireElephantHeadEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=75.000000,Max=125.000000)) | 
FX | FireElephantHeadEmitter | ParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
FX | FireElephantHeadEmitter | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
FX | FireElephantHeadEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | FireElephantHeadEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'PostEd.Icons_256.FireEmitter'
FX | FireElephantHeadEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireElephantHeadEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireElephantHeadEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireElephantHeadEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
FX | FireElephantHeadEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=70.000000,Max=120.000000)) | 
FX | FireElephantHeadEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter13" | 
FX | FireHeadEmitter | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
FX | FireHeadEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireHeadEmitter | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | FireHeadEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireHeadEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-20.000000,Max=100.000000)) | 
FX | FireHeadEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX | FireHeadEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireHeadEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=35.000000,Max=60.000000)) | 
FX | FireHeadEmitter | ParticlesPerSecond | NOT_IN_ORIGINAL | 2.000000 | 
FX | FireHeadEmitter | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 2.000000 | 
FX | FireHeadEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | FireHeadEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'PostEd.Icons_256.FireEmitter'
FX | FireHeadEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireHeadEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireHeadEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireHeadEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.500000,Max=2.500000) | 
FX | FireHeadEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=70.000000,Max=120.000000)) | 
FX | FireHeadEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter13" | 
FX | FireLimbEmitter | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
FX | FireLimbEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireLimbEmitter | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | FireLimbEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-20.000000,Max=100.000000)) | 
FX | FireLimbEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireLimbEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX | FireLimbEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireLimbEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=35.000000,Max=60.000000)) | 
FX | FireLimbEmitter | ParticlesPerSecond | NOT_IN_ORIGINAL | 2.000000 | 
FX | FireLimbEmitter | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 2.000000 | 
FX | FireLimbEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | FireLimbEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'PostEd.Icons_256.FireEmitter'
FX | FireLimbEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireLimbEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireLimbEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireLimbEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.500000,Max=2.500000) | 
FX | FireLimbEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=70.000000,Max=120.000000)) | 
FX | FireLimbEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter22" | 
FX | FireMatch | Acceleration | NOT_IN_ORIGINAL | (Z=50.000000) | 
FX | FireMatch | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | FireMatch | FadeOutStartTime | NOT_IN_ORIGINAL | 0.500000 | 
FX | FireMatch | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireMatch | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | FireMatch | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | FireMatch | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireMatch | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.050000)) | 
FX | FireMatch | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireMatch | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=8.000000,Max=8.000000),Y=(Min=8.000000,Max=8.000000)) | 
FX | FireMatch | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | FireMatch | Texture | VALUE_DIFF | Texture'nathans.Skins.FireMatch' | Texture'PostEd.Icons_256.FireEmitter'
FX | FireMatch | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.800000,Max=0.800000) | 
FX | FireMatch | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000)) | 
FX | FireMatch | Name | NOT_IN_ORIGINAL | "SpriteEmitter14" | 
FX | FireMatch | Acc | VALUE_DIFF | (Z=-400) | (Z=-400.000000)
FX | FireMatchFPS | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | FireMatchFPS | FadeOutStartTime | NOT_IN_ORIGINAL | 0.350000 | 
FX | FireMatchFPS | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireMatchFPS | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | FireMatchFPS | MaxParticles | NOT_IN_ORIGINAL | 6 | 
FX | FireMatchFPS | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireMatchFPS | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.050000)) | 
FX | FireMatchFPS | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireMatchFPS | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.950000,Max=1.100000),Y=(Min=0.950000,Max=1.100000)) | 
FX | FireMatchFPS | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | FireMatchFPS | Texture | VALUE_DIFF | Texture'nathans.Skins.FireMatch' | Texture'Engine.S_Emitter'
FX | FireMatchFPS | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.700000,Max=0.700000) | 
FX | FireMatchFPS | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-0.300000,Max=0.300000),Y=(Min=-0.300000,Max=0.300000),Z=(Min=0.250000,Max=3.500000)) | 
FX | FireMatchFPS | Name | NOT_IN_ORIGINAL | "SpriteEmitter14" | 
FX | FireNapalmPuddle | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
FX | FireNapalmPuddle | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireNapalmPuddle | MaxParticles | NOT_IN_ORIGINAL | 80 | 
FX | FireNapalmPuddle | StartLocationOffset | NOT_IN_ORIGINAL | (Z=-15.000000) | 
FX | FireNapalmPuddle | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireNapalmPuddle | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | FireNapalmPuddle | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireNapalmPuddle | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=40.000000,Max=80.000000)) | 
FX | FireNapalmPuddle | ParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | FireNapalmPuddle | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | FireNapalmPuddle | Texture | VALUE_DIFF | Texture'nathans.Skins.firenapalm' | Texture'PostEd.Icons_256.FireEmitter'
FX | FireNapalmPuddle | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireNapalmPuddle | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireNapalmPuddle | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireNapalmPuddle | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.50000,Max=0.600000) | 
FX | FireNapalmPuddle | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000),Z=(Min=300.000000,Max=600.000000)) | 
FX | FireNapalmPuddle | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter8" | 
FX | FireNapalmStreak | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
FX | FireNapalmStreak | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireNapalmStreak | MaxParticles | NOT_IN_ORIGINAL | 25 | 
FX | FireNapalmStreak | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-5.000000)) | 
FX | FireNapalmStreak | StartLocationOffset | NOT_IN_ORIGINAL | (Z=-5.000000) | 
FX | FireNapalmStreak | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireNapalmStreak | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | FireNapalmStreak | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireNapalmStreak | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=45.000000,Max=85.000000)) | 
FX | FireNapalmStreak | ParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | FireNapalmStreak | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | FireNapalmStreak | Texture | VALUE_DIFF | Texture'nathans.Skins.firenapalm' | Texture'PostEd.Icons_256.FireEmitter'
FX | FireNapalmStreak | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireNapalmStreak | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireNapalmStreak | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireNapalmStreak | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.40000,Max=0.600000) | 
FX | FireNapalmStreak | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000),Z=(Min=200.000000,Max=300.000000)) | 
FX | FireNapalmStreak | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter4" | 
FX | FirePillar | LocationShapeExtend | NOT_IN_ORIGINAL | PTLSE_Circle | 
FX | FirePillar | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FirePillar | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX | FirePillar | SphereRadiusRange | NOT_IN_ORIGINAL | (Max=50.000000) | 
FX | FirePillar | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FirePillar | StartLocationOffset | NOT_IN_ORIGINAL | (Z=-20.0) | 
FX | FirePillar | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX | FirePillar | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FirePillar | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=50.000000,Max=100.000000)) | 
FX | FirePillar | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
FX | FirePillar | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | FirePillar | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup2' | Texture'Engine.S_Emitter'
FX | FirePillar | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FirePillar | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FirePillar | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FirePillar | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.100000) | 
FX | FirePillar | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=150.000000,Max=600.000000)) | 
FX | FirePillar | StartVelocityRadialRange | NOT_IN_ORIGINAL | (Min=300.000000,Max=300.000000) | 
FX | FirePillar | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=2.000000,Max=2.000000),Y=(Min=2.000000,Max=2.000000)) | 
FX | FirePillar | GetVelocityDirectionFrom | NOT_IN_ORIGINAL | PTVD_AddRadial | 
FX | FirePillar | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter14" | 
FX | FirePuddle | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
FX | FirePuddle | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FirePuddle | MaxParticles | NOT_IN_ORIGINAL | 80 | 
FX | FirePuddle | StartLocationOffset | NOT_IN_ORIGINAL | (Z=-5.000000) | 
FX | FirePuddle | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FirePuddle | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | FirePuddle | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FirePuddle | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=40.000000,Max=80.000000)) | 
FX | FirePuddle | ParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | FirePuddle | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | FirePuddle | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | FirePuddle | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup3' | Texture'PostEd.Icons_256.FireEmitter'
FX | FirePuddle | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FirePuddle | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FirePuddle | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FirePuddle | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.600000,Max=0.900000) | 
FX | FirePuddle | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=160.000000,Max=400.000000)) | 
FX | FirePuddle | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter8" | 
FX | FirePuddleBurst | FadeOutStartTime | NOT_IN_ORIGINAL | 0.500000 | 
FX | FirePuddleBurst | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FirePuddleBurst | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX | FirePuddleBurst | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-50.000000,Max=50.000000),Y=(Min=-50.000000,Max=50.000000),Z=(Min=-30.000000,Max=30.000000)) | 
FX | FirePuddleBurst | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FirePuddleBurst | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | FirePuddleBurst | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FirePuddleBurst | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=40.000000,Max=80.000000)) | 
FX | FirePuddleBurst | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 30.000000 | 
FX | FirePuddleBurst | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | FirePuddleBurst | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup3' | Texture'Engine.S_Emitter'
FX | FirePuddleBurst | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FirePuddleBurst | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FirePuddleBurst | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FirePuddleBurst | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.200000,Max=1.400000) | 
FX | FirePuddleBurst | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=15.000000,Max=15.000000),Y=(Min=15.000000,Max=15.000000),Z=(Min=300.000000,Max=400.000000)) | 
FX | FirePuddleBurst | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter22" | 
FX | FireSizeableEmitter | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
FX | FireSizeableEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireSizeableEmitter | MaxParticles | NOT_IN_ORIGINAL | 7 | 
FX | FireSizeableEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireSizeableEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-40.000000,Max=40.000000),Y=(Min=-40.000000,Max=40.000000),Z=(Min=-20.000000,Max=150.000000)) | 
FX | FireSizeableEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX | FireSizeableEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireSizeableEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=50.000000,Max=100.000000)) | 
FX | FireSizeableEmitter | ParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
FX | FireSizeableEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | FireSizeableEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'PostEd.Icons_256.FireEmitter'
FX | FireSizeableEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireSizeableEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireSizeableEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireSizeableEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
FX | FireSizeableEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=70.000000,Max=120.000000)) | 
FX | FireSizeableEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter13" | 
FX | FireSmall | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
FX | FireSmall | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireSmall | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX | FireSmall | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=0.000000,Max=0.000000)) | 
FX | FireSmall | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireSmall | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | FireSmall | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireSmall | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=45.000000)) | 
FX | FireSmall | ParticlesPerSecond | NOT_IN_ORIGINAL | 15.000000 | 
FX | FireSmall | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 15.000000 | 
FX | FireSmall | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup2' | Texture'PostEd.Icons_256.FireEmitter'
FX | FireSmall | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireSmall | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireSmall | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireSmall | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.700000) | 
FX | FireSmall | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=150.000000,Max=250.000000)) | 
FX | FireSmall | Name | NOT_IN_ORIGINAL | "SpriteEmitter8" | 
FX | FireStarterFeeder | FadeOutStartTime | NOT_IN_ORIGINAL | 1.000000 | 
FX | FireStarterFeeder | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireStarterFeeder | MaxParticles | NOT_IN_ORIGINAL | 20 | 
FX | FireStarterFeeder | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireStarterFeeder | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | FireStarterFeeder | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireStarterFeeder | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=45.000000)) | 
FX | FireStarterFeeder | ParticlesPerSecond | NOT_IN_ORIGINAL | 20.000000 | 
FX | FireStarterFeeder | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 20.000000 | 
FX | FireStarterFeeder | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | FireStarterFeeder | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup3' | Texture'Engine.S_Emitter'
FX | FireStarterFeeder | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireStarterFeeder | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireStarterFeeder | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireStarterFeeder | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.800000,Max=1.500000) | 
FX | FireStarterFeeder | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=30.000000,Max=100.000000)) | 
FX | FireStarterFeeder | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter3" | 
FX | FireStarterFollow | FadeOutStartTime | NOT_IN_ORIGINAL | 1.000000 | 
FX | FireStarterFollow | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireStarterFollow | MaxParticles | NOT_IN_ORIGINAL | 20 | 
FX | FireStarterFollow | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireStarterFollow | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | FireStarterFollow | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireStarterFollow | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=45.000000)) | 
FX | FireStarterFollow | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | FireStarterFollow | Texture | VALUE_DIFF | Texture'nathans.Skins.fireblue' | Texture'Engine.S_Emitter'
FX | FireStarterFollow | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireStarterFollow | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireStarterFollow | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireStarterFollow | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.800000,Max=1.500000) | 
FX | FireStarterFollow | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=30.000000,Max=100.000000)) | 
FX | FireStarterFollow | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter3" | 
FX | FireStarterRing | FadeOutStartTime | NOT_IN_ORIGINAL | 0.500000 | 
FX | FireStarterRing | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireStarterRing | MaxParticles | NOT_IN_ORIGINAL | 50 | 
FX | FireStarterRing | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireStarterRing | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | FireStarterRing | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireStarterRing | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=10.000000,Max=40.000000)) | 
FX | FireStarterRing | ParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | FireStarterRing | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | FireStarterRing | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | FireStarterRing | Texture | VALUE_DIFF | Texture'nathans.Skins.fireblue' | Texture'Engine.S_Emitter'
FX | FireStarterRing | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireStarterRing | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireStarterRing | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireStarterRing | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.400000,Max=0.600000) | 
FX | FireStarterRing | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=30.000000,Max=150.000000)) | 
FX | FireStarterRing | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter2" | 
FX | FireStreak | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
FX | FireStreak | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireStreak | MaxParticles | NOT_IN_ORIGINAL | 25 | 
FX | FireStreak | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-5.000000)) | 
FX | FireStreak | StartLocationOffset | NOT_IN_ORIGINAL | (Z=-5.000000) | 
FX | FireStreak | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireStreak | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | FireStreak | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireStreak | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=40.000000,Max=80.000000)) | 
FX | FireStreak | ParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | FireStreak | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | FireStreak | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | FireStreak | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup3' | Texture'PostEd.Icons_256.FireEmitter'
FX | FireStreak | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireStreak | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireStreak | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireStreak | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.450000,Max=0.700000) | 
FX | FireStreak | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=120.000000,Max=220.000000)) | 
FX | FireStreak | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter4" | 
FX | FireWoof | FadeInEndTime | NOT_IN_ORIGINAL | 0.300000 | 
FX | FireWoof | FadeIn | NOT_IN_ORIGINAL | True | 
FX | FireWoof | FadeOutStartTime | NOT_IN_ORIGINAL | 2.000000 | 
FX | FireWoof | FadeOut | NOT_IN_ORIGINAL | True | 
FX | FireWoof | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX | FireWoof | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-60.000000,Max=60.000000),Y=(Min=-60.000000,Max=60.000000),Z=(Min=-40.000000)) | 
FX | FireWoof | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FireWoof | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | FireWoof | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | FireWoof | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=40.000000,Max=100.000000)) | 
FX | FireWoof | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | FireWoof | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup' | Texture'Engine.S_Emitter'
FX | FireWoof | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FireWoof | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | FireWoof | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | FireWoof | LifetimeRange | NOT_IN_ORIGINAL | (Min=3.000000) | 
FX | FireWoof | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=300.000000,Max=360.000000)) | 
FX | FireWoof | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=0.650000,Max=0.650000)) | 
FX | FireWoof | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter16" | 
FX | Flies | Acceleration | NOT_IN_ORIGINAL | (Z=200.000000) | 
FX | Flies | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | Flies | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-100.000000,Max=100.000000),Y=(Min=-100.000000,Max=100.000000),Z=(Min=-100.000000,Max=100.000000)) | 
FX | Flies | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | Flies | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=30.000000,Max=40.000000)) | 
FX | Flies | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | Flies | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=6.000000,Max=10.000000)) | 
FX | Flies | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | Flies | Texture | VALUE_DIFF | Texture'nathans.Skins.Fly' | Texture'Engine.S_Emitter'
FX | Flies | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | Flies | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | Flies | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | Flies | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=5.000000) | 
FX | Flies | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-100.000000,Max=100.000000),Y=(Min=-100.000000,Max=100.000000),Z=(Min=-100.000000,Max=100.000000)) | 
FX | Flies | Name | NOT_IN_ORIGINAL | "SpriteEmitter8" | 
FX | FluidTrailStarter | VolumeGravityVector | VALUE_DIFF | (Z=-800) | (Z=-800.000000)
FX | FoodCrumbs | Acceleration | NOT_IN_ORIGINAL | (Z=-600.000000) | 
FX | FoodCrumbs | UseCollision | NOT_IN_ORIGINAL | True | 
FX | FoodCrumbs | DampingFactorRange | NOT_IN_ORIGINAL | (Z=(Min=0.400000,Max=0.500000)) | 
FX | FoodCrumbs | UseMaxCollisions | NOT_IN_ORIGINAL | True | 
FX | FoodCrumbs | MaxCollisions | NOT_IN_ORIGINAL | (Min=3.000000,Max=3.000000) | 
FX | FoodCrumbs | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | FoodCrumbs | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | FoodCrumbs | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FoodCrumbs | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | FoodCrumbs | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | FoodCrumbs | DampRotation | NOT_IN_ORIGINAL | True | 
FX | FoodCrumbs | RotationDampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.800000)) | 
FX | FoodCrumbs | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=2.000000),Y=(Min=10.000000,Max=30.000000)) | 
FX | FoodCrumbs | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 7.000000 | 
FX | FoodCrumbs | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaModulate_MightNotFogCorrectly | 
FX | FoodCrumbs | Texture | VALUE_DIFF | Texture'nathans.Skins.concrete1' | Texture'Engine.S_Emitter'
FX | FoodCrumbs | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FoodCrumbs | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | FoodCrumbs | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | FoodCrumbs | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=2.000000) | 
FX | FoodCrumbs | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-50.000000,Max=50.000000),Y=(Min=-50.000000,Max=50.000000),Z=(Max=100.000000)) | 
FX | FoodCrumbs | Name | NOT_IN_ORIGINAL | "SpriteEmitter9" | 
FX | FoodCrumbsMP | Acceleration | NOT_IN_ORIGINAL | (Z=-600.000000) | 
FX | FoodCrumbsMP | UseCollision | NOT_IN_ORIGINAL | True | 
FX | FoodCrumbsMP | DampingFactorRange | NOT_IN_ORIGINAL | (Z=(Min=0.400000,Max=0.500000)) | 
FX | FoodCrumbsMP | UseMaxCollisions | NOT_IN_ORIGINAL | True | 
FX | FoodCrumbsMP | MaxCollisions | NOT_IN_ORIGINAL | (Min=3.000000,Max=3.000000) | 
FX | FoodCrumbsMP | MaxParticles | NOT_IN_ORIGINAL | 9 | 
FX | FoodCrumbsMP | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | FoodCrumbsMP | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | FoodCrumbsMP | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | FoodCrumbsMP | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | FoodCrumbsMP | DampRotation | NOT_IN_ORIGINAL | True | 
FX | FoodCrumbsMP | RotationDampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.800000)) | 
FX | FoodCrumbsMP | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=2.000000),Y=(Min=10.000000,Max=30.000000)) | 
FX | FoodCrumbsMP | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
FX | FoodCrumbsMP | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaModulate_MightNotFogCorrectly | 
FX | FoodCrumbsMP | Texture | VALUE_DIFF | Texture'nathans.Skins.concrete1' | Texture'Engine.S_Emitter'
FX | FoodCrumbsMP | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | FoodCrumbsMP | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | FoodCrumbsMP | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | FoodCrumbsMP | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=2.000000) | 
FX | FoodCrumbsMP | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-50.000000,Max=50.000000),Y=(Min=-50.000000,Max=80.000000),Z=(Max=150.000000)) | 
FX | FoodCrumbsMP | Name | NOT_IN_ORIGINAL | "SpriteEmitter9" | 
FX | GasBodyDrip | Acceleration | NOT_IN_ORIGINAL | (Z=-300.000000) | 
FX | GasBodyDrip | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | GasBodyDrip | MaxParticles | NOT_IN_ORIGINAL | 12 | 
FX | GasBodyDrip | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=40.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Max=55.000000)) | 
FX | GasBodyDrip | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=1.300000)) | 
FX | GasBodyDrip | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | GasBodyDrip | UniformSize | NOT_IN_ORIGINAL | True | 
FX | GasBodyDrip | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | GasBodyDrip | Texture | VALUE_DIFF | Texture'nathans.Skins.drip1' | Texture'Engine.S_Emitter'
FX | GasBodyDrip | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GasBodyDrip | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GasBodyDrip | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | GasBodyDrip | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | GasBodyDrip | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-30.000000,Max=30.000000)) | 
FX | GasBodyDrip | Name | NOT_IN_ORIGINAL | "SpriteEmitter35" | 
FX | GasDripFeeder | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | GasDripFeeder | Acceleration | NOT_IN_ORIGINAL | (Z=-200.000000) | 
FX | GasDripFeeder | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | GasDripFeeder | ColorScaleRepeats | NOT_IN_ORIGINAL | 2.000000 | 
FX | GasDripFeeder | FadeOutStartTime | NOT_IN_ORIGINAL | 0.150000 | 
FX | GasDripFeeder | FadeOut | NOT_IN_ORIGINAL | True | 
FX | GasDripFeeder | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | GasDripFeeder | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | GasDripFeeder | SizeScaleRepeats | NOT_IN_ORIGINAL | 2.000000 | 
FX | GasDripFeeder | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=8.000000,Max=12.000000),Y=(Min=22.000000,Max=32.000000)) | 
FX | GasDripFeeder | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | GasDripFeeder | Texture | VALUE_DIFF | Texture'nathans.Skins.gassplat1' | Texture'Engine.S_Emitter'
FX | GasDripFeeder | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GasDripFeeder | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | GasDripFeeder | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | GasDripFeeder | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.800000,Max=1.200000) | 
FX | GasDripFeeder | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=20.000000,Max=30.000000)) | 
FX | GasDripFeeder | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter6" | 
FX | GasDripFeeder | FadeInEndTime | NOT_IN_ORIGINAL | 0.100000 | 
FX | GasDripFeeder | FadeIn | NOT_IN_ORIGINAL | True | 
FX | GasDripFeeder | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-4.000000,Max=4.000000),Y=(Min=-4.000000,Max=4.000000),Z=(Max=5.000000)) | 
FX | GasDripFeeder | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | GasDripTrail | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | GasDripTrail | Acceleration | NOT_IN_ORIGINAL | (Z=-500.000000) | 
FX | GasDripTrail | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | GasDripTrail | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | GasDripTrail | LocationShapeExtend | NOT_IN_ORIGINAL | PTLSE_Line | 
FX | GasDripTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | GasDripTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=3.000000),Y=(Min=1.500000,Max=3.000000)) | 
FX | GasDripTrail | ParticlesPerSecond | NOT_IN_ORIGINAL | 2.000000 | 
FX | GasDripTrail | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 2.000000 | 
FX | GasDripTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | GasDripTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.drip1' | Texture'Engine.S_Emitter'
FX | GasDripTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=2.000000) | 
FX | GasDripTrail | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter13" | 
FX | GasFlowTrail | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | GasFlowTrail | FadeOutStartTime | NOT_IN_ORIGINAL | 55.000000 | 
FX | GasFlowTrail | FadeOut | NOT_IN_ORIGINAL | True | 
FX | GasFlowTrail | MaxParticles | NOT_IN_ORIGINAL | 20 | 
FX | GasFlowTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | GasFlowTrail | UniformSize | NOT_IN_ORIGINAL | True | 
FX | GasFlowTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=10.000000,Max=15.000000),Y=(Min=10.000000,Max=15.000000)) | 
FX | GasFlowTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | GasFlowTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.gassplat1' | Texture'Engine.S_Emitter'
FX | GasFlowTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GasFlowTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | GasFlowTrail | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | GasFlowTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=60.000000,Max=60.000000) | 
FX | GasFlowTrail | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter6" | 
FX | GasHeadDrip | Acceleration | NOT_IN_ORIGINAL | (Z=-300.000000) | 
FX | GasHeadDrip | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | GasHeadDrip | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | GasHeadDrip | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=12.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Max=10.000000)) | 
FX | GasHeadDrip | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=1.300000)) | 
FX | GasHeadDrip | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | GasHeadDrip | UniformSize | NOT_IN_ORIGINAL | True | 
FX | GasHeadDrip | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | GasHeadDrip | Texture | VALUE_DIFF | Texture'nathans.Skins.drip1' | Texture'Engine.S_Emitter'
FX | GasHeadDrip | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GasHeadDrip | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GasHeadDrip | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | GasHeadDrip | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | GasHeadDrip | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-30.000000,Max=30.000000)) | 
FX | GasHeadDrip | Name | NOT_IN_ORIGINAL | "SpriteEmitter35" | 
FX | GasPourFeeder | Acceleration | NOT_IN_ORIGINAL | (Z=-1350.000000) | 
FX | GasPourFeeder | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | GasPourFeeder | FadeOutStartTime | NOT_IN_ORIGINAL | 0.800000 | 
FX | GasPourFeeder | FadeOut | NOT_IN_ORIGINAL | True | 
FX | GasPourFeeder | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | GasPourFeeder | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | GasPourFeeder | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=15.000000,Max=30.000000),Y=(Min=30.000000,Max=60.000000)) | 
FX | GasPourFeeder | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | GasPourFeeder | Texture | VALUE_DIFF | Texture'nathans.Skins.pour2' | Texture'Engine.S_Emitter'
FX | GasPourFeeder | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.3000000) | 
FX | GasPourFeeder | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=150.000000,Max=150.000000),Z=(Min=200.000000,Max=200.000000)) | 
FX | GasPourFeeder | Name | NOT_IN_ORIGINAL | "SpriteEmitter3" | 
FX | GasPourFeeder | FadeInEndTime | NOT_IN_ORIGINAL | 0.750000 | 
FX | GasPourFeeder | FadeIn | NOT_IN_ORIGINAL | True | 
FX | GasPourFeeder | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | GasPourFeeder | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | GasPourFeeder | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | GasPuddle | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | GasPuddle | FadeOutStartTime | NOT_IN_ORIGINAL | 0.500000 | 
FX | GasPuddle | FadeOut | NOT_IN_ORIGINAL | True | 
FX | GasPuddle | FadeInEndTime | NOT_IN_ORIGINAL | 0.200000 | 
FX | GasPuddle | FadeIn | NOT_IN_ORIGINAL | True | 
FX | GasPuddle | MaxParticles | NOT_IN_ORIGINAL | 4 | 
FX | GasPuddle | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | GasPuddle | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=20.000000),Y=(Min=20.000000,Max=20.000000)) | 
FX | GasPuddle | Texture | VALUE_DIFF | Texture'nathans.Skins.GasPuddle' | Texture'Engine.S_Emitter'
FX | GasPuddle | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GasPuddle | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | GasPuddle | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | GasPuddle | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | GasPuddle | Name | NOT_IN_ORIGINAL | "SpriteEmitter7" | 
FX | GasRippleEmitter | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | GasRippleEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | GasRippleEmitter | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | GasRippleEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000)) | 
FX | GasRippleEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | GasRippleEmitter | UniformSize | NOT_IN_ORIGINAL | True | 
FX | GasRippleEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=30.000000,Max=40.000000),Y=(Min=30.000000,Max=40.000000)) | 
FX | GasRippleEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | GasRippleEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.waterblobs' | Texture'Engine.S_Emitter'
FX | GasRippleEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GasRippleEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | GasRippleEmitter | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | GasRippleEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.700000,Max=1.000000) | 
FX | GasRippleEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter18" | 
FX | GasSmallBodyDrip | Acceleration | NOT_IN_ORIGINAL | (Z=-300.000000) | 
FX | GasSmallBodyDrip | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | GasSmallBodyDrip | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | GasSmallBodyDrip | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=10.000000,Max=30.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Max=35.000000)) | 
FX | GasSmallBodyDrip | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=1.300000)) | 
FX | GasSmallBodyDrip | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | GasSmallBodyDrip | UniformSize | NOT_IN_ORIGINAL | True | 
FX | GasSmallBodyDrip | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | GasSmallBodyDrip | Texture | VALUE_DIFF | Texture'nathans.Skins.drip1' | Texture'Engine.S_Emitter'
FX | GasSmallBodyDrip | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GasSmallBodyDrip | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GasSmallBodyDrip | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | GasSmallBodyDrip | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | GasSmallBodyDrip | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-30.000000,Max=30.000000)) | 
FX | GasSmallBodyDrip | Name | NOT_IN_ORIGINAL | "SpriteEmitter35" | 
FX | GasSplashEmitterLarge | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | GasSplashEmitterLarge | Acceleration | NOT_IN_ORIGINAL | (Z=-150.000000) | 
FX | GasSplashEmitterLarge | FadeOut | NOT_IN_ORIGINAL | True | 
FX | GasSplashEmitterLarge | MaxParticles | NOT_IN_ORIGINAL | 3 | 
FX | GasSplashEmitterLarge | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | GasSplashEmitterLarge | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=35.000000,Max=40.000000),Y=(Min=35.000000,Max=40.000000)) | 
FX | GasSplashEmitterLarge | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | GasSplashEmitterLarge | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | GasSplashEmitterLarge | Texture | VALUE_DIFF | Texture'nathans.Skins.gassplash' | Texture'Engine.S_Emitter'
FX | GasSplashEmitterLarge | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GasSplashEmitterLarge | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | GasSplashEmitterLarge | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | GasSplashEmitterLarge | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | GasSplashEmitterLarge | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.600000,Max=1.500000) | 
FX | GasSplashEmitterLarge | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000)) | 
FX | GasSplashEmitterLarge | Name | NOT_IN_ORIGINAL | "SpriteEmitter38" | 
FX | GasSplashEmitterLarge | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000)) | 
FX | GasSplashEmitterLarge | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=4.000000),Y=(Min=3.000000,Max=4.000000)) | 
FX | GasSplashEmitterLarge | WarmupTicksPerSecond | NOT_IN_ORIGINAL | 0.100000 | 
FX | GasSplashEmitterLarge | RelativeWarmupTime | NOT_IN_ORIGINAL | 1.000000 | 
FX | GasSplashEmitterMed | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | GasSplashEmitterMed | FadeOut | NOT_IN_ORIGINAL | True | 
FX | GasSplashEmitterMed | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | GasSplashEmitterMed | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000)) | 
FX | GasSplashEmitterMed | StartLocationOffset | NOT_IN_ORIGINAL | (Z=5.000000) | 
FX | GasSplashEmitterMed | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | GasSplashEmitterMed | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=10.000000,Max=14.000000),Y=(Min=25.000000,Max=35.000000)) | 
FX | GasSplashEmitterMed | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | GasSplashEmitterMed | Texture | VALUE_DIFF | Texture'nathans.Skins.gassplash' | Texture'Engine.S_Emitter'
FX | GasSplashEmitterMed | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GasSplashEmitterMed | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | GasSplashEmitterMed | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | GasSplashEmitterMed | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | GasSplashEmitterMed | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.300000,Max=0.600000) | 
FX | GasSplashEmitterMed | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-100.000000,Max=100.000000),Y=(Min=-100.000000,Max=100.000000),Z=(Min=70.000000,Max=120.000000)) | 
FX | GasSplashEmitterMed | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=1.000000,Max=5.000000)) | 
FX | GasSplashEmitterMed | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter8" | 
FX | GasSplashEmitterSmall | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | GasSplashEmitterSmall | FadeOut | NOT_IN_ORIGINAL | True | 
FX | GasSplashEmitterSmall | MaxParticles | NOT_IN_ORIGINAL | 3 | 
FX | GasSplashEmitterSmall | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | GasSplashEmitterSmall | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=25.000000,Max=30.000000),Y=(Min=25.000000,Max=30.000000)) | 
FX | GasSplashEmitterSmall | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | GasSplashEmitterSmall | Texture | VALUE_DIFF | Texture'nathans.Skins.fluidripple' | Texture'Engine.S_Emitter'
FX | GasSplashEmitterSmall | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GasSplashEmitterSmall | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | GasSplashEmitterSmall | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | GasSplashEmitterSmall | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | GasSplashEmitterSmall | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.800000) | 
FX | GasSplashEmitterSmall | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-100.000000,Max=100.000000),Y=(Min=-100.000000,Max=100.000000),Z=(Min=40.000000,Max=60.000000)) | 
FX | GasSplashEmitterSmall | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=1.000000,Max=5.000000)) | 
FX | GasSplashEmitterSmall | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter18" | 
FX | GasSplashEmitterSmall | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-7.000000,Max=7.000000),Y=(Min=-7.000000,Max=7.000000)) | 
FX | GasTrail | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | GasTrail | FadeOut | NOT_IN_ORIGINAL | True | 
FX | GasTrail | MaxParticles | NOT_IN_ORIGINAL | 40 | 
FX | GasTrail | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=30.000000)) | 
FX | GasTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | GasTrail | UniformSize | NOT_IN_ORIGINAL | True | 
FX | GasTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=22.000000,Max=32.000000),Y=(Min=22.000000,Max=32.000000)) | 
FX | GasTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | GasTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.gassplat1' | Texture'Engine.S_Emitter'
FX | GasTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GasTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | GasTrail | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | GasTrail | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter8" | 
FX | GonorrheaPourFeeder | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | GonorrheaPourFeeder | FadeOut | NOT_IN_ORIGINAL | True | 
FX | GonorrheaPourFeeder | Acceleration | NOT_IN_ORIGINAL | (Z=-1600.000000) | 
FX | GonorrheaPourFeeder | MaxParticles | NOT_IN_ORIGINAL | 25 | 
FX | GonorrheaPourFeeder | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | GonorrheaPourFeeder | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=1.800000),Y=(Min=0.800000,Max=1.800000)) | 
FX | GonorrheaPourFeeder | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | GonorrheaPourFeeder | Texture | VALUE_DIFF | Texture'nathans.Skins.pukesplat' | Texture'Engine.S_Emitter'
FX | GonorrheaPourFeeder | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.300000,Max=1.600000) | 
FX | GonorrheaPourFeeder | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=150.000000,Max=150.000000),Z=(Min=200.000000,Max=200.000000)) | 
FX | GonorrheaPourFeeder | Name | NOT_IN_ORIGINAL | "SpriteEmitter1" | 
FX | GonorrheaPourFeeder | FadeOutStartTime | NOT_IN_ORIGINAL | 1.100000 | 
FX | GonorrheaPourFeeder | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | GonorrheaPourFeeder | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.200000,Max=0.500000)) | 
FX | GonorrheaPourFeeder | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GonorrheaPourFeeder | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | GonorrheaPourFeeder | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | GrenadeExplosion | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | GrenadeExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
FX | GrenadeExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | GrenadeExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=2.000000)) | 
FX | GrenadeExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | GrenadeExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | GrenadeExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=35.000000)) | 
FX | GrenadeExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | GrenadeExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | GrenadeExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodchunks1' | Texture'Engine.S_Emitter'
FX | GrenadeExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GrenadeExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | GrenadeExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | GrenadeExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | GrenadeExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-300.000000,Max=300.000000),Y=(Min=-300.000000,Max=300.000000),Z=(Max=500.000000)) | 
FX | GrenadeExplosion | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=1.500000),Y=(Min=1.500000,Max=1.500000),Z=(Min=1.500000,Max=1.500000)) | 
FX | GrenadeExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter15" | 
FX | GrenadeExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-600.000000) | 
FX | GrenadeExplosion | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | GrenadeExplosion | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | GrenadeExplosion | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | GrenadeExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
FX | GrenadeExplosion | Disabled | NOT_IN_ORIGINAL | true | 
FX | GrenadeHeadExplosion | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | GrenadeHeadExplosion | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | GrenadeHeadExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-8.000000,Max=8.000000),Y=(Min=-8.000000,Max=8.000000),Z=(Max=8.000000)) | 
FX | GrenadeHeadExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | GrenadeHeadExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
FX | GrenadeHeadExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | GrenadeHeadExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=50.000000,Max=80.000000)) | 
FX | GrenadeHeadExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | GrenadeHeadExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | GrenadeHeadExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.expl1color' | Texture'Engine.S_Emitter'
FX | GrenadeHeadExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | GrenadeHeadExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | GrenadeHeadExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | GrenadeHeadExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.500000,Max=2.000000) | 
FX | GrenadeHeadExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-100.000000,Max=100.000000),Y=(Min=-100.000000,Max=100.000000),Z=(Min=-20.000000,Max=50.000000)) | 
FX | GrenadeHeadExplosion | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=1.000000),Y=(Min=1.000000,Max=1.000000),Z=(Min=1.000000,Max=1.000000)) | 
FX | GrenadeHeadExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter30" | 
FX | GrenadeTrail | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | GrenadeTrail | FadeOut | NOT_IN_ORIGINAL | true | 
FX | GrenadeTrail | FadeOutStartTime | NOT_IN_ORIGINAL | -3.5 | 
FX | GrenadeTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | GrenadeTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=8.000000,Max=10.000000)) | 
FX | GrenadeTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | GrenadeTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.softwhitedot' | Texture'Engine.S_Emitter'
FX | GrenadeTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.600000,Max=0.600000) | 
FX | GrenadeTrail | Name | NOT_IN_ORIGINAL | "SpriteEmitter50" | 
FX | KActorExplodable | Name | NOT_IN_ORIGINAL | "KarmaParams0" | 
FX | KActorExplodable | KFriction | NOT_IN_ORIGINAL | 0.970000 | 
FX | KActorExplodable | KParams | VALUE_DIFF | KarmaParams'KarmaParams0' | KarmaParams'FX.KarmaParams11'
FX | KActorExplodable | ExplodeDirection | VALUE_DIFF | (x=0.0,y=0.0,z=1.0) | (Z=1.000000)
FX | KevlarChunks | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | KevlarChunks | DampingFactorRange | NOT_IN_ORIGINAL | (Z=(Min=0.500000)) | 
FX | KevlarChunks | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | KevlarChunks | MaxParticles | NOT_IN_ORIGINAL | 4 | 
FX | KevlarChunks | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | KevlarChunks | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=12.000000)) | 
FX | KevlarChunks | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | KevlarChunks | Texture | VALUE_DIFF | Texture'MP_Misc.Kevlar.Kevlar_chunks' | Texture'Engine.S_Emitter'
FX | KevlarChunks | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | KevlarChunks | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-150.000000,Max=150.000000),Y=(Min=-150.000000,Max=150.000000),Z=(Min=150.000000,Max=300.000000)) | 
FX | KevlarChunks | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=3.000000),Y=(Min=3.000000,Max=3.000000),Z=(Min=3.000000,Max=3.000000)) | 
FX | KevlarChunks | Name | NOT_IN_ORIGINAL | "SpriteEmitter10" | 
FX | KevlarChunks | Acceleration | NOT_IN_ORIGINAL | (Z=-600.000000) | 
FX | KevlarChunks | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | KevlarChunks | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | KevlarChunks | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | KevlarChunks | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | KevlarChunks | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | KevlarChunks | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | KevlarSicChunks | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | KevlarSicChunks | DampingFactorRange | NOT_IN_ORIGINAL | (Z=(Min=0.500000)) | 
FX | KevlarSicChunks | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | KevlarSicChunks | MaxParticles | NOT_IN_ORIGINAL | 4 | 
FX | KevlarSicChunks | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | KevlarSicChunks | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=12.000000)) | 
FX | KevlarSicChunks | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | KevlarSicChunks | Texture | VALUE_DIFF | Texture'MP_Misc.Kevlar.Kevlar_Sic_chunks' | Texture'Engine.S_Emitter'
FX | KevlarSicChunks | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | KevlarSicChunks | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-150.000000,Max=150.000000),Y=(Min=-150.000000,Max=150.000000),Z=(Min=150.000000,Max=300.000000)) | 
FX | KevlarSicChunks | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=3.000000),Y=(Min=3.000000,Max=3.000000),Z=(Min=3.000000,Max=3.000000)) | 
FX | KevlarSicChunks | Name | NOT_IN_ORIGINAL | "SpriteEmitter10" | 
FX | KevlarSicChunks | Acceleration | NOT_IN_ORIGINAL | (Z=-600.000000) | 
FX | KevlarSicChunks | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | KevlarSicChunks | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | KevlarSicChunks | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | KevlarSicChunks | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | KevlarSicChunks | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | KevlarSicChunks | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | KickableActor | KMass | NOT_IN_ORIGINAL | 1.5 | 
FX | KickableActor | bKAllowRotate | NOT_IN_ORIGINAL | True | 
FX | KickableActor | KFriction | NOT_IN_ORIGINAL | 1.000000 | 
FX | KickableActor | Name | NOT_IN_ORIGINAL | "KarmaParamsDefault" | 
FX | KickableActor | KParams | VALUE_DIFF | KarmaParams'KarmaParamsDefault' | KarmaParams'FX.KarmaParamsDefault'
FX | MachineGunBulletSplat | MaterialBlendingOp | NOT_IN_ORIGINAL | PB_None | 
FX | MachineGunBulletSplat | ProjTexture | VALUE_DIFF | Material'nathans.skins.machinegunhitblend' | FinalBlend'nathans.Skins.machinegunhitblend'
FX | MachinegunBulletHitPack | mysplatclass | VALUE_DIFF | Fx.MachineGunBulletSplat | Class'FX.MachineGunBulletSplat'
FX | MachinegunBulletHitPack | mysmokeclass | VALUE_DIFF | Fx.SmokeHitPuffMachinegun | Class'FX.SmokeHitPuffMachineGun'
FX | MachinegunBulletHitPack | mysparkclass | VALUE_DIFF | Fx.SparkHitMachinegun | Class'FX.SparkHitMachineGun'
FX | MachinegunBulletHitPack | mydirtclass | VALUE_DIFF | Fx.DirtClodsMachineGun | Class'FX.DirtClodsMachineGun'
FX | MachinegunBulletHitPack | mytracerclass | VALUE_DIFF | BulletTracer | Class'Postal2Game.BulletTracer'
FX | MatchFireEffects | Acceleration | NOT_IN_ORIGINAL | (Z=50.000000) | 
FX | MatchFireEffects | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | MatchFireEffects | FadeOutStartTime | NOT_IN_ORIGINAL | 0.500000 | 
FX | MatchFireEffects | FadeOut | NOT_IN_ORIGINAL | True | 
FX | MatchFireEffects | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | MatchFireEffects | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | MatchFireEffects | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | MatchFireEffects | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.050000)) | 
FX | MatchFireEffects | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | MatchFireEffects | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=8.000000,Max=8.000000),Y=(Min=8.000000,Max=8.000000)) | 
FX | MatchFireEffects | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | MatchFireEffects | Texture | VALUE_DIFF | Texture'nathans.Skins.FireMatch' | Texture'Engine.S_Emitter'
FX | MatchFireEffects | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.800000,Max=0.800000) | 
FX | MatchFireEffects | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000)) | 
FX | MatchFireEffects | Name | NOT_IN_ORIGINAL | "SpriteEmitter14" | 
FX | MilkExplosion | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | MilkExplosion | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | MilkExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
FX | MilkExplosion | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | MilkExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX | MilkExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | MilkExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=50.000000,Max=60.000000)) | 
FX | MilkExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 150.000000 | 
FX | MilkExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | MilkExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.wispsmoke' | Texture'Engine.S_Emitter'
FX | MilkExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
FX | MilkExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Max=20.000000)) | 
FX | MilkExplosion | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=3.000000),Y=(Min=3.000000,Max=3.000000),Z=(Min=3.000000,Max=3.000000)) | 
FX | MilkExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter65" | 
FX | MilkExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-500.000000) | 
FX | MilkExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Max=20.000000)) | 
FX | MilkExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | MilkExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | MilkExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | MilkExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | MilkExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | MilkExplosionAir | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | MilkExplosionAir | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | MilkExplosionAir | FadeOut | NOT_IN_ORIGINAL | True | 
FX | MilkExplosionAir | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | MilkExplosionAir | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX | MilkExplosionAir | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | MilkExplosionAir | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=50.000000,Max=60.000000)) | 
FX | MilkExplosionAir | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 150.000000 | 
FX | MilkExplosionAir | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | MilkExplosionAir | Texture | VALUE_DIFF | Texture'nathans.Skins.wispsmoke' | Texture'Engine.S_Emitter'
FX | MilkExplosionAir | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
FX | MilkExplosionAir | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=20.000000,Max=20.000000)) | 
FX | MilkExplosionAir | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=3.000000),Y=(Min=3.000000,Max=3.000000),Z=(Min=3.000000,Max=3.000000)) | 
FX | MilkExplosionAir | Name | NOT_IN_ORIGINAL | "SpriteEmitter107" | 
FX | MilkExplosionAir | Acceleration | NOT_IN_ORIGINAL | (Z=-500.000000) | 
FX | MilkExplosionAir | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Max=20.000000)) | 
FX | MilkExplosionAir | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | MilkExplosionAir | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | MilkExplosionAir | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | MilkExplosionAir | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | MilkExplosionAir | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | MiniExplosion | MaxParticles | NOT_IN_ORIGINAL | 20 | 
FX | MiniExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
FX | MiniExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | MiniExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=2.000000)) | 
FX | MiniExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | MiniExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | MiniExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=35.000000)) | 
FX | MiniExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 150.000000 | 
FX | MiniExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | MiniExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodchunks1' | Texture'Engine.S_Emitter'
FX | MiniExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | MiniExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | MiniExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | MiniExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | MiniExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-300.000000,Max=300.000000),Y=(Min=-300.000000,Max=300.000000),Z=(Max=500.000000)) | 
FX | MiniExplosion | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=1.500000),Y=(Min=1.500000,Max=1.500000),Z=(Min=1.500000,Max=1.500000)) | 
FX | MiniExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter15" | 
FX | MiniExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-600.000000) | 
FX | MiniExplosion | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | MiniExplosion | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | MiniExplosion | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | MiniExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
FX | MiniExplosion | Disabled | NOT_IN_ORIGINAL | true | 
FX | MolotovBreak | Acceleration | NOT_IN_ORIGINAL | (Z=-800.000000) | 
FX | MolotovBreak | UseCollision | NOT_IN_ORIGINAL | True | 
FX | MolotovBreak | UseMaxCollisions | NOT_IN_ORIGINAL | True | 
FX | MolotovBreak | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-5.000000,Max=5.000000)) | 
FX | MolotovBreak | MaxCollisions | NOT_IN_ORIGINAL | (Min=3.000000,Max=3.000000) | 
FX | MolotovBreak | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | MolotovBreak | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | MolotovBreak | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=3.000000)) | 
FX | MolotovBreak | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=4.000000,Max=10.000000)) | 
FX | MolotovBreak | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | MolotovBreak | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaModulate_MightNotFogCorrectly | 
FX | MolotovBreak | Texture | VALUE_DIFF | Texture'nathans.Skins.glassshards' | Texture'Engine.S_Emitter'
FX | MolotovBreak | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | MolotovBreak | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | MolotovBreak | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | MolotovBreak | LifetimeRange | NOT_IN_ORIGINAL | (Min=10.000000,Max=10.000000) | 
FX | MolotovBreak | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-200.000000,Max=200.000000),Y=(Min=-200.000000,Max=200.000000),Z=(Min=200.000000,Max=400.000000)) | 
FX | MolotovBreak | Name | NOT_IN_ORIGINAL | "SpriteEmitter40" | 
FX | MolotovWickFire | Acceleration | NOT_IN_ORIGINAL | (Z=-100.000000) | 
FX | MolotovWickFire | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | MolotovWickFire | FadeOut | NOT_IN_ORIGINAL | True | 
FX | MolotovWickFire | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | MolotovWickFire | StartLocationOffset | NOT_IN_ORIGINAL | (X=5.0,Z=15.0) | 
FX | MolotovWickFire | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.0,Max=3.0),Y=(Min=-1.0,Max=1.0)) | 
FX | MolotovWickFire | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | MolotovWickFire | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.100000,Max=0.300000)) | 
FX | MolotovWickFire | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | MolotovWickFire | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=8.000000,Max=13.000000)) | 
FX | MolotovWickFire | UniformSize | NOT_IN_ORIGINAL | True | 
FX | MolotovWickFire | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | MolotovWickFire | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup' | Texture'Engine.S_Emitter'
FX | MolotovWickFire | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | MolotovWickFire | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | MolotovWickFire | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | MolotovWickFire | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.600000) | 
FX | MolotovWickFire | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=70.000000,Max=100.000000)) | 
FX | MolotovWickFire | Name | NOT_IN_ORIGINAL | "SpriteEmitter5" | 
FX | MolotovWickFireFPS | Acceleration | NOT_IN_ORIGINAL | (Y=-20.000000) | 
FX | MolotovWickFireFPS | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | MolotovWickFireFPS | FadeOut | NOT_IN_ORIGINAL | True | 
FX | MolotovWickFireFPS | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | MolotovWickFireFPS | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | MolotovWickFireFPS | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-0.500000,Max=0.500000),Y=(Min=-0.500000,Max=0.500000)) | 
FX | MolotovWickFireFPS | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | MolotovWickFireFPS | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.40000)) | 
FX | MolotovWickFireFPS | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | MolotovWickFireFPS | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=1.75000)) | 
FX | MolotovWickFireFPS | UniformSize | NOT_IN_ORIGINAL | True | 
FX | MolotovWickFireFPS | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | MolotovWickFireFPS | Texture | VALUE_DIFF | Texture'nathans.Skins.fireball1' | Texture'Engine.S_Emitter'
FX | MolotovWickFireFPS | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | MolotovWickFireFPS | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | MolotovWickFireFPS | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | MolotovWickFireFPS | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.600000,Max=0.900000) | 
FX | MolotovWickFireFPS | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-15.000000,Max=-20.000000),Z=(Min=-3.000000,Max=3.000000)) | 
FX | MolotovWickFireFPS | Name | NOT_IN_ORIGINAL | "SpriteEmitter37" | 
FX | NapalmPourFeeder | Acceleration | NOT_IN_ORIGINAL | (Z=-1350.000000) | 
FX | NapalmPourFeeder | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | NapalmPourFeeder | FadeOutStartTime | NOT_IN_ORIGINAL | 0.800000 | 
FX | NapalmPourFeeder | FadeOut | NOT_IN_ORIGINAL | True | 
FX | NapalmPourFeeder | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | NapalmPourFeeder | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | NapalmPourFeeder | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=15.000000,Max=30.000000),Y=(Min=30.000000,Max=60.000000)) | 
FX | NapalmPourFeeder | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | NapalmPourFeeder | Texture | VALUE_DIFF | Texture'nathans.Skins.pour2' | Texture'Engine.S_Emitter'
FX | NapalmPourFeeder | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.3000000) | 
FX | NapalmPourFeeder | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=150.000000,Max=150.000000),Z=(Min=200.000000,Max=200.000000)) | 
FX | NapalmPourFeeder | Name | NOT_IN_ORIGINAL | "SpriteEmitter3" | 
FX | NapalmPourFeeder | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | NapalmPourFeeder | FadeInEndTime | NOT_IN_ORIGINAL | 0.750000 | 
FX | NapalmPourFeeder | FadeIn | NOT_IN_ORIGINAL | True | 
FX | NapalmStarterFollow | FadeOutStartTime | NOT_IN_ORIGINAL | 1.000000 | 
FX | NapalmStarterFollow | FadeOut | NOT_IN_ORIGINAL | True | 
FX | NapalmStarterFollow | MaxParticles | NOT_IN_ORIGINAL | 20 | 
FX | NapalmStarterFollow | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | NapalmStarterFollow | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | NapalmStarterFollow | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | NapalmStarterFollow | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=45.000000)) | 
FX | NapalmStarterFollow | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | NapalmStarterFollow | Texture | VALUE_DIFF | Texture'nathans.Skins.fireblue' | Texture'Engine.S_Emitter'
FX | NapalmStarterFollow | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | NapalmStarterFollow | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | NapalmStarterFollow | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | NapalmStarterFollow | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.600000,Max=1.200000) | 
FX | NapalmStarterFollow | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=30.000000,Max=100.000000)) | 
FX | NapalmStarterFollow | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter3" | 
FX | NapalmTrail | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | NapalmTrail | FadeOut | NOT_IN_ORIGINAL | True | 
FX | NapalmTrail | MaxParticles | NOT_IN_ORIGINAL | 40 | 
FX | NapalmTrail | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=30.000000)) | 
FX | NapalmTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | NapalmTrail | UniformSize | NOT_IN_ORIGINAL | True | 
FX | NapalmTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=22.000000,Max=32.000000),Y=(Min=22.000000,Max=32.000000)) | 
FX | NapalmTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | NapalmTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.napalmsplat1' | Texture'Engine.S_Emitter'
FX | NapalmTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | NapalmTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | NapalmTrail | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | NapalmTrail | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter8" | 
FX | PawnExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-800.000000) | 
FX | PawnExplosion | MaxParticles | NOT_IN_ORIGINAL | 6 | 
FX | PawnExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=-30.000000,Max=30.000000)) | 
FX | PawnExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | PawnExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
FX | PawnExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | PawnExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PawnExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=100.000000,Max=150.000000)) | 
FX | PawnExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | PawnExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | PawnExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | PawnExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | PawnExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | PawnExplosion | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | PawnExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=4.000000,Max=5.000000) | 
FX | PawnExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-400.000000,Max=400.000000),Y=(Min=-400.000000,Max=400.000000),Z=(Max=300.000000)) | 
FX | PawnExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter5" | 
FX | PawnExplosion | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'Timb_mesh.fooo.nasty_deli2_timb' | 
FX | PawnExplosion | UseCollision | NOT_IN_ORIGINAL | True | 
FX | PawnExplosion | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.500000),Y=(Min=0.500000,Max=0.500000),Z=(Min=0.500000,Max=0.500000)) | 
FX | PawnExplosion | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | PawnExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | PipeSmokeFPS | Acceleration | NOT_IN_ORIGINAL | (Z=20.000000) | 
FX | PipeSmokeFPS | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | PipeSmokeFPS | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | PipeSmokeFPS | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX | PipeSmokeFPS | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.00000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
FX | PipeSmokeFPS | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | PipeSmokeFPS | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PipeSmokeFPS | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=8.000000,Max=12.000000)) | 
FX | PipeSmokeFPS | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
FX | PipeSmokeFPS | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | PipeSmokeFPS | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | PipeSmokeFPS | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | PipeSmokeFPS | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | PipeSmokeFPS | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | PipeSmokeFPS | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=2.500000) | 
FX | PipeSmokeFPS | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=10.000000,Max=10.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
FX | PipeSmokeFPS | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=1.000000),Y=(Min=1.000000,Max=1.000000),Z=(Min=1.000000,Max=1.000000)) | 
FX | PistolBulletHitPack | mysplatclass | VALUE_DIFF | Fx.PistolBulletSplat | Class'FX.PistolBulletSplat'
FX | PistolBulletHitPack | mysmokeclass | VALUE_DIFF | Fx.SmokeHitPuffGeneric | Class'FX.SmokeHitPuffGeneric'
FX | PistolBulletHitPack | mysparkclass | VALUE_DIFF | Fx.SparkHitMachineGun | Class'FX.SparkHitMachineGun'
FX | PistolBulletHitPack | mydirtclass | VALUE_DIFF | Fx.DirtClodsMachineGun | Class'FX.DirtClodsMachineGun'
FX | PistolBulletHitPack | mytracerclass | VALUE_DIFF | BulletTracer | Class'Postal2Game.BulletTracer'
FX | PistolBulletSplat | MaterialBlendingOp | NOT_IN_ORIGINAL | PB_None | 
FX | PistolBulletSplat | ProjTexture | VALUE_DIFF | Material'nathans.skins.pistolhitblend' | FinalBlend'nathans.Skins.pistolhitblend'
FX | PistolPuff | MaxParticles | NOT_IN_ORIGINAL | 2 | 
FX | PistolPuff | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | PistolPuff | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX | PistolPuff | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | PistolPuff | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PistolPuff | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=30.000000)) | 
FX | PistolPuff | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 75.000000 | 
FX | PistolPuff | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | PistolPuff | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | PistolPuff | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | PistolPuff | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | PistolPuff | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | PistolPuff | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.500000) | 
FX | PistolPuff | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-8.000000,Max=8.000000),Y=(Min=-8.000000,Max=8.000000),Z=(Min=-8.000000,Max=8.000000),) | 
FX | PistolPuff | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX | PistolPuff | Name | NOT_IN_ORIGINAL | "SpriteEmitter10" | 
FX | PlagueExplosion | pillclass | NOT_IN_ORIGINAL | class'ChemPillar' | 
FX | PopEmitter | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | PopEmitter | ProjectionNormal | NOT_IN_ORIGINAL | (X=1.000000,Z=0.000000) | 
FX | PopEmitter | Acceleration | NOT_IN_ORIGINAL | (Z=-1000.000000) | 
FX | PopEmitter | UseCollision | NOT_IN_ORIGINAL | True | 
FX | PopEmitter | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.300000,Max=0.800000),Y=(Min=0.300000,Max=0.800000),Z=(Min=0.300000,Max=0.800000)) | 
FX | PopEmitter | MaxParticles | NOT_IN_ORIGINAL | 25 | 
FX | PopEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | PopEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | PopEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PopEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=25.000000,Max=35.000000),Y=(Min=25.000000,Max=35.000000)) | 
FX | PopEmitter | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
FX | PopEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | PopEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.glassshards' | Texture'Engine.S_Emitter'
FX | PopEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | PopEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | PopEmitter | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | PopEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000) | 
FX | PopEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-50.000000,Max=50.000000),Y=(Min=-50.000000,Max=50.000000),Z=(Min=50.000000,Max=150.000000)) | 
FX | PopEmitter | Name | NOT_IN_ORIGINAL | "SpriteEmitter11" | 
FX | PopEmitterBig | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | PopEmitterBig | ProjectionNormal | NOT_IN_ORIGINAL | (X=1.000000,Z=0.000000) | 
FX | PopEmitterBig | Acceleration | NOT_IN_ORIGINAL | (Z=-1000.000000) | 
FX | PopEmitterBig | UseCollision | NOT_IN_ORIGINAL | True | 
FX | PopEmitterBig | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.300000,Max=0.800000),Y=(Min=0.300000,Max=0.800000),Z=(Min=0.300000,Max=0.800000)) | 
FX | PopEmitterBig | MaxParticles | NOT_IN_ORIGINAL | 30 | 
FX | PopEmitterBig | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | PopEmitterBig | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | PopEmitterBig | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PopEmitterBig | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=25.000000,Max=35.000000),Y=(Min=25.000000,Max=35.000000)) | 
FX | PopEmitterBig | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
FX | PopEmitterBig | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | PopEmitterBig | Texture | VALUE_DIFF | Texture'nathans.Skins.glassshards' | Texture'Engine.S_Emitter'
FX | PopEmitterBig | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | PopEmitterBig | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | PopEmitterBig | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | PopEmitterBig | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000) | 
FX | PopEmitterBig | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-500.000000,Max=500.000000),Y=(Min=-500.000000,Max=500.000000),Z=(Min=200.000000,Max=300.000000)) | 
FX | PopEmitterBig | Name | NOT_IN_ORIGINAL | "SpriteEmitter11" | 
FX | PoppedHeadEffects | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | PoppedHeadEffects | MaxParticles | NOT_IN_ORIGINAL | 3 | 
FX | PoppedHeadEffects | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-20.000000,Max=20.000000)) | 
FX | PoppedHeadEffects | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | PoppedHeadEffects | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
FX | PoppedHeadEffects | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | PoppedHeadEffects | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PoppedHeadEffects | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=80.000000,Max=140.000000)) | 
FX | PoppedHeadEffects | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
FX | PoppedHeadEffects | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | PoppedHeadEffects | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | PoppedHeadEffects | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | PoppedHeadEffects | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | PoppedHeadEffects | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | PoppedHeadEffects | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.500000,Max=2.000000) | 
FX | PoppedHeadEffects | Name | NOT_IN_ORIGINAL | "SpriteEmitter24" | 
FX | PukeDripFeeder | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | PukeDripFeeder | Acceleration | NOT_IN_ORIGINAL | (Z=-200.000000) | 
FX | PukeDripFeeder | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | PukeDripFeeder | ColorScaleRepeats | NOT_IN_ORIGINAL | 2.000000 | 
FX | PukeDripFeeder | FadeOutStartTime | NOT_IN_ORIGINAL | 0.150000 | 
FX | PukeDripFeeder | FadeOut | NOT_IN_ORIGINAL | True | 
FX | PukeDripFeeder | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | PukeDripFeeder | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PukeDripFeeder | SizeScaleRepeats | NOT_IN_ORIGINAL | 2.000000 | 
FX | PukeDripFeeder | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=8.000000,Max=12.000000),Y=(Min=22.000000,Max=32.000000)) | 
FX | PukeDripFeeder | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | PukeDripFeeder | Texture | VALUE_DIFF | Texture'nathans.Skins.pukesplat' | Texture'Engine.S_Emitter'
FX | PukeDripFeeder | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | PukeDripFeeder | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | PukeDripFeeder | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | PukeDripFeeder | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.800000,Max=1.200000) | 
FX | PukeDripFeeder | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000),Z=(Min=20.000000,Max=40.000000)) | 
FX | PukeDripFeeder | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter6" | 
FX | PukeDripFeeder | FadeInEndTime | NOT_IN_ORIGINAL | 0.100000 | 
FX | PukeDripFeeder | FadeIn | NOT_IN_ORIGINAL | True | 
FX | PukeDripFeeder | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-7.000000,Max=7.000000),Y=(Min=-7.000000,Max=7.000000),Z=(Max=10.000000)) | 
FX | PukeDripFeeder | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | PukeDripTrail | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | PukeDripTrail | Acceleration | NOT_IN_ORIGINAL | (Z=-500.000000) | 
FX | PukeDripTrail | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | PukeDripTrail | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | PukeDripTrail | LocationShapeExtend | NOT_IN_ORIGINAL | PTLSE_Line | 
FX | PukeDripTrail | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | PukeDripTrail | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX | PukeDripTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PukeDripTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=2.000000,Max=4.000000),Y=(Min=2.000000,Max=4.000000)) | 
FX | PukeDripTrail | ParticlesPerSecond | NOT_IN_ORIGINAL | 2.000000 | 
FX | PukeDripTrail | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 2.000000 | 
FX | PukeDripTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | PukeDripTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.drips1' | Texture'Engine.S_Emitter'
FX | PukeDripTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=2.000000) | 
FX | PukeDripTrail | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter13" | 
FX | PukeFlowTrail | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | PukeFlowTrail | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | PukeFlowTrail | FadeOutStartTime | NOT_IN_ORIGINAL | 25.000000 | 
FX | PukeFlowTrail | FadeOut | NOT_IN_ORIGINAL | True | 
FX | PukeFlowTrail | MaxParticles | NOT_IN_ORIGINAL | 30 | 
FX | PukeFlowTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PukeFlowTrail | UniformSize | NOT_IN_ORIGINAL | True | 
FX | PukeFlowTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=8.000000),Y=(Min=5.000000,Max=8.000000)) | 
FX | PukeFlowTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | PukeFlowTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.pukesplat' | Texture'Engine.S_Emitter'
FX | PukeFlowTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | PukeFlowTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | PukeFlowTrail | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | PukeFlowTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=30.000000,Max=30.000000) | 
FX | PukeFlowTrail | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter6" | 
FX | PukePourFeeder | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | PukePourFeeder | FadeOut | NOT_IN_ORIGINAL | True | 
FX | PukePourFeeder | Acceleration | NOT_IN_ORIGINAL | (Z=-1600.000000) | 
FX | PukePourFeeder | MaxParticles | NOT_IN_ORIGINAL | 20 | 
FX | PukePourFeeder | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PukePourFeeder | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=1.800000),Y=(Min=0.800000,Max=1.800000)) | 
FX | PukePourFeeder | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | PukePourFeeder | Texture | VALUE_DIFF | Texture'nathans.Skins.pukesplat' | Texture'Engine.S_Emitter'
FX | PukePourFeeder | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.300000,Max=1.600000) | 
FX | PukePourFeeder | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=150.000000,Max=150.000000),Z=(Min=200.000000,Max=200.000000)) | 
FX | PukePourFeeder | Name | NOT_IN_ORIGINAL | "SpriteEmitter1" | 
FX | PukePourFeeder | FadeOutStartTime | NOT_IN_ORIGINAL | 1.100000 | 
FX | PukePourFeeder | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | PukePourFeeder | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.200000,Max=0.500000)) | 
FX | PukePourFeeder | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | PukePourFeeder | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | PukePourFeeder | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | PukePuddle | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | PukePuddle | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | PukePuddle | FadeOut | NOT_IN_ORIGINAL | True | 
FX | PukePuddle | MaxParticles | NOT_IN_ORIGINAL | 40 | 
FX | PukePuddle | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PukePuddle | UniformSize | NOT_IN_ORIGINAL | True | 
FX | PukePuddle | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=9.000000,Max=13.000000)) | 
FX | PukePuddle | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | PukePuddle | Texture | VALUE_DIFF | Texture'nathans.Skins.pukesplat' | Texture'Engine.S_Emitter'
FX | PukePuddle | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | PukePuddle | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | PukePuddle | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | PukePuddle | LifetimeRange | NOT_IN_ORIGINAL | (Min=30.000000,Max=30.000000) | 
FX | PukePuddle | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=2.000000,Max=2.000000),Y=(Min=2.000000,Max=2.000000)) | 
FX | PukePuddle | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter8" | 
FX | PukeRippleEmitter | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | PukeRippleEmitter | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | PukeRippleEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | PukeRippleEmitter | MaxParticles | NOT_IN_ORIGINAL | 20 | 
FX | PukeRippleEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000)) | 
FX | PukeRippleEmitter | StartLocationOffset | NOT_IN_ORIGINAL | (Z=5.000000) | 
FX | PukeRippleEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PukeRippleEmitter | UniformSize | NOT_IN_ORIGINAL | True | 
FX | PukeRippleEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.700000,Max=2.000000),Y=(Min=0.700000,Max=2.000000)) | 
FX | PukeRippleEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | PukeRippleEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.pukesplat' | Texture'Engine.S_Emitter'
FX | PukeRippleEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | PukeRippleEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | PukeRippleEmitter | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | PukeRippleEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.500000) | 
FX | PukeRippleEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter11" | 
FX | PukeRippleEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-100.000000,Max=100.000000),Y=(Min=-100.000000,Max=100.000000)) | 
FX | PukeRippleEmitter | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=5.000000),Y=(Min=3.000000,Max=5.000000)) | 
FX | PukeSplashEmitter | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | PukeSplashEmitter | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | PukeSplashEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | PukeSplashEmitter | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX | PukeSplashEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PukeSplashEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=2.000000,Max=7.000000),Y=(Min=5.000000,Max=12.000000)) | 
FX | PukeSplashEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | PukeSplashEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.pukesplash' | Texture'Engine.S_Emitter'
FX | PukeSplashEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | PukeSplashEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | PukeSplashEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | PukeSplashEmitter | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | PukeSplashEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.300000,Max=0.600000) | 
FX | PukeSplashEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=1.000000,Max=10.000000)) | 
FX | PukeSplashEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter7" | 
FX | PukeTrail | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | PukeTrail | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | PukeTrail | FadeOut | NOT_IN_ORIGINAL | True | 
FX | PukeTrail | MaxParticles | NOT_IN_ORIGINAL | 40 | 
FX | PukeTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PukeTrail | UniformSize | NOT_IN_ORIGINAL | True | 
FX | PukeTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=8.000000,Max=12.000000)) | 
FX | PukeTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | PukeTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.pukesplat' | Texture'Engine.S_Emitter'
FX | PukeTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | PukeTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | PukeTrail | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | PukeTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=30.000000,Max=30.000000) | 
FX | PukeTrail | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter8" | 
FX | PukeTrailStarter | VolumeGravityVector | VALUE_DIFF | (Z=-300) | (Z=-300.000000)
FX | PuncturedHeadEffects | Acceleration | NOT_IN_ORIGINAL | (Z=-300.000000) | 
FX | PuncturedHeadEffects | MaxParticles | NOT_IN_ORIGINAL | 3 | 
FX | PuncturedHeadEffects | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | PuncturedHeadEffects | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
FX | PuncturedHeadEffects | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | PuncturedHeadEffects | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=40.000000,Max=90.000000)) | 
FX | PuncturedHeadEffects | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
FX | PuncturedHeadEffects | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | PuncturedHeadEffects | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | PuncturedHeadEffects | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | PuncturedHeadEffects | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | PuncturedHeadEffects | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
FX | PuncturedHeadEffects | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=100.000000,Max=500.000000)) | 
FX | PuncturedHeadEffects | Name | NOT_IN_ORIGINAL | "SpriteEmitter5" | 
FX | PuncturedHeadEffects | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | PuncturedHeadEffects | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-5.000000,Max=5.000000)) | 
FX | PuncturedHeadEffects | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | RifleBulletHitPack | mysplatclass | VALUE_DIFF | Fx.MachineGunBulletSplat | Class'FX.MachineGunBulletSplat'
FX | RifleBulletHitPack | mysmokeclass | VALUE_DIFF | Fx.SmokeHitPuffRifle | Class'FX.SmokeHitPuffRifle'
FX | RifleBulletHitPack | mysparkclass | VALUE_DIFF | Fx.SparkHitMachineGun | Class'FX.SparkHitMachineGun'
FX | RifleBulletHitPack | mydirtclass | VALUE_DIFF | Fx.DirtClodsMachineGun | Class'FX.DirtClodsMachineGun'
FX | RifleBulletHitPack | mytracerclass | VALUE_DIFF | BulletTracer | Class'Postal2Game.BulletTracer'
FX | RifleExplosion | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | RifleExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
FX | RifleExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | RifleExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=2.000000)) | 
FX | RifleExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | RifleExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | RifleExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=35.000000)) | 
FX | RifleExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | RifleExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | RifleExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodchunks1' | Texture'Engine.S_Emitter'
FX | RifleExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | RifleExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | RifleExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | RifleExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | RifleExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-300.000000,Max=300.000000),Y=(Min=-300.000000,Max=300.000000),Z=(Max=500.000000)) | 
FX | RifleExplosion | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=1.500000),Y=(Min=1.500000,Max=1.500000),Z=(Min=1.500000,Max=1.500000)) | 
FX | RifleExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter15" | 
FX | RifleExplosion | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | RifleExplosion | FadeOutStartTime | NOT_IN_ORIGINAL | 0.500000 | 
FX | RifleExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
FX | RifleExplosion | FadeInEndTime | NOT_IN_ORIGINAL | 0.500000 | 
FX | RifleExplosion | FadeIn | NOT_IN_ORIGINAL | True | 
FX | RifleExplosion | StartLocationShape | NOT_IN_ORIGINAL | PTLS_Sphere | 
FX | RifleExplosion | SphereRadiusRange | NOT_IN_ORIGINAL | (Min=100.000000,Max=300.000000) | 
FX | RifleExplosion | StartVelocityRadialRange | NOT_IN_ORIGINAL | (Min=400.000000,Max=700.000000) | 
FX | RifleExplosion | GetVelocityDirectionFrom | NOT_IN_ORIGINAL | PTVD_AddRadial | 
FX | RifleExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-600.000000) | 
FX | RifleExplosion | Disabled | NOT_IN_ORIGINAL | true | 
FX | RifleExplosion | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | RifleScopeGlare | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | RifleScopeGlare | FadeOut | NOT_IN_ORIGINAL | True | 
FX | RifleScopeGlare | MaxParticles | NOT_IN_ORIGINAL | 5 | 
FX | RifleScopeGlare | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
FX | RifleScopeGlare | StartLocationOffset | NOT_IN_ORIGINAL | (Z=50.000000) | 
FX | RifleScopeGlare | UseSizeScale | NOT_IN_ORIGINAL | true | 
FX | RifleScopeGlare | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=25.000000,Max=60.000000)) | 
FX | RifleScopeGlare | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 5.000000 | 
FX | RifleScopeGlare | DrawStyle | NOT_IN_ORIGINAL | PTDS_Translucent | 
FX | RifleScopeGlare | Texture | VALUE_DIFF | Texture'nathans.Skins.softwhitedot' | Texture'Engine.S_Emitter'
FX | RifleScopeGlare | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.700000) | 
FX | RifleScopeGlare | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-50.000000,Max=50.000000)) | 
FX | RifleScopeGlare | Name | NOT_IN_ORIGINAL | "SpriteEmitter10" | 
FX | RocketExplosion | MaxParticles | NOT_IN_ORIGINAL | 25 | 
FX | RocketExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
FX | RocketExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | RocketExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=2.000000)) | 
FX | RocketExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | RocketExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | RocketExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=35.000000)) | 
FX | RocketExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 150.000000 | 
FX | RocketExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | RocketExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodchunks1' | Texture'Engine.S_Emitter'
FX | RocketExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | RocketExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | RocketExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | RocketExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | RocketExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-300.000000,Max=300.000000),Y=(Min=-300.000000,Max=300.000000),Z=(Max=500.000000)) | 
FX | RocketExplosion | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=1.500000),Y=(Min=1.500000,Max=1.500000),Z=(Min=1.500000,Max=1.500000)) | 
FX | RocketExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter15" | 
FX | RocketExplosion | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | RocketExplosion | FadeOutStartTime | NOT_IN_ORIGINAL | 0.500000 | 
FX | RocketExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
FX | RocketExplosion | FadeInEndTime | NOT_IN_ORIGINAL | 0.500000 | 
FX | RocketExplosion | FadeIn | NOT_IN_ORIGINAL | True | 
FX | RocketExplosion | StartLocationShape | NOT_IN_ORIGINAL | PTLS_Sphere | 
FX | RocketExplosion | SphereRadiusRange | NOT_IN_ORIGINAL | (Min=100.000000,Max=300.000000) | 
FX | RocketExplosion | StartVelocityRadialRange | NOT_IN_ORIGINAL | (Min=900.000000,Max=1000.000000) | 
FX | RocketExplosion | GetVelocityDirectionFrom | NOT_IN_ORIGINAL | PTVD_AddRadial | 
FX | RocketExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-600.000000) | 
FX | RocketExplosion | Disabled | NOT_IN_ORIGINAL | true | 
FX | RocketExplosion | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | RocketFire | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | RocketFire | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | RocketFire | FadeOut | NOT_IN_ORIGINAL | True | 
FX | RocketFire | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
FX | RocketFire | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | RocketFire | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | RocketFire | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | RocketFire | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | RocketFire | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=12.000000,Max=20.000000)) | 
FX | RocketFire | UniformSize | NOT_IN_ORIGINAL | True | 
FX | RocketFire | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup3' | Texture'Engine.S_Emitter'
FX | RocketFire | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | RocketFire | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | RocketFire | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | RocketFire | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.500000) | 
FX | RocketFire | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-200.000000,Max=-200.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-5.000000,Max=5.000000)) | 
FX | RocketFire | Name | NOT_IN_ORIGINAL | "SpriteEmitter6" | 
FX | RocketFire | RelativeLocation | VALUE_DIFF | (X=100.000) | (X=100.000000)
FX | RocketPlagueTrail | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | RocketPlagueTrail | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
FX | RocketPlagueTrail | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | RocketPlagueTrail | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | RocketPlagueTrail | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | RocketPlagueTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | RocketPlagueTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=7.000000,Max=8.000000)) | 
FX | RocketPlagueTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | RocketPlagueTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup3' | Texture'Engine.S_Emitter'
FX | RocketPlagueTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | RocketPlagueTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | RocketPlagueTrail | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | RocketPlagueTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.400000,Max=0.400000) | 
FX | RocketPlagueTrail | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-120.000000,Max=-120.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-5.000000,Max=5.000000)) | 
FX | RocketPlagueTrail | Name | NOT_IN_ORIGINAL | "SpriteEmitter6" | 
FX | RocketPlagueTrail | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | RocketPlagueTrail | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | RocketPlagueTrail | FadeOut | NOT_IN_ORIGINAL | True | 
FX | RocketPlagueTrail | UniformSize | NOT_IN_ORIGINAL | True | 
FX | RocketPlagueTrail | RelativeLocation | VALUE_DIFF | (X=100.000) | (X=100.000000)
FX | RocketSmokePuff | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | RocketSmokePuff | MaxParticles | NOT_IN_ORIGINAL | 3 | 
FX | RocketSmokePuff | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-8.000000,Max=8.000000),Y=(Min=-8.000000,Max=8.000000),Z=(Min=-8.000000,Max=8.000000)) | 
FX | RocketSmokePuff | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | RocketSmokePuff | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX | RocketSmokePuff | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | RocketSmokePuff | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | RocketSmokePuff | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=160.000000,Max=240.000000)) | 
FX | RocketSmokePuff | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | RocketSmokePuff | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | RocketSmokePuff | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | RocketSmokePuff | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | RocketSmokePuff | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | RocketSmokePuff | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | RocketSmokePuff | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.500000,Max=3.000000) | 
FX | RocketSmokePuff | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-20.000000,Max=20.000000)) | 
FX | RocketSmokePuff | Name | NOT_IN_ORIGINAL | "SpriteEmitter21" | 
FX | RocketTrail | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | RocketTrail | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
FX | RocketTrail | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | RocketTrail | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX | RocketTrail | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | RocketTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | RocketTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=70.000000,Max=110.000000)) | 
FX | RocketTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | RocketTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | RocketTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | RocketTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | RocketTrail | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | RocketTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | RocketTrail | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-15.000000,Max=15.000000)) | 
FX | RocketTrail | Name | NOT_IN_ORIGINAL | "SpriteEmitter22" | 
FX | RocketTrail | RelativeLocation | VALUE_DIFF | (X=100.000) | (X=100.000000)
FX | ScissorsWake | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | ScissorsWake | ProjectionNormal | NOT_IN_ORIGINAL | (Y=1.000000,Z=0.000000) | 
FX | ScissorsWake | FadeOut | NOT_IN_ORIGINAL | True | 
FX | ScissorsWake | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | ScissorsWake | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | ScissorsWake | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | ScissorsWake | SpinCCWorCW | NOT_IN_ORIGINAL | (X=1.000000) | 
FX | ScissorsWake | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=3.00000,Max=3.000000)) | 
FX | ScissorsWake | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | ScissorsWake | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | ScissorsWake | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=12.000000,Max=12.000000),Y=(Min=12.000000,Max=12.000000)) | 
FX | ScissorsWake | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | ScissorsWake | Texture | VALUE_DIFF | Texture'nathans.Skins.scissorsspin' | Texture'Engine.S_Emitter'
FX | ScissorsWake | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | ScissorsWake | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | ScissorsWake | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | ScissorsWake | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.200000,Max=1.200000) | 
FX | ScissorsWake | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=500.000000,Max=500.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-15.000000,Max=15.000000)) | 
FX | ScissorsWake | Name | NOT_IN_ORIGINAL | "SpriteEmitter23" | 
FX | ScissorsWake | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
FX | ShatterBottle | Acceleration | NOT_IN_ORIGINAL | (Z=-930.000000) | 
FX | ShatterBottle | UseCollision | NOT_IN_ORIGINAL | true | 
FX | ShatterBottle | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.900000),Y=(Min=0.500000,Max=0.900000),Z=(Min=0.400000,Max=0.700000)) | 
FX | ShatterBottle | UseMaxCollisions | NOT_IN_ORIGINAL | true | 
FX | ShatterBottle | MaxCollisions | NOT_IN_ORIGINAL | (Min=3.000000,Max=3.000000) | 
FX | ShatterBottle | SpawnFromOtherEmitter | NOT_IN_ORIGINAL | 1 | 
FX | ShatterBottle | SpawnAmount | NOT_IN_ORIGINAL | 1 | 
FX | ShatterBottle | MaxParticles | NOT_IN_ORIGINAL | 1 | 
FX | ShatterBottle | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-10.000000,Max=10.000000)) | 
FX | ShatterBottle | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | ShatterBottle | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | ShatterBottle | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | ShatterBottle | DampRotation | NOT_IN_ORIGINAL | true | 
FX | ShatterBottle | RotationDampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.800000)) | 
FX | ShatterBottle | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=2.000000,Max=5.000000),Y=(Min=2.000000,Max=5.000000)) | 
FX | ShatterBottle | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 20.000000 | 
FX | ShatterBottle | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | ShatterBottle | Texture | VALUE_DIFF | Texture'FX.WaterSplash2' | Texture'Engine.S_Emitter'
FX | ShatterBottle | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | ShatterBottle | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | ShatterBottle | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | ShatterBottle | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.300000) | 
FX | ShatterBottle | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Max=75.000000),Y=(Min=-100.000000,Max=100.000000),Z=(Min=200.000000,Max=350.000000)) | 
FX | ShatterBottle | Name | NOT_IN_ORIGINAL | "SpriteEmitter83" | 
FX | ShatterBottle | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | ShatterBottle | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | ShatterBottle | FadeOutStartTime | NOT_IN_ORIGINAL | 0.100000 | 
FX | ShatterBottle | FadeOut | NOT_IN_ORIGINAL | True | 
FX | ShatterBottle | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | ShatterBottle | WarmupTicksPerSecond | NOT_IN_ORIGINAL | 1.000000 | 
FX | ShatterBottle | RelativeWarmupTime | NOT_IN_ORIGINAL | 1.000000 | 
FX | ShatterGlass | Acceleration | NOT_IN_ORIGINAL | (Z=-3000.000000) | 
FX | ShatterGlass | UseCollision | NOT_IN_ORIGINAL | true | 
FX | ShatterGlass | UseMaxCollisions | NOT_IN_ORIGINAL | true | 
FX | ShatterGlass | MaxCollisions | NOT_IN_ORIGINAL | (Min=3.000000,Max=3.000000) | 
FX | ShatterGlass | SpawnFromOtherEmitter | NOT_IN_ORIGINAL | 1 | 
FX | ShatterGlass | SpawnAmount | NOT_IN_ORIGINAL | 1 | 
FX | ShatterGlass | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.900000),Y=(Min=0.500000,Max=0.900000),Z=(Min=0.400000,Max=0.700000)) | 
FX | ShatterGlass | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX | ShatterGlass | StartLocationRange | NOT_IN_ORIGINAL | (Y=(Min=-100.000000,Max=100.000000),Z=(Min=-100.000000,Max=100.000000)) | 
FX | ShatterGlass | SpinParticles | NOT_IN_ORIGINAL | true | 
FX | ShatterGlass | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | ShatterGlass | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | ShatterGlass | DampRotation | NOT_IN_ORIGINAL | true | 
FX | ShatterGlass | RotationDampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.800000)) | 
FX | ShatterGlass | UseRegularSizeScale | NOT_IN_ORIGINAL | true | 
FX | ShatterGlass | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=6.000000,Max=10.000000),Y=(Min=6.000000,Max=10.000000)) | 
FX | ShatterGlass | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 5000.000000 | 
FX | ShatterGlass | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | ShatterGlass | Texture | VALUE_DIFF | Texture'nathans.Skins.glassshards' | Texture'Engine.S_Emitter'
FX | ShatterGlass | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | ShatterGlass | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | ShatterGlass | UseRandomSubdivision | NOT_IN_ORIGINAL | true | 
FX | ShatterGlass | LifetimeRange | NOT_IN_ORIGINAL | (Min=30.000000,Max=30.000000) | 
FX | ShatterGlass | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=25.000000,Max=250.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-100.000000,Max=50.000000)) | 
FX | ShatterGlass | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter9" | 
FX | ShatterGlass | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | ShockerBurnSplat | ProjTexture | VALUE_DIFF | Material'nathans.skins.tazerhitblend' | FinalBlend'nathans.Skins.tazerhitblend'
FX | ShockerLightning | BeamDistanceRange | NOT_IN_ORIGINAL | (Min=50.000000,Max=60.000000) | 
FX | ShockerLightning | DetermineEndPointBy | NOT_IN_ORIGINAL | PTEP_Distance | 
FX | ShockerLightning | LowFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-0.100000,Max=0.100000),Y=(Min=-0.100000,Max=0.100000),Z=(Min=-0.1000000,Max=0.100000)) | 
FX | ShockerLightning | LowFrequencyPoints | NOT_IN_ORIGINAL | 5 | 
FX | ShockerLightning | HighFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-0.100000,Max=0.100000),Y=(Min=-0.100000,Max=0.100000),Z=(Min=-0.100000,Max=0.100000)) | 
FX | ShockerLightning | WarmupTicksPerSecond | NOT_IN_ORIGINAL | 5.0 | 
FX | ShockerLightning | RelativeWarmupTime | NOT_IN_ORIGINAL | 1.0 | 
FX | ShockerLightning | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | ShockerLightning | MaxParticles | NOT_IN_ORIGINAL | 6 | 
FX | ShockerLightning | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | ShockerLightning | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | ShockerLightning | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=1.600000)) | 
FX | ShockerLightning | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | ShockerLightning | Texture | VALUE_DIFF | Texture'nathans.Skins.blast1' | Texture'Engine.S_Emitter'
FX | ShockerLightning | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.400000,Max=0.700000) | 
FX | ShockerLightning | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=1.000000),Y=(Min=-0.30000,Max=0.300000),Z=(Min=-0.300000,Max=0.300000)) | 
FX | ShockerLightning | Name | NOT_IN_ORIGINAL | "SpriteEmitter42" | 
FX | ShockerLightning | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-0.100000,Max=0.100000),Y=(Min=-0.100000,Max=0.100000),Z=(Min=-0.100000,Max=0.100000)) | 
FX | ShockerLightning | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | ShockerLightning | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=3.000000)) | 
FX | ShockerPawnLightning | BeamDistanceRange | NOT_IN_ORIGINAL | (Min=60.000000,Max=90.000000) | 
FX | ShockerPawnLightning | DetermineEndPointBy | NOT_IN_ORIGINAL | PTEP_Distance | 
FX | ShockerPawnLightning | LowFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=-1.000000,Max=1.000000)) | 
FX | ShockerPawnLightning | LowFrequencyPoints | NOT_IN_ORIGINAL | 5 | 
FX | ShockerPawnLightning | HighFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=1.000000,Max=2.000000)) | 
FX | ShockerPawnLightning | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | ShockerPawnLightning | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | ShockerPawnLightning | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | ShockerPawnLightning | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=6.000000,Max=8.000000)) | 
FX | ShockerPawnLightning | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | ShockerPawnLightning | Texture | VALUE_DIFF | Texture'nathans.Skins.lightning6' | Texture'Engine.S_Emitter'
FX | ShockerPawnLightning | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.400000,Max=0.600000) | 
FX | ShockerPawnLightning | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-0.800000,Max=0.800000),Y=(Min=-0.800000,Max=0.800000),Z=(Min=-1.000000,Max=1.000000)) | 
FX | ShockerPawnLightning | Name | NOT_IN_ORIGINAL | "BeamEmitter1" | 
FX | ShockerPawnLightningMP | BeamDistanceRange | NOT_IN_ORIGINAL | (Min=60.000000,Max=90.000000) | 
FX | ShockerPawnLightningMP | DetermineEndPointBy | NOT_IN_ORIGINAL | PTEP_Distance | 
FX | ShockerPawnLightningMP | LowFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=-1.000000,Max=1.000000)) | 
FX | ShockerPawnLightningMP | LowFrequencyPoints | NOT_IN_ORIGINAL | 5 | 
FX | ShockerPawnLightningMP | HighFrequencyNoiseRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=1.000000,Max=2.000000)) | 
FX | ShockerPawnLightningMP | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | ShockerPawnLightningMP | MaxParticles | NOT_IN_ORIGINAL | 4 | 
FX | ShockerPawnLightningMP | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | ShockerPawnLightningMP | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | ShockerPawnLightningMP | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=6.000000,Max=8.000000)) | 
FX | ShockerPawnLightningMP | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | ShockerPawnLightningMP | Texture | VALUE_DIFF | Texture'nathans.Skins.lightning6' | Texture'Engine.S_Emitter'
FX | ShockerPawnLightningMP | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.400000,Max=0.600000) | 
FX | ShockerPawnLightningMP | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-0.800000,Max=0.800000),Y=(Min=-0.800000,Max=0.800000),Z=(Min=-1.000000,Max=1.000000)) | 
FX | ShockerPawnLightningMP | Name | NOT_IN_ORIGINAL | "BeamEmitter1" | 
FX | ShockerSparks | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | ShockerSparks | Acceleration | NOT_IN_ORIGINAL | (Z=-100.000000) | 
FX | ShockerSparks | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | ShockerSparks | FadeOut | NOT_IN_ORIGINAL | True | 
FX | ShockerSparks | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX | ShockerSparks | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000)) | 
FX | ShockerSparks | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | ShockerSparks | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.100000,Max=0.200000),Y=(Min=1.000000,Max=2.000000)) | 
FX | ShockerSparks | Texture | VALUE_DIFF | Texture'nathans.Skins.softwhitedot' | Texture'Engine.S_Emitter'
FX | ShockerSparks | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.500000,Max=0.700000) | 
FX | ShockerSparks | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=15.000000,Max=20.000000)) | 
FX | ShockerSparks | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter25" | 
FX | ShotGunBulletSplat | MaterialBlendingOp | NOT_IN_ORIGINAL | PB_None | 
FX | ShotGunBulletSplat | ProjTexture | VALUE_DIFF | Material'nathans.skins.shotgunhitblend1' | FinalBlend'nathans.Skins.shotgunhitblend1'
FX | ShotgunBulletHitPack | mysplatclass | VALUE_DIFF | Fx.ShotgunBulletSplat | Class'FX.ShotGunBulletSplat'
FX | ShotgunBulletHitPack | mysmokeclass | VALUE_DIFF | Fx.SmokeHitPuffShotgun | Class'FX.SmokeHitPuffShotGun'
FX | ShotgunBulletHitPack | mydirtclass | VALUE_DIFF | Fx.DirtClodsMachineGun | Class'FX.DirtClodsMachineGun'
FX | ShotgunBulletHitPack | mytracerclass | VALUE_DIFF | BulletTracer | Class'Postal2Game.BulletTracer'
FX | SizeableWoof | FadeInEndTime | NOT_IN_ORIGINAL | 0.300000 | 
FX | SizeableWoof | FadeIn | NOT_IN_ORIGINAL | True | 
FX | SizeableWoof | FadeOutStartTime | NOT_IN_ORIGINAL | 2.000000 | 
FX | SizeableWoof | FadeOut | NOT_IN_ORIGINAL | True | 
FX | SizeableWoof | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX | SizeableWoof | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-60.000000,Max=60.000000),Y=(Min=-60.000000,Max=60.000000),Z=(Min=-20.000000,Max=20.000000)) | 
FX | SizeableWoof | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | SizeableWoof | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | SizeableWoof | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | SizeableWoof | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=40.000000,Max=100.000000)) | 
FX | SizeableWoof | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | SizeableWoof | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup' | Texture'Engine.S_Emitter'
FX | SizeableWoof | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | SizeableWoof | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | SizeableWoof | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | SizeableWoof | LifetimeRange | NOT_IN_ORIGINAL | (Min=3.000000) | 
FX | SizeableWoof | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=100.000000,Max=200.000000)) | 
FX | SizeableWoof | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=0.650000,Max=0.650000)) | 
FX | SizeableWoof | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter16" | 
FX | SmokeFireMatch | Acceleration | NOT_IN_ORIGINAL | (Z=-6.000000) | 
FX | SmokeFireMatch | FadeOut | NOT_IN_ORIGINAL | True | 
FX | SmokeFireMatch | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX | SmokeFireMatch | StartLocationOffset | NOT_IN_ORIGINAL | (Z=-20.000000) | 
FX | SmokeFireMatch | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=2.000000)) | 
FX | SmokeFireMatch | DrawStyle | NOT_IN_ORIGINAL | PTDS_Darken | 
FX | SmokeFireMatch | Texture | VALUE_DIFF | Texture'nathans.Skins.pour1' | Texture'Engine.S_Emitter'
FX | SmokeFireMatch | LifetimeRange | NOT_IN_ORIGINAL | (Min=8.000000,Max=8.000000) | 
FX | SmokeFireMatch | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-2.000000,Max=2.000000),Y=(Min=-2.000000,Max=2.000000),Z=(Min=40.000000,Max=40.000000)) | 
FX | SmokeFireMatch | Name | NOT_IN_ORIGINAL | "StripEmitter1" | 
FX | SmokeHitPuff | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
FX | SmokeHitPuffGeneric | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffGeneric | MaxParticles | NOT_IN_ORIGINAL | 3 | 
FX | SmokeHitPuffGeneric | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffGeneric | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX | SmokeHitPuffGeneric | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | SmokeHitPuffGeneric | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffGeneric | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=25.000000,Max=40.000000)) | 
FX | SmokeHitPuffGeneric | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | SmokeHitPuffGeneric | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | SmokeHitPuffGeneric | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | SmokeHitPuffGeneric | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | SmokeHitPuffGeneric | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | SmokeHitPuffGeneric | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffGeneric | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.500000) | 
FX | SmokeHitPuffGeneric | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=-10.000000,Max=10.000000),) | 
FX | SmokeHitPuffGeneric | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX | SmokeHitPuffGeneric | Name | NOT_IN_ORIGINAL | "SpriteEmitter10" | 
FX | SmokeHitPuffMachineGun | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffMachineGun | MaxParticles | NOT_IN_ORIGINAL | 2 | 
FX | SmokeHitPuffMachineGun | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffMachineGun | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX | SmokeHitPuffMachineGun | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | SmokeHitPuffMachineGun | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffMachineGun | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=30.000000,Max=45.000000)) | 
FX | SmokeHitPuffMachineGun | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 15.000000 | 
FX | SmokeHitPuffMachineGun | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | SmokeHitPuffMachineGun | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | SmokeHitPuffMachineGun | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | SmokeHitPuffMachineGun | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | SmokeHitPuffMachineGun | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffMachineGun | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.700000,Max=1.100000) | 
FX | SmokeHitPuffMachineGun | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=-10.000000,Max=10.000000),) | 
FX | SmokeHitPuffMachineGun | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX | SmokeHitPuffMachineGun | Name | NOT_IN_ORIGINAL | "SpriteEmitter10" | 
FX | SmokeHitPuffMelee | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffMelee | MaxParticles | NOT_IN_ORIGINAL | 3 | 
FX | SmokeHitPuffMelee | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffMelee | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX | SmokeHitPuffMelee | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | SmokeHitPuffMelee | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffMelee | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=25.000000,Max=40.000000)) | 
FX | SmokeHitPuffMelee | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | SmokeHitPuffMelee | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | SmokeHitPuffMelee | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | SmokeHitPuffMelee | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | SmokeHitPuffMelee | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | SmokeHitPuffMelee | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffMelee | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.500000) | 
FX | SmokeHitPuffMelee | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-20.000000,Max=20.000000),) | 
FX | SmokeHitPuffMelee | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX | SmokeHitPuffMelee | Name | NOT_IN_ORIGINAL | "SpriteEmitter10" | 
FX | SmokeHitPuffRifle | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffRifle | MaxParticles | NOT_IN_ORIGINAL | 6 | 
FX | SmokeHitPuffRifle | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffRifle | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX | SmokeHitPuffRifle | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | SmokeHitPuffRifle | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffRifle | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=50.000000,Max=60.000000)) | 
FX | SmokeHitPuffRifle | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | SmokeHitPuffRifle | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | SmokeHitPuffRifle | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | SmokeHitPuffRifle | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | SmokeHitPuffRifle | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | SmokeHitPuffRifle | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffRifle | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.500000) | 
FX | SmokeHitPuffRifle | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=-10.000000,Max=10.000000),) | 
FX | SmokeHitPuffRifle | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX | SmokeHitPuffRifle | Name | NOT_IN_ORIGINAL | "SpriteEmitter10" | 
FX | SmokeHitPuffShotGun | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffShotGun | MaxParticles | NOT_IN_ORIGINAL | 3 | 
FX | SmokeHitPuffShotGun | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffShotGun | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX | SmokeHitPuffShotGun | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | SmokeHitPuffShotGun | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffShotGun | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=45.000000,Max=60.000000)) | 
FX | SmokeHitPuffShotGun | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | SmokeHitPuffShotGun | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | SmokeHitPuffShotGun | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | SmokeHitPuffShotGun | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | SmokeHitPuffShotGun | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | SmokeHitPuffShotGun | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | SmokeHitPuffShotGun | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.500000) | 
FX | SmokeHitPuffShotGun | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=-10.000000,Max=10.000000),) | 
FX | SmokeHitPuffShotGun | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX | SmokeHitPuffShotGun | Name | NOT_IN_ORIGINAL | "SpriteEmitter10" | 
FX | SmokePuddle | MaxParticles | NOT_IN_ORIGINAL | 30 | 
FX | SmokePuddle | StartLocationRange | NOT_IN_ORIGINAL | (Z=(Min=-60.000000,Max=60.000000)) | 
FX | SmokePuddle | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | SmokePuddle | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX | SmokePuddle | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | SmokePuddle | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | SmokePuddle | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=80.000000,Max=150.000000)) | 
FX | SmokePuddle | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | SmokePuddle | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | SmokePuddle | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | SmokePuddle | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | SmokePuddle | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | SmokePuddle | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
FX | SmokePuddle | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=70.000000,Max=120.000000)) | 
FX | SmokePuddle | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter13" | 
FX | SmokePuddleCeiling | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | SmokePuddleCeiling | ProjectionNormal | NOT_IN_ORIGINAL | (Z=-1.000000) | 
FX | SmokePuddleCeiling | MaxParticles | NOT_IN_ORIGINAL | 30 | 
FX | SmokePuddleCeiling | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-150.000000)) | 
FX | SmokePuddleCeiling | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | SmokePuddleCeiling | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX | SmokePuddleCeiling | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | SmokePuddleCeiling | UniformSize | NOT_IN_ORIGINAL | True | 
FX | SmokePuddleCeiling | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=100.000000,Max=200.000000)) | 
FX | SmokePuddleCeiling | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | SmokePuddleCeiling | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | SmokePuddleCeiling | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | SmokePuddleCeiling | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | SmokePuddleCeiling | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | SmokePuddleCeiling | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
FX | SmokePuddleCeiling | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-150.000000,Max=150.000000),Y=(Min=-150.000000,Max=150.000000)) | 
FX | SmokePuddleCeiling | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter2" | 
FX | SmokePuddlePuff | MaxParticles | NOT_IN_ORIGINAL | 10 | 
FX | SmokePuddlePuff | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-50.000000,Max=50.000000),Y=(Min=-50.000000,Max=50.000000),Z=(Min=-30.000000,Max=30.000000)) | 
FX | SmokePuddlePuff | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | SmokePuddlePuff | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
FX | SmokePuddlePuff | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | SmokePuddlePuff | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | SmokePuddlePuff | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=80.000000,Max=150.000000)) | 
FX | SmokePuddlePuff | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | SmokePuddlePuff | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 20.000000 | 
FX | SmokePuddlePuff | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | SmokePuddlePuff | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | SmokePuddlePuff | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | SmokePuddlePuff | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | SmokePuddlePuff | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
FX | SmokePuddlePuff | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=70.000000,Max=160.000000)) | 
FX | SmokePuddlePuff | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter22" | 
FX | SmokeStreak | MaxParticles | NOT_IN_ORIGINAL | 30 | 
FX | SmokeStreak | StartLocationRange | NOT_IN_ORIGINAL | (Z=(Min=-60.000000,Max=60.000000)) | 
FX | SmokeStreak | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | SmokeStreak | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX | SmokeStreak | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | SmokeStreak | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | SmokeStreak | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=80.000000,Max=150.000000)) | 
FX | SmokeStreak | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | SmokeStreak | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX | SmokeStreak | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | SmokeStreak | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | SmokeStreak | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | SmokeStreak | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
FX | SmokeStreak | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=70.000000,Max=120.000000)) | 
FX | SmokeStreak | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter13" | 
FX | SparkHit | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
FX | SparkHitMachineGun | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | SparkHitMachineGun | DampingFactorRange | NOT_IN_ORIGINAL | (Z=(Min=0.500000)) | 
FX | SparkHitMachineGun | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | SparkHitMachineGun | MaxParticles | NOT_IN_ORIGINAL | 2 | 
FX | SparkHitMachineGun | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | SparkHitMachineGun | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=1.000000),Y=(Min=10.000000,Max=25.000000)) | 
FX | SparkHitMachineGun | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 10.000000 | 
FX | SparkHitMachineGun | Texture | VALUE_DIFF | Texture'nathans.Skins.softwhitedot' | Texture'Engine.S_Emitter'
FX | SparkHitMachineGun | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.700000,Max=1.000000) | 
FX | SparkHitMachineGun | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-300.000000,Max=300.000000),Y=(Min=-300.000000,Max=300.000000),Z=(Min=-300.000000,Max=300.000000)) | 
FX | SparkHitMachineGun | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=4.000000,Max=4.000000),Y=(Min=4.000000,Max=4.000000),Z=(Min=4.000000,Max=4.000000)) | 
FX | SparkHitMachineGun | Name | NOT_IN_ORIGINAL | "SpriteEmitter12" | 
FX | SparkHitProjectile | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | SparkHitProjectile | DampingFactorRange | NOT_IN_ORIGINAL | (Z=(Min=0.500000)) | 
FX | SparkHitProjectile | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | SparkHitProjectile | MaxParticles | NOT_IN_ORIGINAL | 3 | 
FX | SparkHitProjectile | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | SparkHitProjectile | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=1.000000),Y=(Min=10.000000,Max=25.000000)) | 
FX | SparkHitProjectile | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 10.000000 | 
FX | SparkHitProjectile | Texture | VALUE_DIFF | Texture'nathans.Skins.softwhitedot' | Texture'Engine.S_Emitter'
FX | SparkHitProjectile | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.700000,Max=1.000000) | 
FX | SparkHitProjectile | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-300.000000,Max=300.000000),Y=(Min=-300.000000,Max=300.000000),Z=(Min=-300.000000,Max=300.000000)) | 
FX | SparkHitProjectile | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=4.000000,Max=4.000000),Y=(Min=4.000000,Max=4.000000),Z=(Min=4.000000,Max=4.000000)) | 
FX | SparkHitProjectile | Name | NOT_IN_ORIGINAL | "SpriteEmitter12" | 
FX | SteamEmitter | FadeOutStartTime | NOT_IN_ORIGINAL | 0.800000 | 
FX | SteamEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | SteamEmitter | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX | SteamEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-30.000000,Max=30.000000)) | 
FX | SteamEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | SteamEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX | SteamEmitter | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX | SteamEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=50.000000,Max=90.000000)) | 
FX | SteamEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | SteamEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.wispsmoke' | Texture'Engine.S_Emitter'
FX | SteamEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | SteamEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | SteamEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | SteamEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.200000,Max=1.500000) | 
FX | SteamEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=90.000000,Max=130.000000)) | 
FX | SteamEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter11" | 
FX | StumpBlood | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | StumpBlood | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | StumpBlood | MaxParticles | NOT_IN_ORIGINAL | 4 | 
FX | StumpBlood | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
FX | StumpBlood | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | StumpBlood | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=10.000000),Y=(Min=25.000000,Max=35.000000)) | 
FX | StumpBlood | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
FX | StumpBlood | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | StumpBlood | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodanim2' | Texture'Engine.S_Emitter'
FX | StumpBlood | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | StumpBlood | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | StumpBlood | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | StumpBlood | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.300000,Max=0.350000) | 
FX | StumpBlood | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=150.000000,Max=200.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-20.000000,Max=20.000000)) | 
FX | StumpBlood | Name | NOT_IN_ORIGINAL | "SpriteEmitter14" | 
FX | TrailingFireEmitter | Acceleration | NOT_IN_ORIGINAL | (Z=60.000000) | 
FX | TrailingFireEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Max=10.000000)) | 
FX | TrailingFireEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | TrailingFireEmitter | MaxParticles | NOT_IN_ORIGINAL | 20 | 
FX | TrailingFireEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | TrailingFireEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX | TrailingFireEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | TrailingFireEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=120.000000,Max=180.000000)) | 
FX | TrailingFireEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | TrailingFireEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup2' | Texture'Engine.S_Emitter'
FX | TrailingFireEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | TrailingFireEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | TrailingFireEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | TrailingFireEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
FX | TrailingFireEmitter | Name | NOT_IN_ORIGINAL | "SpriteEmitter13" | 
FX | UrineBodyDrip | Acceleration | NOT_IN_ORIGINAL | (Z=-300.000000) | 
FX | UrineBodyDrip | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | UrineBodyDrip | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | UrineBodyDrip | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=40.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Max=55.000000)) | 
FX | UrineBodyDrip | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=1.200000)) | 
FX | UrineBodyDrip | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | UrineBodyDrip | UniformSize | NOT_IN_ORIGINAL | True | 
FX | UrineBodyDrip | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | UrineBodyDrip | Texture | VALUE_DIFF | Texture'nathans.Skins.drip1' | Texture'Engine.S_Emitter'
FX | UrineBodyDrip | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | UrineBodyDrip | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | UrineBodyDrip | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | UrineBodyDrip | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | UrineBodyDrip | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-30.000000,Max=10.000000)) | 
FX | UrineBodyDrip | Name | NOT_IN_ORIGINAL | "SpriteEmitter36" | 
FX | UrineDripFeeder | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | UrineDripFeeder | Acceleration | NOT_IN_ORIGINAL | (Z=-200.000000) | 
FX | UrineDripFeeder | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | UrineDripFeeder | ColorScaleRepeats | NOT_IN_ORIGINAL | 2.000000 | 
FX | UrineDripFeeder | FadeOutStartTime | NOT_IN_ORIGINAL | 0.150000 | 
FX | UrineDripFeeder | FadeOut | NOT_IN_ORIGINAL | True | 
FX | UrineDripFeeder | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | UrineDripFeeder | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | UrineDripFeeder | SizeScaleRepeats | NOT_IN_ORIGINAL | 2.000000 | 
FX | UrineDripFeeder | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=8.000000,Max=12.000000),Y=(Min=22.000000,Max=32.000000)) | 
FX | UrineDripFeeder | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | UrineDripFeeder | Texture | VALUE_DIFF | Texture'nathans.Skins.drip1' | Texture'Engine.S_Emitter'
FX | UrineDripFeeder | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | UrineDripFeeder | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | UrineDripFeeder | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | UrineDripFeeder | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.800000,Max=1.200000) | 
FX | UrineDripFeeder | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-25.000000,Max=25.000000),Y=(Min=-25.000000,Max=25.000000),Z=(Min=20.000000,Max=40.000000)) | 
FX | UrineDripFeeder | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter6" | 
FX | UrineDripFeeder | FadeInEndTime | NOT_IN_ORIGINAL | 0.100000 | 
FX | UrineDripFeeder | FadeIn | NOT_IN_ORIGINAL | True | 
FX | UrineDripFeeder | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-4.000000,Max=4.000000),Y=(Min=-4.000000,Max=4.000000),Z=(Max=5.000000)) | 
FX | UrineDripTrail | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | UrineDripTrail | Acceleration | NOT_IN_ORIGINAL | (Z=-500.000000) | 
FX | UrineDripTrail | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | UrineDripTrail | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | UrineDripTrail | LocationShapeExtend | NOT_IN_ORIGINAL | PTLSE_Line | 
FX | UrineDripTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | UrineDripTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=3.000000),Y=(Min=1.500000,Max=3.000000)) | 
FX | UrineDripTrail | ParticlesPerSecond | NOT_IN_ORIGINAL | 2.000000 | 
FX | UrineDripTrail | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 2.000000 | 
FX | UrineDripTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | UrineDripTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.drip1' | Texture'Engine.S_Emitter'
FX | UrineDripTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=2.000000) | 
FX | UrineDripTrail | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter13" | 
FX | UrineFlowTrail | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | UrineFlowTrail | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | UrineFlowTrail | FadeOutStartTime | NOT_IN_ORIGINAL | 25.000000 | 
FX | UrineFlowTrail | FadeOut | NOT_IN_ORIGINAL | True | 
FX | UrineFlowTrail | MaxParticles | NOT_IN_ORIGINAL | 25 | 
FX | UrineFlowTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | UrineFlowTrail | UniformSize | NOT_IN_ORIGINAL | True | 
FX | UrineFlowTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=6.000000,Max=8.000000),Y=(Min=6.000000,Max=8.000000)) | 
FX | UrineFlowTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | UrineFlowTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.urinesplat' | Texture'Engine.S_Emitter'
FX | UrineFlowTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | UrineFlowTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | UrineFlowTrail | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | UrineFlowTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=30.000000,Max=30.000000) | 
FX | UrineFlowTrail | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter6" | 
FX | UrineHeadDrip | Acceleration | NOT_IN_ORIGINAL | (Z=-300.000000) | 
FX | UrineHeadDrip | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | UrineHeadDrip | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX | UrineHeadDrip | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=12.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Max=10.000000)) | 
FX | UrineHeadDrip | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=1.200000)) | 
FX | UrineHeadDrip | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | UrineHeadDrip | UniformSize | NOT_IN_ORIGINAL | True | 
FX | UrineHeadDrip | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | UrineHeadDrip | Texture | VALUE_DIFF | Texture'nathans.Skins.drip1' | Texture'Engine.S_Emitter'
FX | UrineHeadDrip | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | UrineHeadDrip | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | UrineHeadDrip | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | UrineHeadDrip | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | UrineHeadDrip | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-30.000000,Max=10.000000)) | 
FX | UrineHeadDrip | Name | NOT_IN_ORIGINAL | "SpriteEmitter36" | 
FX | UrinePourFeeder | Acceleration | NOT_IN_ORIGINAL | (Z=-1800.000000) | 
FX | UrinePourFeeder | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | UrinePourFeeder | FadeInEndTime | NOT_IN_ORIGINAL | 0.300000 | 
FX | UrinePourFeeder | FadeIn | NOT_IN_ORIGINAL | True | 
FX | UrinePourFeeder | FadeOut | NOT_IN_ORIGINAL | True | 
FX | UrinePourFeeder | MaxParticles | NOT_IN_ORIGINAL | 20 | 
FX | UrinePourFeeder | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | UrinePourFeeder | SizeScaleRepeats | NOT_IN_ORIGINAL | 3.000000 | 
FX | UrinePourFeeder | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=1.800000),Y=(Min=0.800000,Max=1.800000)) | 
FX | UrinePourFeeder | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | UrinePourFeeder | Texture | VALUE_DIFF | Texture'nathans.Skins.drips1' | Texture'Engine.S_Emitter'
FX | UrinePourFeeder | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.300000,Max=1.600000) | 
FX | UrinePourFeeder | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=150.000000,Max=150.000000),Z=(Min=200.000000,Max=200.000000)) | 
FX | UrinePourFeeder | Name | NOT_IN_ORIGINAL | "SpriteEmitter1" | 
FX | UrinePourFeeder | FadeOutStartTime | NOT_IN_ORIGINAL | 1.100000 | 
FX | UrinePourFeeder | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | UrinePourFeeder | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.200000,Max=0.500000)) | 
FX | UrinePourFeeder | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | UrinePourFeeder | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | UrinePourFeeder | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | UrinePourFeederMP | Acceleration | NOT_IN_ORIGINAL | (Z=-1800.000000) | 
FX | UrinePourFeederMP | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | UrinePourFeederMP | FadeInEndTime | NOT_IN_ORIGINAL | 0.300000 | 
FX | UrinePourFeederMP | FadeIn | NOT_IN_ORIGINAL | True | 
FX | UrinePourFeederMP | FadeOut | NOT_IN_ORIGINAL | True | 
FX | UrinePourFeederMP | MaxParticles | NOT_IN_ORIGINAL | 25 | 
FX | UrinePourFeederMP | Disabled | NOT_IN_ORIGINAL | true | 
FX | UrinePourFeederMP | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | UrinePourFeederMP | SizeScaleRepeats | NOT_IN_ORIGINAL | 3.000000 | 
FX | UrinePourFeederMP | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=1.800000),Y=(Min=0.800000,Max=1.800000)) | 
FX | UrinePourFeederMP | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | UrinePourFeederMP | Texture | VALUE_DIFF | Texture'nathans.Skins.drips1' | Texture'Engine.S_Emitter'
FX | UrinePourFeederMP | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.300000,Max=1.600000) | 
FX | UrinePourFeederMP | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=150.000000,Max=150.000000),Z=(Min=200.000000,Max=200.000000)) | 
FX | UrinePourFeederMP | Name | NOT_IN_ORIGINAL | "SpriteEmitter1" | 
FX | UrinePourFeederMP | FadeOutStartTime | NOT_IN_ORIGINAL | 1.100000 | 
FX | UrinePourFeederMP | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | UrinePourFeederMP | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.200000,Max=0.500000)) | 
FX | UrinePourFeederMP | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | UrinePourFeederMP | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | UrinePourFeederMP | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | UrinePuddle | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | UrinePuddle | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | UrinePuddle | FadeOutStartTime | NOT_IN_ORIGINAL | 0.500000 | 
FX | UrinePuddle | FadeOut | NOT_IN_ORIGINAL | True | 
FX | UrinePuddle | FadeInEndTime | NOT_IN_ORIGINAL | 0.200000 | 
FX | UrinePuddle | FadeIn | NOT_IN_ORIGINAL | True | 
FX | UrinePuddle | MaxParticles | NOT_IN_ORIGINAL | 3 | 
FX | UrinePuddle | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | UrinePuddle | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=20.000000,Max=20.000000),Y=(Min=20.000000,Max=20.000000)) | 
FX | UrinePuddle | Texture | VALUE_DIFF | Texture'nathans.Skins.urinepuddle' | Texture'Engine.S_Emitter'
FX | UrinePuddle | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | UrinePuddle | Name | NOT_IN_ORIGINAL | "SpriteEmitter7" | 
FX | UrineRippleEmitter | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | UrineRippleEmitter | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | UrineRippleEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | UrineRippleEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000)) | 
FX | UrineRippleEmitter | StartLocationOffset | NOT_IN_ORIGINAL | (Z=5.000000) | 
FX | UrineRippleEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | UrineRippleEmitter | UniformSize | NOT_IN_ORIGINAL | True | 
FX | UrineRippleEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.700000,Max=2.000000)) | 
FX | UrineRippleEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | UrineRippleEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.Bubble' | Texture'Engine.S_Emitter'
FX | UrineRippleEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.500000) | 
FX | UrineRippleEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter11" | 
FX | UrineRippleEmitter | MaxParticles | NOT_IN_ORIGINAL | 20 | 
FX | UrineRippleEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | UrineRippleEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | UrineRippleEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-100.000000,Max=100.000000),Y=(Min=-100.000000,Max=100.000000)) | 
FX | UrineRippleEmitter | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=5.000000),Y=(Min=3.000000,Max=5.000000)) | 
FX | UrineSmallBodyDrip | Acceleration | NOT_IN_ORIGINAL | (Z=-300.000000) | 
FX | UrineSmallBodyDrip | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | UrineSmallBodyDrip | MaxParticles | NOT_IN_ORIGINAL | 6 | 
FX | UrineSmallBodyDrip | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=10.000000,Max=30.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Max=35.000000)) | 
FX | UrineSmallBodyDrip | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=1.200000)) | 
FX | UrineSmallBodyDrip | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX | UrineSmallBodyDrip | UniformSize | NOT_IN_ORIGINAL | True | 
FX | UrineSmallBodyDrip | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | UrineSmallBodyDrip | Texture | VALUE_DIFF | Texture'nathans.Skins.drip1' | Texture'Engine.S_Emitter'
FX | UrineSmallBodyDrip | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | UrineSmallBodyDrip | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | UrineSmallBodyDrip | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | UrineSmallBodyDrip | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
FX | UrineSmallBodyDrip | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-30.000000,Max=10.000000)) | 
FX | UrineSmallBodyDrip | Name | NOT_IN_ORIGINAL | "SpriteEmitter36" | 
FX | UrineSplashEmitter | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | UrineSplashEmitter | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | UrineSplashEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX | UrineSplashEmitter | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX | UrineSplashEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | UrineSplashEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=2.000000,Max=7.000000),Y=(Min=5.000000,Max=12.000000)) | 
FX | UrineSplashEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | UrineSplashEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.urinepour' | Texture'Engine.S_Emitter'
FX | UrineSplashEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | UrineSplashEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | UrineSplashEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | UrineSplashEmitter | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | UrineSplashEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.300000,Max=0.600000) | 
FX | UrineSplashEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=1.000000,Max=10.000000)) | 
FX | UrineSplashEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter7" | 
FX | UrineStreamMP | Acceleration | NOT_IN_ORIGINAL | (Z=-1800.000000) | 
FX | UrineStreamMP | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | UrineStreamMP | FadeInEndTime | NOT_IN_ORIGINAL | 0.300000 | 
FX | UrineStreamMP | FadeIn | NOT_IN_ORIGINAL | True | 
FX | UrineStreamMP | FadeOut | NOT_IN_ORIGINAL | True | 
FX | UrineStreamMP | MaxParticles | NOT_IN_ORIGINAL | 25 | 
FX | UrineStreamMP | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | UrineStreamMP | SizeScaleRepeats | NOT_IN_ORIGINAL | 3.000000 | 
FX | UrineStreamMP | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.800000,Max=1.800000),Y=(Min=0.800000,Max=1.800000)) | 
FX | UrineStreamMP | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX | UrineStreamMP | Texture | VALUE_DIFF | Texture'nathans.Skins.drips1' | Texture'Engine.S_Emitter'
FX | UrineStreamMP | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.300000,Max=1.600000) | 
FX | UrineStreamMP | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=150.000000,Max=150.000000),Z=(Min=200.000000,Max=200.000000)) | 
FX | UrineStreamMP | Name | NOT_IN_ORIGINAL | "SpriteEmitter1" | 
FX | UrineStreamMP | FadeOutStartTime | NOT_IN_ORIGINAL | 1.100000 | 
FX | UrineStreamMP | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | UrineStreamMP | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.200000,Max=0.500000)) | 
FX | UrineStreamMP | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | UrineStreamMP | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | UrineStreamMP | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | UrineTrail | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Normal | 
FX | UrineTrail | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | UrineTrail | FadeOut | NOT_IN_ORIGINAL | True | 
FX | UrineTrail | MaxParticles | NOT_IN_ORIGINAL | 40 | 
FX | UrineTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | UrineTrail | UniformSize | NOT_IN_ORIGINAL | True | 
FX | UrineTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=9.000000,Max=13.000000)) | 
FX | UrineTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | UrineTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.urinesplat' | Texture'Engine.S_Emitter'
FX | UrineTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | UrineTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | UrineTrail | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | UrineTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=15.000000,Max=15.000000) | 
FX | UrineTrail | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter8" | 
FX | VomitExplosion | UseColorScale | NOT_IN_ORIGINAL | True | 
FX | VomitExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
FX | VomitExplosion | MaxParticles | NOT_IN_ORIGINAL | 3 | 
FX | VomitExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
FX | VomitExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
FX | VomitExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000),Y=(Max=1.000000),Z=(Max=1.000000)) | 
FX | VomitExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000),Y=(Max=1.000000),Z=(Max=1.000000)) | 
FX | VomitExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | VomitExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=1.500000),Y=(Min=3.000000,Max=1.500000),Z=(Min=4.000000,Max=3.000000)) | 
FX | VomitExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 25.000000 | 
FX | VomitExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | VomitExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodimpacts' | Texture'Engine.S_Emitter'
FX | VomitExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | VomitExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | VomitExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | VomitExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.500000) | 
FX | VomitExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-80.000000,Max=80.000000),Y=(Min=-80.000000,Max=80.000000),Z=(Max=250.000000)) | 
FX | VomitExplosion | Name | NOT_IN_ORIGINAL | "MeshEmitter5" | 
FX | VomitExplosion | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'awpeoplestatic.Limbs.Gutling2' | 
FX | VomitExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-500.000000) | 
FX | woodchips | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Forward | 
FX | woodchips | Acceleration | NOT_IN_ORIGINAL | (Z=-1000.000000) | 
FX | woodchips | UseCollision | NOT_IN_ORIGINAL | True | 
FX | woodchips | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.900000,Max=0.900000),Y=(Min=0.900000,Max=0.900000),Z=(Min=0.400000,Max=0.400000)) | 
FX | woodchips | MaxParticles | NOT_IN_ORIGINAL | 20 | 
FX | woodchips | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-100.000000,Max=100.000000),Z=(Min=-100.000000,Max=100.000000)) | 
FX | woodchips | UseRotationFrom | NOT_IN_ORIGINAL | PTRS_Actor | 
FX | woodchips | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | woodchips | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=10.000000,Max=25.000000),Y=(Min=10.000000,Max=25.000000)) | 
FX | woodchips | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX | woodchips | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | woodchips | Texture | VALUE_DIFF | Texture'nathans.Skins.plywoodparts' | Texture'Engine.S_Emitter'
FX | woodchips | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX | woodchips | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | woodchips | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX | woodchips | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.500000,Max=3.000000) | 
FX | woodchips | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-50.000000,Max=-200.000000),Z=(Min=-100.000000,Max=100.000000)) | 
FX | woodchips | Name | NOT_IN_ORIGINAL | "SpriteEmitter1" | 
FX | artery | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
FX | artery | Acceleration | NOT_IN_ORIGINAL | (Z=-1000.000000) | 
FX | artery | MaxParticles | NOT_IN_ORIGINAL | 45 | 
FX | artery | UseRotationFrom | NOT_IN_ORIGINAL | PTRS_Actor | 
FX | artery | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX | artery | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=10.000000,Max=15.000000),Y=(Min=25.000000,Max=35.000000)) | 
FX | artery | ParticlesPerSecond | NOT_IN_ORIGINAL | 15.000000 | 
FX | artery | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX | artery | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodanim1' | Texture'Engine.S_Emitter'
FX | artery | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
FX | artery | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX | artery | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX | artery | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.500000,Max=1.500000) | 
FX | artery | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=170.000000,Max=200.000000),Z=(Min=670.000000,Max=700.000000)) | 
FX | artery | Name | NOT_IN_ORIGINAL | "SpriteEmitter24" | 
FX | artery | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
FX2 | ChainsawSmokeNew | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | ChainsawSmokeNew | MaxParticles | NOT_IN_ORIGINAL | 2 | 
FX2 | ChainsawSmokeNew | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | ChainsawSmokeNew | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.4)) | 
FX2 | ChainsawSmokeNew | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX2 | ChainsawSmokeNew | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | ChainsawSmokeNew | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=7.000000)) | 
FX2 | ChainsawSmokeNew | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
FX2 | ChainsawSmokeNew | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX2 | ChainsawSmokeNew | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX2 | ChainsawSmokeNew | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | ChainsawSmokeNew | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX2 | ChainsawSmokeNew | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | ChainsawSmokeNew | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.2300000,Max=0.250000) | 
FX2 | ChainsawSmokeNew | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-28.000000,Max=28.000000),Y=(Min=-28.000000,Max=28.000000),Z=(Min=-28.000000,Max=28.000000)) | 
FX2 | ChainsawSmokeNew | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX2 | ChainsawSmokeNew | Name | NOT_IN_ORIGINAL | "SpriteEmitterCS" | 
FX2 | DynamiteSparklerFPS | FadeOut | NOT_IN_ORIGINAL | True | 
FX2 | DynamiteSparklerFPS | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | DynamiteSparklerFPS | MaxParticles | NOT_IN_ORIGINAL | 20 | 
FX2 | DynamiteSparklerFPS | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | DynamiteSparklerFPS | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.0,Max=4.0)) | 
FX2 | DynamiteSparklerFPS | UniformSize | NOT_IN_ORIGINAL | True | 
FX2 | DynamiteSparklerFPS | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX2 | DynamiteSparklerFPS | Texture | VALUE_DIFF | Texture'xPatchTex.FX.FuseSparkler' | Texture'Engine.S_Emitter'
FX2 | DynamiteSparklerFPS | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | DynamiteSparklerFPS | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX2 | DynamiteSparklerFPS | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | DynamiteSparklerFPS | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.2,Max=0.3) | 
FX2 | DynamiteSparklerFPS | StartVelocityRange | NOT_IN_ORIGINAL | (Y=(Min=0.0,Max=-85.0),Z=(Min=0.0,Max=85.0)) | 
FX2 | DynamiteSparklerFPS | VelocityLossRange | NOT_IN_ORIGINAL | (Y=(Min=5.0,Max=5.0),Z=(Min=5.0,Max=5.0)) | 
FX2 | DynamiteSparklerFPS | Name | NOT_IN_ORIGINAL | "SpriteEmitter292" | 
FX2 | KissEmitter | Acceleration | NOT_IN_ORIGINAL | (Z=300.000000) | 
FX2 | KissEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX2 | KissEmitter | FadeIn | NOT_IN_ORIGINAL | True | 
FX2 | KissEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000)) | 
FX2 | KissEmitter | SphereRadiusRange | NOT_IN_ORIGINAL | (Min=12.000000,Max=555.000000) | 
FX2 | KissEmitter | UseRotationFrom | NOT_IN_ORIGINAL | PTRS_Normal | 
FX2 | KissEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | KissEmitter | SpinCCWorCW | NOT_IN_ORIGINAL | (X=5.000000,Y=5.000000,Z=5.000000) | 
FX2 | KissEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.100000,Max=0.100000),Y=(Min=1.000000,Max=1.000000),Z=(Min=-5.000000,Max=1.000000)) | 
FX2 | KissEmitter | StartSpinRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=3.000000),Y=(Min=1.000000,Max=3.000000),Z=(Min=1.000000,Max=3.000000)) | 
FX2 | KissEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | KissEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Max=70.000000),Y=(Max=70.000000),Z=(Max=70.000000)) | 
FX2 | KissEmitter | UniformSize | NOT_IN_ORIGINAL | True | 
FX2 | KissEmitter | ParticlesPerSecond | NOT_IN_ORIGINAL | 4.000000 | 
FX2 | KissEmitter | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 4.000000 | 
FX2 | KissEmitter | Texture | VALUE_DIFF | Texture'GenFX.LensFlar.DotPink' | Texture'Engine.S_Emitter'
FX2 | KissEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=4.0) | 
FX2 | KissEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-250.000000,Max=250.000000),Y=(Min=-250.000000,Max=250.000000),Z=(Min=90.000000,Max=200.000000)) | 
FX2 | KissEmitter | StartVelocityRadialRange | NOT_IN_ORIGINAL | (Min=-5.000000,Max=5.000000) | 
FX2 | KissEmitter | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000)) | 
FX2 | KissEmitter | AddVelocityMultiplierRange | NOT_IN_ORIGINAL | (Z=(Min=-9.000000,Max=-1.000000)) | 
FX2 | KissEmitter | Name | NOT_IN_ORIGINAL | "PinkFX2" | 
FX2 | KissEmitter | UseCollision | NOT_IN_ORIGINAL | True | 
FX2 | KissEmitter | UseColorScale | NOT_IN_ORIGINAL | True | 
FX2 | KissEmitter | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX2 | KissEmitter | StartLocationOffset | NOT_IN_ORIGINAL | (Z=-30.000000) | 
FX2 | KissEmitter | StartMassRange | NOT_IN_ORIGINAL | (Max=6.000000) | 
FX2 | MachineGunMuzzleFlash | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | MachineGunMuzzleFlash | MaxParticles | NOT_IN_ORIGINAL | 1 | 
FX2 | MachineGunMuzzleFlash | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | MachineGunMuzzleFlash | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX2 | MachineGunMuzzleFlash | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX2 | MachineGunMuzzleFlash | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | MachineGunMuzzleFlash | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=3.500000,Max=4.000000)) | 
FX2 | MachineGunMuzzleFlash | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 15.000000 | 
FX2 | MachineGunMuzzleFlash | Texture | VALUE_DIFF | Texture'nathans.Skins.expl1color' | Texture'Engine.S_Emitter'
FX2 | MachineGunMuzzleFlash | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | MachineGunMuzzleFlash | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX2 | MachineGunMuzzleFlash | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | MachineGunMuzzleFlash | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.300000,Max=0.300000) | 
FX2 | MachineGunMuzzleFlash | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX2 | MachineGunMuzzleFlash | Name | NOT_IN_ORIGINAL | "SpriteEmitter69" | 
FX2 | MuzzleFlash01 | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | MuzzleFlash01 | MaxParticles | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleFlash01 | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash01 | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.250000)) | 
FX2 | MuzzleFlash01 | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.300000)) | 
FX2 | MuzzleFlash01 | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash01 | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=5.000000)) | 
FX2 | MuzzleFlash01 | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 15.000000 | 
FX2 | MuzzleFlash01 | Texture | VALUE_DIFF | Texture'nathans.Skins.expl1color' | Texture'Engine.S_Emitter'
FX2 | MuzzleFlash01 | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleFlash01 | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX2 | MuzzleFlash01 | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash01 | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.300000,Max=0.300000) | 
FX2 | MuzzleFlash01 | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX2 | MuzzleFlash01 | Name | NOT_IN_ORIGINAL | "SpriteEmitter99" | 
FX2 | MuzzleFlash02 | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | MuzzleFlash02 | MaxParticles | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleFlash02 | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash02 | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.450000)) | 
FX2 | MuzzleFlash02 | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.800000)) | 
FX2 | MuzzleFlash02 | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash02 | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=4.000000,Max=6.000000)) | 
FX2 | MuzzleFlash02 | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 30.000000 | 
FX2 | MuzzleFlash02 | Texture | VALUE_DIFF | Texture'nathans.Skins.expl1color' | Texture'Engine.S_Emitter'
FX2 | MuzzleFlash02 | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleFlash02 | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX2 | MuzzleFlash02 | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash02 | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.300000,Max=0.300000) | 
FX2 | MuzzleFlash02 | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX2 | MuzzleFlash02 | Name | NOT_IN_ORIGINAL | "SpriteEmitter99" | 
FX2 | MuzzleFlash03 | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | MuzzleFlash03 | MaxParticles | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleFlash03 | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash03 | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.450000)) | 
FX2 | MuzzleFlash03 | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.800000)) | 
FX2 | MuzzleFlash03 | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash03 | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=3.000000,Max=4.000000)) | 
FX2 | MuzzleFlash03 | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 15.000000 | 
FX2 | MuzzleFlash03 | Texture | VALUE_DIFF | Texture'nathans.Skins.expl1color' | Texture'Engine.S_Emitter'
FX2 | MuzzleFlash03 | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleFlash03 | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX2 | MuzzleFlash03 | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash03 | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.300000,Max=0.300000) | 
FX2 | MuzzleFlash03 | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX2 | MuzzleFlash03 | Name | NOT_IN_ORIGINAL | "SpriteEmitter99" | 
FX2 | MuzzleFlashCatBlood | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | MuzzleFlashCatBlood | MaxParticles | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleFlashCatBlood | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlashCatBlood | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.450000)) | 
FX2 | MuzzleFlashCatBlood | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.800000)) | 
FX2 | MuzzleFlashCatBlood | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlashCatBlood | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=1.000000)) | 
FX2 | MuzzleFlashCatBlood | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 30.000000 | 
FX2 | MuzzleFlashCatBlood | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX2 | MuzzleFlashCatBlood | Texture | VALUE_DIFF | Texture'nathans.muzzleflashes.bloodmuzzleflash' | Texture'Engine.S_Emitter'
FX2 | MuzzleFlashCatBlood | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleFlashCatBlood | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleFlashCatBlood | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlashCatBlood | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.030000,Max=0.030000) | 
FX2 | MuzzleFlashCatBlood | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX2 | MuzzleFlashCatBlood | Name | NOT_IN_ORIGINAL | "CatBloodEmitter2" | 
FX2 | MuzzleFlashCatBloodAlt | FadeOut | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlashCatBloodAlt | MaxParticles | NOT_IN_ORIGINAL | 4 | 
FX2 | MuzzleFlashCatBloodAlt | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | MuzzleFlashCatBloodAlt | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlashCatBloodAlt | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX2 | MuzzleFlashCatBloodAlt | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX2 | MuzzleFlashCatBloodAlt | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlashCatBloodAlt | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=11.000000,Max=19.000000)) | 
FX2 | MuzzleFlashCatBloodAlt | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
FX2 | MuzzleFlashCatBloodAlt | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX2 | MuzzleFlashCatBloodAlt | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodimpacts' | Texture'Engine.S_Emitter'
FX2 | MuzzleFlashCatBloodAlt | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleFlashCatBloodAlt | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX2 | MuzzleFlashCatBloodAlt | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlashCatBloodAlt | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.400000,Max=0.600000) | 
FX2 | MuzzleFlashCatBloodAlt | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=-30.000000,Max=30.000000)) | 
FX2 | MuzzleFlashCatBloodAlt | Name | NOT_IN_ORIGINAL | "CatBloodEmitter" | 
FX2 | MuzzleFlashEmitter | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
FX2 | MuzzleFlash_Minigun | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | MuzzleFlash_Minigun | MaxParticles | NOT_IN_ORIGINAL | 2 | 
FX2 | MuzzleFlash_Minigun | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash_Minigun | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX2 | MuzzleFlash_Minigun | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX2 | MuzzleFlash_Minigun | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash_Minigun | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=15.000000,Max=20.000000)) | 
FX2 | MuzzleFlash_Minigun | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
FX2 | MuzzleFlash_Minigun | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX2 | MuzzleFlash_Minigun | Texture | VALUE_DIFF | Texture'xPatchTex.FX.MuzzleMinigun' | Texture'Engine.S_Emitter'
FX2 | MuzzleFlash_Minigun | TextureUSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX2 | MuzzleFlash_Minigun | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX2 | MuzzleFlash_Minigun | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash_Minigun | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.025000,Max=0.075000) | 
FX2 | MuzzleFlash_Minigun | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX2 | MuzzleFlash_Minigun | Name | NOT_IN_ORIGINAL | "SpriteEmitterMG" | 
FX2 | MuzzleFlash_SMG | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | MuzzleFlash_SMG | MaxParticles | NOT_IN_ORIGINAL | 2 | 
FX2 | MuzzleFlash_SMG | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash_SMG | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX2 | MuzzleFlash_SMG | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX2 | MuzzleFlash_SMG | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash_SMG | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=9.500000,Max=20.000000)) | 
FX2 | MuzzleFlash_SMG | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
FX2 | MuzzleFlash_SMG | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX2 | MuzzleFlash_SMG | Texture | VALUE_DIFF | Texture'nathans.Skins.expl1color' | Texture'Engine.S_Emitter'
FX2 | MuzzleFlash_SMG | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleFlash_SMG | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX2 | MuzzleFlash_SMG | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash_SMG | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.025000,Max=0.075000) | 
FX2 | MuzzleFlash_SMG | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX2 | MuzzleFlash_SMG | Name | NOT_IN_ORIGINAL | "SpriteEmitterSMG" | 
FX2 | MuzzleFlash_SawnOff | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | MuzzleFlash_SawnOff | MaxParticles | NOT_IN_ORIGINAL | 2 | 
FX2 | MuzzleFlash_SawnOff | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash_SawnOff | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX2 | MuzzleFlash_SawnOff | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX2 | MuzzleFlash_SawnOff | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash_SawnOff | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=9.500000,Max=20.000000)) | 
FX2 | MuzzleFlash_SawnOff | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
FX2 | MuzzleFlash_SawnOff | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX2 | MuzzleFlash_SawnOff | Texture | VALUE_DIFF | Texture'Timb.muzzleflash.shotgun_corona' | Texture'Engine.S_Emitter'
FX2 | MuzzleFlash_SawnOff | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleFlash_SawnOff | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleFlash_SawnOff | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleFlash_SawnOff | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.025000,Max=0.075000) | 
FX2 | MuzzleFlash_SawnOff | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX2 | MuzzleFlash_SawnOff | Name | NOT_IN_ORIGINAL | "SpriteEmitterSawnOff" | 
FX2 | MuzzleSmoke01 | UseColorScale | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke01 | MaxParticles | NOT_IN_ORIGINAL | 4 | 
FX2 | MuzzleSmoke01 | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=2.000000,Max=6.000000),Y=(Min=-2.000000,Max=2.000000),Z=(Min=-2.000000,Max=2.000000)) | 
FX2 | MuzzleSmoke01 | UseRotationFrom | NOT_IN_ORIGINAL | PTRS_Actor | 
FX2 | MuzzleSmoke01 | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke01 | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=2.000000)) | 
FX2 | MuzzleSmoke01 | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX2 | MuzzleSmoke01 | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke01 | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=12.000000,Max=16.000000)) | 
FX2 | MuzzleSmoke01 | UniformSize | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke01 | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 200.000000 | 
FX2 | MuzzleSmoke01 | Texture | VALUE_DIFF | Texture'xPatchTex.FX.smoketest01' | Texture'Engine.S_Emitter'
FX2 | MuzzleSmoke01 | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX2 | MuzzleSmoke01 | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.600000,Max=0.800000) | 
FX2 | MuzzleSmoke01 | InitialDelayRange | NOT_IN_ORIGINAL | (Min=0.100000,Max=0.100000) | 
FX2 | MuzzleSmoke01 | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=80.000000,Max=100.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=-15.000000,Max=15.000000)) | 
FX2 | MuzzleSmoke01 | Name | NOT_IN_ORIGINAL | "SpriteEmitter5" | 
FX2 | MuzzleSmoke02 | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | MuzzleSmoke02 | MaxParticles | NOT_IN_ORIGINAL | 2 | 
FX2 | MuzzleSmoke02 | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke02 | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX2 | MuzzleSmoke02 | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX2 | MuzzleSmoke02 | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke02 | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=2.500000,Max=3.000000)) | 
FX2 | MuzzleSmoke02 | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
FX2 | MuzzleSmoke02 | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
FX2 | MuzzleSmoke02 | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
FX2 | MuzzleSmoke02 | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleSmoke02 | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX2 | MuzzleSmoke02 | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke02 | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.800000,Max=1.000000) | 
FX2 | MuzzleSmoke02 | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-8.000000,Max=8.000000),Y=(Min=-8.000000,Max=8.000000),Z=(Min=-8.000000,Max=8.000000)) | 
FX2 | MuzzleSmoke02 | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX2 | MuzzleSmoke02 | Name | NOT_IN_ORIGINAL | "SpriteEmitter39" | 
FX2 | MuzzleSmoke03 | UseColorScale | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke03 | FadeOut | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke03 | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | MuzzleSmoke03 | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke03 | StartSpinRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000,Max=1.000000),Y=(Min=-1.000000,Max=1.000000),Z=(Min=-1.000000,Max=1.000000)) | 
FX2 | MuzzleSmoke03 | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke03 | StartSizeRange | NOT_IN_ORIGINAL | (X=(Max=120.000000)) | 
FX2 | MuzzleSmoke03 | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX2 | MuzzleSmoke03 | Texture | VALUE_DIFF | Texture'xPatchTex.FX.SmokePuff01' | Texture'Engine.S_Emitter'
FX2 | MuzzleSmoke03 | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleSmoke03 | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleSmoke03 | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke03 | UseSubdivisionScale | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke03 | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke03 | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.600000,Max=0.800000) | 
FX2 | MuzzleSmoke03 | MaxParticles | NOT_IN_ORIGINAL | 1 | 
FX2 | MuzzleSmoke03 | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX2 | MuzzleSmoke03 | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
FX2 | MuzzleSmoke03 | Name | NOT_IN_ORIGINAL | "SpriteEmitter97" | 
FX2 | MuzzleSmoke03 | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX2 | MuzzleSmoke03 | FadeIn | NOT_IN_ORIGINAL | True | 
FX2 | MuzzleSmoke03 | UseRotationFrom | NOT_IN_ORIGINAL | PTRS_Actor | 
FX2 | MuzzleSmoke03 | UniformSize | NOT_IN_ORIGINAL | True | 
FX2 | MyHeartEmitter | Acceleration | NOT_IN_ORIGINAL | (X=1.000000,Y=1.000000,Z=200.000000) | 
FX2 | MyHeartEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX2 | MyHeartEmitter | FadeIn | NOT_IN_ORIGINAL | True | 
FX2 | MyHeartEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-70.000000,Max=70.000000),Y=(Min=-70.000000,Max=70.000000),Z=(Min=-5.000000,Max=15.000000)) | 
FX2 | MyHeartEmitter | SphereRadiusRange | NOT_IN_ORIGINAL | (Min=12.000000,Max=555.000000) | 
FX2 | MyHeartEmitter | UseRotationFrom | NOT_IN_ORIGINAL | PTRS_Normal | 
FX2 | MyHeartEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | MyHeartEmitter | SpinCCWorCW | NOT_IN_ORIGINAL | (X=5.000000,Y=5.000000,Z=5.000000) | 
FX2 | MyHeartEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.100000,Max=0.100000),Y=(Min=1.000000,Max=1.000000),Z=(Min=-5.000000,Max=1.000000)) | 
FX2 | MyHeartEmitter | StartSpinRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=3.000000),Y=(Min=1.000000,Max=3.000000),Z=(Min=1.000000,Max=3.000000)) | 
FX2 | MyHeartEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | MyHeartEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=6.000000),Y=(Min=5.000000,Max=6.000000),Z=(Min=6.000000,Max=6.500000)) | 
FX2 | MyHeartEmitter | UniformSize | NOT_IN_ORIGINAL | True | 
FX2 | MyHeartEmitter | ParticlesPerSecond | NOT_IN_ORIGINAL | 5.000000 | 
FX2 | MyHeartEmitter | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 5.000000 | 
FX2 | MyHeartEmitter | Texture | VALUE_DIFF | Texture'P2R_Tex_D.Env.heart' | Texture'Engine.S_Emitter'
FX2 | MyHeartEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=6.000000,Max=0.900000) | 
FX2 | MyHeartEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-110.000000,Max=122.000000),Y=(Min=-110.000000,Max=150.000000),Z=(Min=40.000000,Max=2.000000)) | 
FX2 | MyHeartEmitter | StartVelocityRadialRange | NOT_IN_ORIGINAL | (Min=-5.000000,Max=5.000000) | 
FX2 | MyHeartEmitter | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=-1.000000)) | 
FX2 | MyHeartEmitter | AddVelocityMultiplierRange | NOT_IN_ORIGINAL | (Z=(Min=-9.000000,Max=-1.000000)) | 
FX2 | MyHeartEmitter | Name | NOT_IN_ORIGINAL | "HeartsFX" | 
FX2 | MyPinkEmitter | Acceleration | NOT_IN_ORIGINAL | (Z=300.000000) | 
FX2 | MyPinkEmitter | UseCollision | NOT_IN_ORIGINAL | True | 
FX2 | MyPinkEmitter | UseColorScale | NOT_IN_ORIGINAL | True | 
FX2 | MyPinkEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
FX2 | MyPinkEmitter | FadeIn | NOT_IN_ORIGINAL | True | 
FX2 | MyPinkEmitter | MaxParticles | NOT_IN_ORIGINAL | 8 | 
FX2 | MyPinkEmitter | StartLocationOffset | NOT_IN_ORIGINAL | (Z=-30.000000) | 
FX2 | MyPinkEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000)) | 
FX2 | MyPinkEmitter | StartMassRange | NOT_IN_ORIGINAL | (Max=6.000000) | 
FX2 | MyPinkEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | MyPinkEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Max=70.000000),Y=(Max=70.000000),Z=(Max=70.000000)) | 
FX2 | MyPinkEmitter | ParticlesPerSecond | NOT_IN_ORIGINAL | 1.000000 | 
FX2 | MyPinkEmitter | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
FX2 | MyPinkEmitter | Texture | VALUE_DIFF | Texture'GenFX.LensFlar.DotPink' | Texture'Engine.S_Emitter'
FX2 | MyPinkEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000) | 
FX2 | MyPinkEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-250.000000,Max=250.000000),Y=(Min=-250.000000,Max=250.000000),Z=(Min=90.000000,Max=200.000000)) | 
FX2 | MyPinkEmitter | Name | NOT_IN_ORIGINAL | "PinkFX" | 
FX2 | ShotgunMuzzleFlash | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | ShotgunMuzzleFlash | MaxParticles | NOT_IN_ORIGINAL | 1 | 
FX2 | ShotgunMuzzleFlash | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | ShotgunMuzzleFlash | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX2 | ShotgunMuzzleFlash | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
FX2 | ShotgunMuzzleFlash | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | ShotgunMuzzleFlash | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=4.500000,Max=5.000000)) | 
FX2 | ShotgunMuzzleFlash | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 15.000000 | 
FX2 | ShotgunMuzzleFlash | Texture | VALUE_DIFF | Texture'nathans.Skins.expl1color' | Texture'Engine.S_Emitter'
FX2 | ShotgunMuzzleFlash | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | ShotgunMuzzleFlash | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX2 | ShotgunMuzzleFlash | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | ShotgunMuzzleFlash | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.300000,Max=0.400000) | 
FX2 | ShotgunMuzzleFlash | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX2 | ShotgunMuzzleFlash | Name | NOT_IN_ORIGINAL | "SpriteEmitter29" | 
FX2 | SmallMuzzleFlash | Acceleration | NOT_IN_ORIGINAL | (X=5.000000) | 
FX2 | SmallMuzzleFlash | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
FX2 | SmallMuzzleFlash | MaxParticles | NOT_IN_ORIGINAL | 1 | 
FX2 | SmallMuzzleFlash | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | SmallMuzzleFlash | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.050000)) | 
FX2 | SmallMuzzleFlash | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
FX2 | SmallMuzzleFlash | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | SmallMuzzleFlash | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=1.000000,Max=3.000000)) | 
FX2 | SmallMuzzleFlash | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 15.000000 | 
FX2 | SmallMuzzleFlash | Texture | VALUE_DIFF | Texture'nathans.Skins.expl1color' | Texture'Engine.S_Emitter'
FX2 | SmallMuzzleFlash | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | SmallMuzzleFlash | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX2 | SmallMuzzleFlash | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | SmallMuzzleFlash | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.300000,Max=0.300000) | 
FX2 | SmallMuzzleFlash | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
FX2 | SmallMuzzleFlash | Name | NOT_IN_ORIGINAL | "SpriteEmitter99" | 
FX2 | SmokeEmitterMap | Acceleration | NOT_IN_ORIGINAL | (X=30.000000,Y=-10.000000,Z=-20.000000) | 
FX2 | SmokeEmitterMap | FadeOutStartTime | NOT_IN_ORIGINAL | 1.200000 | 
FX2 | SmokeEmitterMap | FadeOut | NOT_IN_ORIGINAL | True | 
FX2 | SmokeEmitterMap | FadeInEndTime | NOT_IN_ORIGINAL | 1.000000 | 
FX2 | SmokeEmitterMap | FadeIn | NOT_IN_ORIGINAL | True | 
FX2 | SmokeEmitterMap | MaxParticles | NOT_IN_ORIGINAL | 15 | 
FX2 | SmokeEmitterMap | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-40.000000,Max=40.000000)) | 
FX2 | SmokeEmitterMap | SpinParticles | NOT_IN_ORIGINAL | True | 
FX2 | SmokeEmitterMap | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
FX2 | SmokeEmitterMap | UseSizeScale | NOT_IN_ORIGINAL | True | 
FX2 | SmokeEmitterMap | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=80.000000)) | 
FX2 | SmokeEmitterMap | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
FX2 | SmokeEmitterMap | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
FX2 | SmokeEmitterMap | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
FX2 | SmokeEmitterMap | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
FX2 | SmokeEmitterMap | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=2.000000) | 
FX2 | SmokeEmitterMap | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=60.000000,Max=100.000000)) | 
FX2 | SmokeEmitterMap | Name | NOT_IN_ORIGINAL | "SpriteEmitter18" | 
FX2 | WeatherEffect | ViewOffset | VALUE_DIFF | (Z=2000) | (Z=2000.000000)
GameTypes | AWGameSP | GameStateClass | NOT_IN_ORIGINAL | Class'AWGameState' | 
GameTypes | AWGameSP | KillMeTag | NOT_IN_ORIGINAL | "Phraud" | 
GameTypes | AWGameSP | TriggerOnCompletionTag | NOT_IN_ORIGINAL | "DiedEarly" | 
GameTypes | AWGameSP | Name | NOT_IN_ORIGINAL | "DayBase9" | 
GameTypes | AWGameSP | UniqueName | NOT_IN_ORIGINAL | "DAY_B" | 
GameTypes | AWGameSP | Description | NOT_IN_ORIGINAL | "Sunday" | 
GameTypes | AWGameSP | StartDayURL | NOT_IN_ORIGINAL | "VincesHouse.fuk" | 
GameTypes | AWGameSP | LoadTex | NOT_IN_ORIGINAL | "aw_textures.loading_sun" | 
GameTypes | AWGameSP | DudeStartComment | NOT_IN_ORIGINAL | "DudeDialog.dude_map_exit1" | 
GameTypes | AWGameSP | IntroURL | NOT_IN_ORIGINAL | "MovieIntro.fuk" | 
GameTypes | AWGameSP | StartFirstDayURL | NOT_IN_ORIGINAL | "Hospital.fuk" | 
GameTypes | AWGameSP | StartNextDayURL | NOT_IN_ORIGINAL | "custest.fuk" | 
GameTypes | AWGameSP | SundayURL | NOT_IN_ORIGINAL | "VincesHouse.fuk#Pad1?peer" | 
GameTypes | AWGameSP | DefaultPlayerClassName | NOT_IN_ORIGINAL | "AWPawns.AWDude" | 
GameTypes | AWGameSP | HUDType | NOT_IN_ORIGINAL | "Postal2Game.P2HUD" | 
GameTypes | AWGameSP | DefaultPlayerName | NOT_IN_ORIGINAL | "TheDude" | 
GameTypes | AWGameSP | GameName | NOT_IN_ORIGINAL | "Apocalypse Weekend" | 
GameTypes | AWGameSP | PlayerControllerClassName | NOT_IN_ORIGINAL | "GameTypes.AWPlayer" | 
GameTypes | AWGameSP | StatsScreenClassName | NOT_IN_ORIGINAL | "GameTypes.AWStatsScreen" | 
GameTypes | AWGameSP | ChameleonClass | NOT_IN_ORIGINAL | class'ChameleonPlus' | 
GameTypes | AWGameSP | MainMenuURL | NOT_IN_ORIGINAL | "AWstartup" | 
GameTypes | AWGameSP | DayNames[0] | NOT_IN_ORIGINAL | "Saturday" | 
GameTypes | AWGameSP | DayNames[1] | NOT_IN_ORIGINAL | "Sunday" | 
GameTypes | AWGameSPFinal | bAllowBehindView | NOT_IN_ORIGINAL | True | 
GameTypes | AWGameSPFinal | DefaultPlayerClassName | NOT_IN_ORIGINAL | "GameTypes.AWPostalDude" | 
GameTypes | AWGameSPFinal | HUDType | NOT_IN_ORIGINAL | "GameTypes.AWWrapHUD" | 
GameTypes | AWGameSPFinal | PlayerControllerClassName | NOT_IN_ORIGINAL | "GameTypes.AWDudePlayer" | 
GameTypes | AWGameSPFinal | ChameleonClass | NOT_IN_ORIGINAL | class'ChameleonPlus' | 
GameTypes | AWGameSPFinal | KissEmitterClass | NOT_IN_ORIGINAL | class'FX2.KissEmitter' | 
GameTypes | AWGameSPFinal | MenuTitleTex | NOT_IN_ORIGINAL | "AW_ProductName.ProductMenu" | 
GameTypes | AWGameSPFinal | GameName | NOT_IN_ORIGINAL | "POSTAL 2: Apocalypse Weekend" | 
GameTypes | AWGameSPFinal | GameNameShort | NOT_IN_ORIGINAL | "Apocalypse Weekend" | 
GameTypes | AWGameSPFinal | GameDescription | NOT_IN_ORIGINAL | "The expansion pack for POSTAL 2. It's the weekend, and your trailer's been impounded, your dog is about to be put to sleep, and your hateful wife has left you... well, at least it isn't all bad." | 
GameTypes | AWGameSPFinal | HolidaySpawnerClassName | NOT_IN_ORIGINAL | "Postal2Holidays.HolidaySpawner" | 
GameTypes | AWGameSPFinal | LoadoutDays[1] | NOT_IN_ORIGINAL | (Items=((Item=class'ShovelWeapon'),(Item=class'PistolWeapon',Amount=250),(Item=class'GSelectWeapon',Amount=200),(Item=class'GrenadeWeapon',Amount=25),(Item=class'PizzaInv',Amount=10),(Item=class'CrackInv',Amount=3),(Item=class'ShotgunWeapon',Amount=120),(Item=class'FastFoodInv',Amount=10),(Item=class'SledgeWeapon'),(Item=class'MP5Weapon',Amount=200),(Item=class'MachineGunWeapon',Amount=200),(Item=class'BodyArmorInv'),(Item=class'CatnipInv',Amount=2),(Item=class'RadarInv',Amount=200),(Item=class'LauncherWeapon',Amount=100),(Item=class'MacheteWeapon'),(Item=class'ChainsawWeapon',Amount=150),(Item=class'GasCanWeapon',Amount=100))) | 
GameTypes | AWGameSPFinal | DayNames[0] | NOT_IN_ORIGINAL | "Saturday" | 
GameTypes | AWGameSPFinal | DayNames[1] | NOT_IN_ORIGINAL | "Sunday" | 
GameTypes | AWPGameInfo | WeekendStartURL | NOT_IN_ORIGINAL | "MovieIntro.fuk" | 
GameTypes | AWPGameInfo | SundayURL | NOT_IN_ORIGINAL | "VincesHouse.fuk#Pad1?peer" | 
GameTypes | AWPGameInfo | DynamicMainMenuURL[0] | NOT_IN_ORIGINAL | "Startup" | 
GameTypes | AWPGameInfo | DynamicMainMenuURL[1] | NOT_IN_ORIGINAL | "AWStartup" | 
GameTypes | AWPGameInfo | DefaultPlayerClassName | NOT_IN_ORIGINAL | "GameTypes.AWPostalDude" | 
GameTypes | AWPGameInfo | PlayerControllerClassName | NOT_IN_ORIGINAL | "GameTypes.AWDudePlayer" | 
GameTypes | AWPGameInfo | ApocalypseTex | NOT_IN_ORIGINAL | "AW7Tex.Misc.ApocalypseNewspaper" | 
GameTypes | AWPGameInfo | ChameleonClass | NOT_IN_ORIGINAL | class'ChameleonPlus' | 
GameTypes | AWPGameInfo | HUDType | NOT_IN_ORIGINAL | "GameTypes.AWWrapHUD" | 
GameTypes | AWPGameInfo | StatsScreenClassName | NOT_IN_ORIGINAL | "GameTypes.AWPStatsScreen" | 
GameTypes | AWPGameInfo | GameStateClass | NOT_IN_ORIGINAL | class'AWGameState' | 
GameTypes | AWPGameInfo | MenuTitleTex | NOT_IN_ORIGINAL | "P2Misc.Logos.postal2underlined" | 
GameTypes | AWPGameInfo | GameName | NOT_IN_ORIGINAL | "POSTAL 2: A Week In Paradise" | 
GameTypes | AWPGameInfo | GameNameShort | NOT_IN_ORIGINAL | "A Week In Paradise" | 
GameTypes | AWPGameInfo | GameDescription | NOT_IN_ORIGINAL | "The smash-hit POSTAL 2 mod that combines the free-roam action of POSTAL 2 with the slicing and dicing of Apocalypse Weekend, stringing all seven days together into one massive game." | 
GameTypes | AWPostalDude | ExpectedHeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'MoreHeads.AW_Dude' | 
GameTypes | AWPostalDude | OldHeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'heads.AvgDude' | 
GameTypes | AWPostalDude | PreInjuryHeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Special.Dude_AW' | 
GameTypes | AWPostalDude | PostInjuryHeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Special.Dude_AW_Bandage' | 
GameTypes | AWPostalDude | HeadClass | NOT_IN_ORIGINAL | Class'AWDudeHead' | 
GameTypes | AWPostalDude | HeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Special.Dude_AW_Bandage' | 
GameTypes | AWPostalDude | HeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'MoreHeads.AW_Dude' | 
GameTypes | AWPostalDude | Color | NOT_IN_ORIGINAL | (R=0,G=0,B=0) | 
GameTypes | AWPostalDude | CombineOperation | NOT_IN_ORIGINAL | CO_Subtract | 
GameTypes | AWPostalDude | Material1 | NOT_IN_ORIGINAL | Texture'WeaponSkins.grenade3_timb' | 
GameTypes | AWPostalDude | Material2 | NOT_IN_ORIGINAL | ConstantColor'ConstantBlack' | 
GameTypes | AWPostalDude | Diffuse | NOT_IN_ORIGINAL | Combiner'BlackGrenade' | 
GameTypes | AWPostalDude | Specular | NOT_IN_ORIGINAL | TexEnvMap'AW7Tex.Cubes.CubeShineMap' | 
GameTypes | AWPostalDude | SpecularityMask | NOT_IN_ORIGINAL | TexEnvMap'AW7Tex.Cubes.CubeShineMap' | 
GameTypes | AWPostalDude | GrenadeSuicideEnhanced | NOT_IN_ORIGINAL | Texture'AW7Tex.Nuke.nuclear_grenade' | 
GameTypes | AWPostalDude | HandsClass | NOT_IN_ORIGINAL | "Inventory.HandsWeapon" | 
GameTypes | AWPostalDude | HandsClassNormal | NOT_IN_ORIGINAL | "Inventory.HandsWeapon" | 
GameTypes | AWPostalDude | LeftHandBirdClass | NOT_IN_ORIGINAL | class'Inventory.HandsWeaponLeft' | 
GameTypes | AWPostalDude | GUNBELT_INDEX | NOT_IN_ORIGINAL | 3 | 
GameTypes | AWPostalDude | ExpectedGunbeltMesh | NOT_IN_ORIGINAL | StaticMesh'Boltons_Package.Cops.Gunbelt_M_Avg' | 
GameTypes | AWPostalDude | InvisiblePistolTex | NOT_IN_ORIGINAL | Shader'AW7Tex.Weapons.InvisiblePistol' | 
GameTypes | AWPostalDude | VisiblePistolTex | NOT_IN_ORIGINAL | Texture'WeaponSkins.desert_eagle_timb' | 
GameTypes | AWPostalDude | MaxAllowedList[1] | NOT_IN_ORIGINAL | 3 | 
GameTypes | AWPostalDude | MaxAllowedList[2] | NOT_IN_ORIGINAL | 2 | 
GameTypes | AWPostalDude | MaxAllowedList[3] | NOT_IN_ORIGINAL | 2 | 
GameTypes | AWPostalDude | MaxAllowedList[4] | NOT_IN_ORIGINAL | 2 | 
GameTypes | AWPostalDude | MaxAllowedList[5] | NOT_IN_ORIGINAL | 2 | 
GameTypes | AWPostalDude | MaxAllowedList[6] | NOT_IN_ORIGINAL | 2 | 
GameTypes | AWPostalDude | MaxAllowedList[7] | NOT_IN_ORIGINAL | 1 | 
GameTypes | AWPostalDude | MaxAllowedList[8] | NOT_IN_ORIGINAL | 1 | 
GameTypes | AWPostalDude | MaxAllowedList[9] | NOT_IN_ORIGINAL | 2 | 
GameTypes | AWPostalDude | MaxAllowedList[10] | NOT_IN_ORIGINAL | 2 | 
GameTypes | AWTrigger | InitialState | VALUE_DIFF | CountTriggers | "CountTriggers"
GameTypes | AWWrapHUD | GaryHeadTex | NOT_IN_ORIGINAL | Texture'AW_Textures.Gary_Icon' | 
GameTypes | AchievementHUD | UnlockMsg | NOT_IN_ORIGINAL | "Achievement Unlocked!" | 
GameTypes | ChameleonPlus | FemLHMesh | NOT_IN_ORIGINAL | SkeletalMesh'Heads.FemLH' | 
GameTypes | ChameleonPlus | bUseExtendedBoltons | NOT_IN_ORIGINAL | true | 
GameTypes | ChameleonPlus | ColemansCrewSkin | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Colemans_Crew' | 
GameTypes | ChameleonPlus | VariantMesh[0] | NOT_IN_ORIGINAL | (OldMesh=SkeletalMesh'Characters.Avg_M_SS_Shorts',NewMesh=(SkeletalMesh'Characters.Avg_M_SS_Shorts_PB_D'),SwapRate=0.2) | 
GameTypes | ChameleonPlus | VariantMesh[1] | NOT_IN_ORIGINAL | (OldMesh=SkeletalMesh'Characters.Fem_SS_Shorts',NewMesh=(SkeletalMesh'Characters.Fem_SS_Shorts_02_D',SkeletalMesh'Characters.Fem_SS_Shorts_D'),SwapRate=0.2) | 
GameTypes | ChameleonPlus | VariantMesh[2] | NOT_IN_ORIGINAL | (OldMesh=SkeletalMesh'Characters.Fem_LS_Skirt',NewMesh=(SkeletalMesh'Characters.Fem_LS_Skirt_D'),SwapRate=0.2) | 
GameTypes | CreditsGameInfoP2 | GameName | NOT_IN_ORIGINAL | "Credits" | 
GameTypes | CreditsGameInfoP2 | GameNameshort | NOT_IN_ORIGINAL | "Credits" | 
GameTypes | CreditsGameInfoP2 | GameDescription | NOT_IN_ORIGINAL | "Credits" | 
GameTypes | CreditsGameInfoP2 | BlackBackground | NOT_IN_ORIGINAL | Texture'Nathans.Inventory.BlackBox64' | 
GameTypes | CreditsGameInfoP2 | bNeverDrawTime | NOT_IN_ORIGINAL | true | 
GameTypes | DudePlayer | MikeJHeadMesh | VALUE_DIFF | Mesh'Heads.AvgMale' | SkeletalMesh'heads.AvgMale'
GameTypes | DudePlayer | WeaponSelectorName | VALUE_DIFF | P2WeaponSelector | "P2WeaponSelector"
GameTypes | DudePlayer | InventorySelectorName | VALUE_DIFF | P2InventorySelector | "P2InventorySelector"
GameTypes | DudePlayer | ThirdPersonCameraOffset | VALUE_DIFF | (X=0,Y=25,Z=72) | (Y=25.000000,Z=72.000000)
GameTypes | EmptyGameInfo | Description | NOT_IN_ORIGINAL | "Blank Day" | 
GameTypes | EmptyGameInfo | LoadTex | NOT_IN_ORIGINAL | "p2misc_full.Load.loading-screen" | 
GameTypes | EmptyGameInfo | GameSpeed | NOT_IN_ORIGINAL | 1.000000 | 
GameTypes | EmptyGameInfo | MaxSpectators | NOT_IN_ORIGINAL | 2 | 
GameTypes | EmptyGameInfo | DefaultPlayerName | NOT_IN_ORIGINAL | "TheDude" | 
GameTypes | EmptyGameInfo | PlayerControllerClassName | NOT_IN_ORIGINAL | "GameTypes.DudePlayer" | 
GameTypes | EmptyGameInfo | StartFirstDayURL | NOT_IN_ORIGINAL | "suburbs-3" | 
GameTypes | EmptyGameInfo | StartNextDayURL | NOT_IN_ORIGINAL | "suburbs-3" | 
GameTypes | EmptyGameInfo | FinishedDayURL | NOT_IN_ORIGINAL | "homeatnight" | 
GameTypes | EmptyGameInfo | JailURL | NOT_IN_ORIGINAL | "police.fuk#cell" | 
GameTypes | EmptyGameInfo | GameStateClass | NOT_IN_ORIGINAL | Class'AWGameState' | 
GameTypes | EmptyGameInfo | ApocalypseTex | NOT_IN_ORIGINAL | "AW7Tex.Misc.ApocalypseNewspaper" | 
GameTypes | EmptyGameInfo | ChameleonClass | NOT_IN_ORIGINAL | class'ChameleonPlus' | 
GameTypes | EmptyGameInfo | DefaultPlayerClassName | NOT_IN_ORIGINAL | "GameTypes.AWPostalDude" | 
GameTypes | EmptyGameInfo | HUDType | NOT_IN_ORIGINAL | "GameTypes.AchievementHUD" | 
GameTypes | EmptyGameInfo | KissEmitterClass | NOT_IN_ORIGINAL | class'FX2.KissEmitter' | 
GameTypes | EmptyGameInfo | MenuTitleTex | NOT_IN_ORIGINAL | "P2Misc.Logos.postal2underlined" | 
GameTypes | EmptyGameInfo | GameName | NOT_IN_ORIGINAL | "Sandbox" | 
GameTypes | EmptyGameInfo | GameNameshort | NOT_IN_ORIGINAL | "Sandbox" | 
GameTypes | EmptyGameInfo | GameDescription | NOT_IN_ORIGINAL | "A bare-bones sandbox game mode. Useful for playing custom maps." | 
GameTypes | EmptyGameInfo | HolidaySpawnerClassName | NOT_IN_ORIGINAL | "Postal2Holidays.HolidaySpawner" | 
GameTypes | GameSinglePlayer | PickupTag | NOT_IN_ORIGINAL | "PillsPickup" | 
GameTypes | GameSinglePlayer | TriggerOnCompletionTag | NOT_IN_ORIGINAL | "ClinicErrand_Completed" | 
GameTypes | GameSinglePlayer | HateClass | NOT_IN_ORIGINAL | "ParcelWorkers" | 
GameTypes | GameSinglePlayer | HateDesTex | NOT_IN_ORIGINAL | "p2misc.map.Hate_Group5Name" | 
GameTypes | GameSinglePlayer | HatePicTex | NOT_IN_ORIGINAL | "p2misc.map.Hate_Group5Pic" | 
GameTypes | GameSinglePlayer | HateComment | NOT_IN_ORIGINAL | "DudeDialog.dude_map_hate5" | 
GameTypes | GameSinglePlayer | UniqueName | NOT_IN_ORIGINAL | "DAY_E" | 
GameTypes | GameSinglePlayer | NameTex | NOT_IN_ORIGINAL | "p2misc.map.GoToClinic_text" | 
GameTypes | GameSinglePlayer | LocationTex | NOT_IN_ORIGINAL | "p2misc.map.GoToClinic_here" | 
GameTypes | GameSinglePlayer | LocationX | NOT_IN_ORIGINAL | 471 | 
GameTypes | GameSinglePlayer | LocationY | NOT_IN_ORIGINAL | 405 | 
GameTypes | GameSinglePlayer | LocationCrossTex | NOT_IN_ORIGINAL | "p2misc.map.hint_cross_2" | 
GameTypes | GameSinglePlayer | LocationCrossX | NOT_IN_ORIGINAL | 537 | 
GameTypes | GameSinglePlayer | LocationCrossY | NOT_IN_ORIGINAL | 437 | 
GameTypes | GameSinglePlayer | DudeStartComment | NOT_IN_ORIGINAL | "DudeDialog.dude_map_exit5" | 
GameTypes | GameSinglePlayer | DudeWhereComment | NOT_IN_ORIGINAL | "DudeDialog.Dude_map_loc1" | 
GameTypes | GameSinglePlayer | DudeCompletedComment | NOT_IN_ORIGINAL | "DudeDialog.dude_map_next" | 
GameTypes | GameSinglePlayer | InvClassName | NOT_IN_ORIGINAL | "GiftInv" | 
GameTypes | GameSinglePlayer | GiveToMeTag | NOT_IN_ORIGINAL | "UncleDave" | 
GameTypes | GameSinglePlayer | DudeFoundComment | NOT_IN_ORIGINAL | "DudeDialog.Dude_map_loc5" | 
GameTypes | GameSinglePlayer | TalkToMeTag | NOT_IN_ORIGINAL | "Lucy" | 
GameTypes | GameSinglePlayer | KillMeTag | NOT_IN_ORIGINAL | "UncleDave" | 
GameTypes | GameSinglePlayer | PickupClassName | NOT_IN_ORIGINAL | "CitationPickup" | 
GameTypes | GameSinglePlayer | DropIntoHereTriggerTag | NOT_IN_ORIGINAL | "CitationDropOff" | 
GameTypes | GameSinglePlayer | UrineRecorderTag | NOT_IN_ORIGINAL | "DadsGrave" | 
GameTypes | GameSinglePlayer | UniqueTag | NOT_IN_ORIGINAL | "VoteScreen" | 
GameTypes | GameSinglePlayer | IgnoreTag | NOT_IN_ORIGINAL | "NapalmPickupTalk" | 
GameTypes | GameSinglePlayer | Description | NOT_IN_ORIGINAL | "Friday" | 
GameTypes | GameSinglePlayer | ExcludeDays[0] | NOT_IN_ORIGINAL | "DEMO" | 
GameTypes | GameSinglePlayer | MapTex | NOT_IN_ORIGINAL | "p2misc_full.map_day5" | 
GameTypes | GameSinglePlayer | NewsTex | NOT_IN_ORIGINAL | "p2misc_full.newspaper_day_5" | 
GameTypes | GameSinglePlayer | DudeNewsComment | NOT_IN_ORIGINAL | "DudeDialog.dude_news_friday" | 
GameTypes | GameSinglePlayer | LoadTex | NOT_IN_ORIGINAL | "p2misc_full.loading5" | 
GameTypes | GameSinglePlayer | GameSpeed | NOT_IN_ORIGINAL | 1.000000 | 
GameTypes | GameSinglePlayer | MaxSpectators | NOT_IN_ORIGINAL | 2 | 
GameTypes | GameSinglePlayer | DefaultPlayerName | NOT_IN_ORIGINAL | "TheDude" | 
GameTypes | GameSinglePlayer | PlayerControllerClassName | NOT_IN_ORIGINAL | "GameTypes.AWDudePlayer" | 
GameTypes | GameSinglePlayer | IntroURL | NOT_IN_ORIGINAL | "intro.fuk" | 
GameTypes | GameSinglePlayer | StartFirstDayURL | NOT_IN_ORIGINAL | "suburbs-3" | 
GameTypes | GameSinglePlayer | StartNextDayURL | NOT_IN_ORIGINAL | "suburbs-3" | 
GameTypes | GameSinglePlayer | FinishedDayURL | NOT_IN_ORIGINAL | "homeatnight" | 
GameTypes | GameSinglePlayer | JailURL | NOT_IN_ORIGINAL | "police.fuk#cell" | 
GameTypes | GameSinglePlayer | GameStateClass | NOT_IN_ORIGINAL | Class'AWGameState' | 
GameTypes | GameSinglePlayer | ApocalypseTex | NOT_IN_ORIGINAL | "AW7Tex.Misc.ApocalypseNewspaper" | 
GameTypes | GameSinglePlayer | ChameleonClass | NOT_IN_ORIGINAL | class'ChameleonPlus' | 
GameTypes | GameSinglePlayer | DefaultPlayerClassName | NOT_IN_ORIGINAL | "GameTypes.AWPostalDude" | 
GameTypes | GameSinglePlayer | HUDType | NOT_IN_ORIGINAL | "GameTypes.AWWrapHUD" | 
GameTypes | GameSinglePlayer | KissEmitterClass | NOT_IN_ORIGINAL | class'FX2.KissEmitter' | 
GameTypes | GameSinglePlayer | GameName | NOT_IN_ORIGINAL | "POSTAL 2" | 
GameTypes | GameSinglePlayer | GameNameshort | NOT_IN_ORIGINAL | "POSTAL 2" | 
GameTypes | GameSinglePlayer | GameDescription | NOT_IN_ORIGINAL | "The original POSTAL 2. Live a life in the week of 'The POSTAL Dude', a hapless everyman just trying to check off some chores." | 
GameTypes | GameSinglePlayer | HolidaySpawnerClassName | NOT_IN_ORIGINAL | "Postal2Holidays.HolidaySpawner" | 
GameTypes | GameSinglePlayer | MenuTitleTex | NOT_IN_ORIGINAL | "P2Misc.Logos.postal2underlined" | 
GameTypes | GameSinglePlayer | LoadoutDays[0] | NOT_IN_ORIGINAL | (Items=((Item=class'ShovelWeapon'),(Item=class'PistolWeapon',Amount=50),(Item=class'GrenadeWeapon',Amount=5),(Item=class'PizzaInv',Amount=5),(Item=class'CrackInv'),(Item=class'MachineGunWeapon',Amount=100),(Item=class'RadarInv',Amount=200),(Item=class'GasCanWeapon',Amount=50))) | 
GameTypes | GameSinglePlayer | LoadoutDays[1] | NOT_IN_ORIGINAL | (Items=((Item=class'ShovelWeapon'),(Item=class'PistolWeapon',Amount=100),(Item=class'GSelectWeapon',Amount=50,NonClassic=True),(Item=class'GrenadeWeapon',Amount=10),(Item=class'PizzaInv',Amount=10),(Item=class'CrackInv'),(Item=class'ShotgunWeapon',Amount=30),(Item=class'FastFoodInv',Amount=5),(Item=class'MachineGunWeapon',Amount=100),(Item=class'RadarInv',Amount=20),(Item=class'GasCanWeapon',Amount=100))) | 
GameTypes | GameSinglePlayer | LoadoutDays[2] | NOT_IN_ORIGINAL | (Items=((Item=class'ShovelWeapon'),(Item=class'PistolWeapon',Amount=150),(Item=class'GSelectWeapon',Amount=100,NonClassic=True),(Item=class'GrenadeWeapon',Amount=15),(Item=class'PizzaInv',Amount=10),(Item=class'CrackInv',Amount=2),(Item=class'ShotgunWeapon',Amount=60),(Item=class'FastFoodInv',Amount=5),(Item=class'SledgeWeapon'),(Item=class'MP5Weapon',Amount=30,NonClassic=True),(Item=class'MachineGunWeapon',Amount=100),(Item=class'KevlarInv'),(Item=class'CatnipInv'),(Item=class'RadarInv',Amount=200),(Item=class'GasCanWeapon',Amount=10))) | 
GameTypes | GameSinglePlayer | LoadoutDays[3] | NOT_IN_ORIGINAL | (Items=((Item=class'ShovelWeapon'),(Item=class'PistolWeapon',Amount=200),(Item=class'GSelectWeapon',Amount=150,NonClassic=True),(Item=class'GrenadeWeapon',Amount=20),(Item=class'PizzaInv',Amount=10),(Item=class'CrackInv',Amount=3),(Item=class'ShotgunWeapon',Amount=90),(Item=class'FastFoodInv',Amount=10),(Item=class'SledgeWeapon'),(Item=class'MP5Weapon',Amount=50,NonClassic=True),(Item=class'MachineGunWeapon',Amount=150),(Item=class'KevlarInv'),(Item=class'CatnipInv'),(Item=class'RadarInv',Amount=200),(Item=class'LauncherWeapon',Amount=100),(Item=class'MacheteWeapon'),(Item=class'GasCanWeapon',Amount=10))) | 
GameTypes | GameSinglePlayer | LoadoutDays[4] | NOT_IN_ORIGINAL | (Items=((Item=class'ShovelWeapon'),(Item=class'PistolWeapon',Amount=250),(Item=class'GSelectWeapon',Amount=200,NonClassic=True),(Item=class'GrenadeWeapon',Amount=25),(Item=class'PizzaInv',Amount=10),(Item=class'CrackInv',Amount=3),(Item=class'ShotgunWeapon',Amount=120),(Item=class'FastFoodInv',Amount=10),(Item=class'SledgeWeapon'),(Item=class'MP5Weapon',Amount=80,NonClassic=True),(Item=class'MachineGunWeapon',Amount=200),(Item=class'BodyArmorInv'),(Item=class'CatnipInv',Amount=2),(Item=class'RadarInv',Amount=200),(Item=class'LauncherWeapon',Amount=100),(Item=class'MacheteWeapon'),(Item=class'ChainsawWeapon',Amount=150),(Item=class'GasCanWeapon',Amount=100))) | 
GameTypes | GameSinglePlayer | LoadoutDays[5] | NOT_IN_ORIGINAL | (Items=((Item=class'ShovelWeapon'),(Item=class'PistolWeapon',Amount=250),(Item=class'GSelectWeapon',Amount=200,NonClassic=True),(Item=class'GrenadeWeapon',Amount=25),(Item=class'PizzaInv',Amount=10),(Item=class'CrackInv',Amount=3),(Item=class'ShotgunWeapon',Amount=120),(Item=class'FastFoodInv',Amount=10),(Item=class'SledgeWeapon'),(Item=class'MP5Weapon',Amount=100,NonClassic=True),(Item=class'MachineGunWeapon',Amount=200),(Item=class'BodyArmorInv'),(Item=class'CatnipInv',Amount=2),(Item=class'RadarInv',Amount=200),(Item=class'LauncherWeapon',Amount=100),(Item=class'MacheteWeapon'),(Item=class'ChainsawWeapon',Amount=150),(Item=class'GasCanWeapon',Amount=100))) | 
GameTypes | GameSinglePlayer | LoadoutDays[6] | NOT_IN_ORIGINAL | (Items=((Item=class'ShovelWeapon'),(Item=class'PistolWeapon',Amount=250),(Item=class'GSelectWeapon',Amount=200,NonClassic=True),(Item=class'GrenadeWeapon',Amount=25),(Item=class'PizzaInv',Amount=10),(Item=class'CrackInv',Amount=3),(Item=class'ShotgunWeapon',Amount=120),(Item=class'FastFoodInv',Amount=10),(Item=class'SledgeWeapon'),(Item=class'MP5Weapon',Amount=200,NonClassic=True),(Item=class'MachineGunWeapon',Amount=200),(Item=class'BodyArmorInv'),(Item=class'CatnipInv',Amount=3),(Item=class'RadarInv',Amount=200),(Item=class'LauncherWeapon',Amount=100),(Item=class'MacheteWeapon'),(Item=class'ChainsawWeapon',Amount=150),(Item=class'GasCanWeapon',Amount=100),(Item=class'SawnOffWeapon',Amount=1))) | 
GameTypes | GameSinglePlayerDemo | TriggerOnCompletionTag | NOT_IN_ORIGINAL | "MilkErrand_Completed" | 
GameTypes | GameSinglePlayerDemo | PickupTag | NOT_IN_ORIGINAL | "MilkPickup" | 
GameTypes | GameSinglePlayerDemo | UniqueName | NOT_IN_ORIGINAL | "DEMO" | 
GameTypes | GameSinglePlayerDemo | NameTex | NOT_IN_ORIGINAL | "p2misc.map.GetMilk_text" | 
GameTypes | GameSinglePlayerDemo | LocationTex | NOT_IN_ORIGINAL | "p2misc.map.GetMilk_here" | 
GameTypes | GameSinglePlayerDemo | LocationX | NOT_IN_ORIGINAL | 728 | 
GameTypes | GameSinglePlayerDemo | LocationY | NOT_IN_ORIGINAL | 428 | 
GameTypes | GameSinglePlayerDemo | LocationCrossTex | NOT_IN_ORIGINAL | "p2misc.map.hint_cross_3" | 
GameTypes | GameSinglePlayerDemo | LocationCrossX | NOT_IN_ORIGINAL | 730 | 
GameTypes | GameSinglePlayerDemo | LocationCrossY | NOT_IN_ORIGINAL | 458 | 
GameTypes | GameSinglePlayerDemo | DudeStartComment | NOT_IN_ORIGINAL | "DudeDialog.dude_map_exit1" | 
GameTypes | GameSinglePlayerDemo | DudeWhereComment | NOT_IN_ORIGINAL | "DudeDialog.Dude_map_loc4" | 
GameTypes | GameSinglePlayerDemo | DudeFoundComment | NOT_IN_ORIGINAL | "DudeDialog.Dude_map_found1" | 
GameTypes | GameSinglePlayerDemo | DudeCompletedComment | NOT_IN_ORIGINAL | "DudeDialog.dude_map_tooeasy" | 
GameTypes | GameSinglePlayerDemo | Description | NOT_IN_ORIGINAL | "Demoday" | 
GameTypes | GameSinglePlayerDemo | ExcludeDays[0] | NOT_IN_ORIGINAL | "DAY_A" | 
GameTypes | GameSinglePlayerDemo | ExcludeDays[1] | NOT_IN_ORIGINAL | "DAY_B" | 
GameTypes | GameSinglePlayerDemo | ExcludeDays[2] | NOT_IN_ORIGINAL | "DAY_C" | 
GameTypes | GameSinglePlayerDemo | ExcludeDays[3] | NOT_IN_ORIGINAL | "DAY_D" | 
GameTypes | GameSinglePlayerDemo | ExcludeDays[4] | NOT_IN_ORIGINAL | "DAY_E" | 
GameTypes | GameSinglePlayerDemo | MapTex | NOT_IN_ORIGINAL | "p2misc.Map.map_demo" | 
GameTypes | GameSinglePlayerDemo | NewsTex | NOT_IN_ORIGINAL | "p2misc.newspaper_day_1" | 
GameTypes | GameSinglePlayerDemo | DudeNewsComment | NOT_IN_ORIGINAL | "DudeDialog.dude_news_monday" | 
GameTypes | GameSinglePlayerDemo | LoadTex | NOT_IN_ORIGINAL | "p2misc.load.loading1_demo" | 
GameTypes | GameSinglePlayerDemo | GameSpeed | NOT_IN_ORIGINAL | 1.000000 | 
GameTypes | GameSinglePlayerDemo | MaxSpectators | NOT_IN_ORIGINAL | 2 | 
GameTypes | GameSinglePlayerDemo | DefaultPlayerName | NOT_IN_ORIGINAL | "TheDude" | 
GameTypes | GameSinglePlayerDemo | GameName | NOT_IN_ORIGINAL | "Postal2 Single Player" | 
GameTypes | GameSinglePlayerDemo | PlayerControllerClassName | NOT_IN_ORIGINAL | "GameTypes.DudePlayer" | 
GameTypes | GameSinglePlayerDemo | IntroURL | NOT_IN_ORIGINAL | "Intro.fuk" | 
GameTypes | GameSinglePlayerDemo | StartFirstDayURL | NOT_IN_ORIGINAL | "Suburbs-demo.fuk" | 
GameTypes | GameSinglePlayerDemo | StartNextDayURL | NOT_IN_ORIGINAL | "Suburbs-demo.fuk" | 
GameTypes | GameSinglePlayerDemo | FinishedDayURL | NOT_IN_ORIGINAL | "HomeAtNight.fuk" | 
GameTypes | GameSinglePlayerDemo | JailURL | NOT_IN_ORIGINAL | "Police.fuk#cell" | 
GameTypes | GameSinglePlayerDemo | bIsDemo | NOT_IN_ORIGINAL | true | 
GameTypes | GameSinglePlayerDemo | RunningStateName | NOT_IN_ORIGINAL | "RunningDemo" | 
GameTypes | GameSinglePlayerDemo | YouHaveMessage | NOT_IN_ORIGINAL | "You have " | 
GameTypes | GameSinglePlayerDemo | MinuteMessage | NOT_IN_ORIGINAL | " minute remaining in the demo." | 
GameTypes | GameSinglePlayerDemo | MinutesMessage | NOT_IN_ORIGINAL | " minutes remaining in the demo." | 
GameTypes | GameSinglePlayerDemo | SecondsMessage | NOT_IN_ORIGINAL | " seconds remaining in the demo." | 
GameTypes | P2AchievementManager | HiddenAchievementString | NOT_IN_ORIGINAL | "????????????????????" | 
GameTypes | P2AchievementManager | bDisplayAchievements | NOT_IN_ORIGINAL | True | 
GameTypes | P2CheatManager | Alpha | NOT_IN_ORIGINAL | 1.00 | 
GameTypes | P2CheatManager | BlurAlpha | NOT_IN_ORIGINAL | 120 | 
GameTypes | P2CheatManager | BulletEffect | VALUE_DIFF | MotionBlur'MotionBlur0' | MotionBlur'GameTypes.MotionBlur0'
GameTypes | P2CheatManager | EarthGravity | VALUE_DIFF | (Z=-1500) | (Z=-1500.000000)
GameTypes | P2CheatManager | MoonGravity | VALUE_DIFF | (Z=-250) | (Z=-250.000000)
GameTypes | P2InventorySelector | MenuDrawInfo | VALUE_DIFF | (Pos=(X=0.15,Y=0.2),Scale=(X=0.7,Y=0.6)) | (pos=(X=199729971200.000000,Y=0.000000,Z=107375088.000000),Scale=(X=0.000000,Y=0.000497,Z=0.000000))
GameTypes | P2InventorySelector | InvDescDrawInfo | VALUE_DIFF | (Pos=(X=0.15,Y=0.85),Scale=(X=0.7,Y=0.05) | (pos=(X=199729971200.000000,Y=0.000000,Z=5404407814422528.000000),Scale=(X=0.000000,Y=0.000497,Z=0.000000))
GameTypes | P2InventorySelector | InvCountDrawInfo | VALUE_DIFF | (Pos=(X=0.95,Y=0.95)) | (pos=(X=199729971200.000000,Y=14197626034480024642378505650176.000000,Z=14197700987880840749387337433088.000000),Scale=(X=0.000000,Y=0.000000,Z=0.000000))
GameTypes | P2InventorySelector | SelectedColor | VALUE_DIFF | (R=255,G=255,B=255,A=20) | (B=255,G=255,R=255,A=20)
GameTypes | P2InventorySelector | BackgroundColor | VALUE_DIFF | (R=255,G=255,B=255,A=175) | (B=255,G=255,R=255,A=175)
GameTypes | P2InventorySelector | BorderColor | VALUE_DIFF | (R=180,G=10,B=10,A=175) | (B=10,G=10,R=180,A=175)
GameTypes | P2InventorySelector | UnlockedArrowColor | VALUE_DIFF | (R=180,G=10,B=10,A=175) | (B=10,G=10,R=180,A=175)
GameTypes | P2InventorySelector | LockedArrowColor | VALUE_DIFF | (R=180,G=10,B=10,A=64) | (B=10,G=10,R=180,A=64)
GameTypes | P2WeaponSelector | NormalGroupElementColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
GameTypes | P2WeaponSelector | SelectedGroupElementColor | VALUE_DIFF | (B=0,G=0,R=0,A=140) | (A=140)
GameTypes | P2WeaponSelector | NormalWeaponElementColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
GameTypes | P2WeaponSelector | SelectedWeaponElementColor | VALUE_DIFF | (B=0,G=0,R=0,A=105) | (A=105)
GameTypes | P2WeaponSelector | NoAmmoWeaponColor | VALUE_DIFF | (R=160,G=0,B=0,A=63) | (R=160,A=63)
GameTypes | P2WeaponSelector | AmmoBarColor | VALUE_DIFF | (B=0,G=130,R=0,A=225) | (G=130,A=225)
GameTypes | P2WeaponSelector | GroupCellColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
GameTypes | P2WeaponSelector | SelectorType | NOT_IN_ORIGINAL | STYPE_Normal | 
GameTypes | P2WeaponSelector | GroupBarPos | VALUE_DIFF | (X=0.5,Y=0.9) | (X=0.000000,Y=14431551971649635773054976.000000,W=271702417720841156427776.000000,H=8813111410688.000000)
GameTypes | P2WeaponSelector | GroupCellScale | VALUE_DIFF | (X=0.25,Y=0.5) | (X=0.250000,Y=0.500000)
GameTypes | P2WeaponSelector | CarouselPos | VALUE_DIFF | (X=0.5,Y=1.1) | (X=0.500000,Y=1.100000)
GameTypes | TriggerCounter | InitialState | VALUE_DIFF | CountTriggers | "CountTriggers"
Inventory | BatonAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | BatonWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Baton' | SkeletalMesh'FP_Weapons.FP_Dude_Baton'
Inventory | BatonWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_Baton' | SkeletalMesh'MP_Weapons.MP_LS_Baton'
Inventory | BatonWeapon | PlayerViewOffset | VALUE_DIFF | (X=1.0000,Y=0.000000,Z=-18.0000) | (X=1.000000,Z=-18.000000)
Inventory | BatonWeapon | FireOffset | VALUE_DIFF | (X=2.000000,Y=0.00000,Z=-1.00000) | (X=2.000000,Z=-1.000000)
Inventory | BatonWeapon | ShakeOffsetMag | VALUE_DIFF | (X=0,Y=6,Z=0) | (Y=6.000000)
Inventory | BatonWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
Inventory | BatonWeapon | ShakeOffsetTime | VALUE_DIFF | 3.0 | 2.000000
Inventory | BatonWeapon | ShakeRotMag | VALUE_DIFF | (X=30.0,Y=250.0,Z=30.0) | (X=30.000000,Y=250.000000,Z=30.000000)
Inventory | BatonWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Inventory | BatonWeaponSS | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_SS_Baton' | SkeletalMesh'MP_Weapons.MP_SS_Baton'
Inventory | BouncyProjectile | Acceleration | VALUE_DIFF | (Z=-1000) | (Z=-1000.000000)
Inventory | BoxLauncherPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Max=100) | (Min=0.000000,Max=0.000000)
Inventory | BoxLauncherWeapon | Color | NOT_IN_ORIGINAL | (A=255,B=255,R=0,G=0) | 
Inventory | BoxLauncherWeapon | CurrentColor | VALUE_DIFF | ConstantColor'BoxColor' | ConstantColor'Inventory.BoxColor'
Inventory | CatRocket | Acceleration | VALUE_DIFF | (Z=-300) | (Z=-300.000000)
Inventory | CatnipInv | SmokeColor | VALUE_DIFF | (X=0,Y=255,Z=0) | (Y=255.000000)
Inventory | ClipboardAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | ClipboardAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | ClipboardWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Clipboard' | SkeletalMesh'FP_Weapons.FP_Dude_Clipboard'
Inventory | ClipboardWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_Clipboard' | SkeletalMesh'MP_Weapons.MP_LS_Clipboard'
Inventory | ClipboardWeapon | ShakeOffsetMag | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | ClipboardWeapon | ShakeOffsetRate | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | ClipboardWeapon | ShakeOffsetTime | VALUE_DIFF | 0 | 2.000000
Inventory | ClipboardWeapon | ShakeRotMag | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | ClipboardWeapon | ShakeRotRate | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | ClipboardWeapon | ThirdPersonRelativeLocation | VALUE_DIFF | (X=6,Z=5) | (X=6.000000,Z=5.000000)
Inventory | ClipboardWeapon | PlayerViewOffset | VALUE_DIFF | (X=2,Y=0,Z=-8) | (X=2.000000,Z=-8.000000)
Inventory | CopClothesInv | xBoltons[0] | VALUE_DIFF | (bone="",StaticMesh=None) | (Mesh=ObjectProperty'Inventory.CatnipPickup.CatnipPuff',StaticMesh=ObjectProperty'Inventory.RifleProjectile.Moving.ProcessTraceHit.Other',Skin=StructProperty'Inventory.MolotovProjectile.GenExplosion.HitNormal',bCanDrop=True,bInActive=True,bAttachToHead=True,DrawScale=0.000000,part=Texture'Boltons_Tex.CopHat_Black_M')
Inventory | CopClothesInv | xBoltons[1] | VALUE_DIFF | (Bone="NODE_Parent",StaticMesh=StaticMesh'Boltons_Package.Cops.CopHat_M_Avg',Skin=Texture'Boltons_Tex.CopHat_Black_M',bCanDrop=false,bAttachToHead=true) | (Bone="bAttachToHead",Mesh=Class'Postal2Game.P2Pawn',Skin=ObjectProperty'Inventory.CatnipPickup.CatnipPuff',bCanDrop=True,bInActive=True,bAttachToHead=True,DrawScale=0.000000)
Inventory | CopClothesInv | xBoltons[2] | VALUE_DIFF | (Bone="cop_badge",StaticMesh=StaticMesh'boltons.cop_badge',bCanDrop=false) | (Bone="Bone",Mesh=ObjectProperty'Inventory.RifleProjectile.Moving.ProcessTraceHit.Other',StaticMesh=FloatProperty'Inventory.FootWeapon.DoHit.Accuracy',Skin=ObjectProperty'Inventory.DualCatableWeapon.Cat',bCanDrop=True,bInActive=True,bAttachToHead=True,DrawScale=2520080650862592.000000,part=ObjectProperty'Inventory.RadarInv.FindPlayersEtc.mpp')
Inventory | CopClothesInv | xBoltons[3] | VALUE_DIFF | (bone="MALE01 spine",StaticMesh=StaticMesh'Boltons_Package.Cops.Gunbelt_M_Avg',bCanDrop=false) | (Bone="System")
Inventory | CowHeadAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | CowHeadAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | CowHeadPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=1,Max=1) | (Min=0.000000,Max=0.000000)
Inventory | CowHeadProjectile | Acceleration | VALUE_DIFF | (Z=-1500) | (Z=-1500.000000)
Inventory | CowHeadWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Cowhead' | SkeletalMesh'FP_Weapons.FP_Dude_CowHead'
Inventory | CowHeadWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_Cowhead' | SkeletalMesh'MP_Weapons.MP_LS_Cowhead'
Inventory | CowHeadWeapon | FireOffset | VALUE_DIFF | (X=20.0000,Y=0.0000,Z=-10.0000) | (X=20.000000,Z=-10.000000)
Inventory | CowHeadWeapon | ShakeOffsetMag | VALUE_DIFF | (X=20.0,Y=3.0,Z=3.0) | (X=20.000000,Y=3.000000,Z=3.000000)
Inventory | CowHeadWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
Inventory | CowHeadWeapon | ShakeOffsetTime | VALUE_DIFF | 2.5 | 2.000000
Inventory | CowHeadWeapon | ShakeRotMag | VALUE_DIFF | (X=400.0,Y=50.0,Z=200.0) | (X=400.000000,Y=50.000000,Z=200.000000)
Inventory | CowHeadWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Inventory | CowHeadWeaponSS | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_SS_Cowhead' | SkeletalMesh'MP_Weapons.MP_SS_Cowhead'
Inventory | CrackInv | SmokeColor | VALUE_DIFF | (X=255,Y=255,Z=255) | (X=255.000000,Y=255.000000,Z=255.000000)
Inventory | DualGrenadeWeapon | PlayerViewOffset | VALUE_DIFF | (X=1.0000,Y=0.000000,Z=-15.0000) | (X=1.000000,Z=-15.000000)
Inventory | DualGrenadeWeapon | FireOffset | VALUE_DIFF | (X=35.0000,Y=20.000000,Z=18.00000) | (X=35.000000,Y=20.000000,Z=18.000000)
Inventory | DualGrenadeWeapon | AltFireOffset | VALUE_DIFF | (X=35.0000,Y=18.0000,Z=-18.0000) | (X=35.000000,Y=18.000000,Z=-18.000000)
Inventory | DualGrenadeWeapon | ShakeOffsetMag | VALUE_DIFF | (X=1.0,Y=1.0,Z=1.0) | (X=1.000000,Y=1.000000,Z=1.000000)
Inventory | DualGrenadeWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
Inventory | DualGrenadeWeapon | ShakeRotMag | VALUE_DIFF | (X=50.0,Y=50.0,Z=50.0) | (X=50.000000,Y=50.000000,Z=50.000000)
Inventory | DualGrenadeWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Inventory | FistsAttachment | DrawType | NOT_IN_ORIGINAL | DT_None | 
Inventory | FistsWeapon | PlayerViewOffset | VALUE_DIFF | (X=4.5,Y=0.000,Z=-7.5) | (X=4.500000,Z=-7.500000)
Inventory | FistsWeapon | FireOffset | VALUE_DIFF | (X=2.000000,Y=0.00000,Z=-1.00000) | (X=2.000000,Z=-1.000000)
Inventory | FistsWeapon | ShakeOffsetMag | VALUE_DIFF | (X=0,Y=6,Z=0) | (Y=6.000000)
Inventory | FistsWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
Inventory | FistsWeapon | ShakeOffsetTime | VALUE_DIFF | 3.0 | 2.000000
Inventory | FistsWeapon | ShakeRotMag | VALUE_DIFF | (X=30.0,Y=250.0,Z=30.0) | (X=30.000000,Y=250.000000,Z=30.000000)
Inventory | FistsWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Inventory | FlavinMesh | RelativeLocation | VALUE_DIFF | (Y=10) | (Y=10.000000)
Inventory | FootWeapon | Mesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Foot' | SkeletalMesh'FP_Weapons.FP_Dude_Foot'
Inventory | FootWeapon | FireOffset | VALUE_DIFF | (X=2.000000,Y=0.00000,Z=-1.00000) | (X=2.000000,Z=-1.000000)
Inventory | FootWeapon | ShakeOffsetMag | VALUE_DIFF | (X=3.0,Y=3.0,Z=3.0) | (X=3.000000,Y=3.000000,Z=3.000000)
Inventory | FootWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
Inventory | FootWeapon | ShakeOffsetTime | VALUE_DIFF | 3.0 | 2.000000
Inventory | FootWeapon | ShakeRotMag | VALUE_DIFF | (X=250.0,Y=50.0,Z=50.0) | (X=250.000000,Y=50.000000,Z=50.000000)
Inventory | FootWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Inventory | GasCanAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | GasCanPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=5,Max=10) | (Min=0.000000,Max=0.000000)
Inventory | GasCanPickup | Rotation | VALUE_DIFF | (Pitch=48000)) | (Pitch=48000)
Inventory | GasCanWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_GasCan' | SkeletalMesh'FP_Weapons.FP_Dude_GasCan'
Inventory | GasCanWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_GasCan' | SkeletalMesh'MP_Weapons.MP_LS_GasCan'
Inventory | GasCanWeapon | PlayerViewOffset | VALUE_DIFF | (X=4.0000,Y=0.000000,Z=-6.0000) | (X=4.000000,Z=-6.000000)
Inventory | GasCanWeapon | FireOffset | VALUE_DIFF | (X=40.0000,Y=10.000000,Z=-1.00000) | (X=40.000000,Y=10.000000,Z=-1.000000)
Inventory | GasCanWeapon | FireRotator | VALUE_DIFF | (Pitch=0,Yaw=-1500,Roll=0) | (Yaw=-1500)
Inventory | GasCanWeapon | ShakeOffsetMag | VALUE_DIFF | (X=1.0,Y=1.0,Z=1.0) | (X=1.000000,Y=1.000000,Z=1.000000)
Inventory | GasCanWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
Inventory | GasCanWeapon | ShakeRotMag | VALUE_DIFF | (X=50.0,Y=50.0,Z=50.0) | (X=50.000000,Y=50.000000,Z=50.000000)
Inventory | GasCanWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Inventory | GimpClothesInv | BodyMesh | VALUE_DIFF | Mesh'Characters.Avg_Gimp' | SkeletalMesh'Characters.Avg_Gimp'
Inventory | GrenadeAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | GrenadeAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | GrenadePickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=1,Max=1) | (Min=0.000000,Max=0.000000)
Inventory | GrenadeProjectile | Acceleration | VALUE_DIFF | (Z=-1000) | (Z=-1000.000000)
Inventory | GrenadeWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Grenade' | SkeletalMesh'FP_Weapons.FP_Dude_Grenade'
Inventory | GrenadeWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_Grenade' | SkeletalMesh'MP_Weapons.MP_LS_Grenade'
Inventory | GrenadeWeapon | PlayerViewOffset | VALUE_DIFF | (X=1.0000,Y=0.000000,Z=-12.0000) | (X=1.000000,Z=-12.000000)
Inventory | GrenadeWeapon | FireOffset | VALUE_DIFF | (X=35.0000,Y=20.000000,Z=18.00000) | (X=35.000000,Y=20.000000,Z=18.000000)
Inventory | GrenadeWeapon | AltFireOffset | VALUE_DIFF | (X=35.0000,Y=18.0000,Z=-18.0000) | (X=35.000000,Y=18.000000,Z=-18.000000)
Inventory | GrenadeWeapon | ShakeOffsetMag | VALUE_DIFF | (X=1.0,Y=1.0,Z=1.0) | (X=1.000000,Y=1.000000,Z=1.000000)
Inventory | GrenadeWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
Inventory | GrenadeWeapon | ShakeRotMag | VALUE_DIFF | (X=50.0,Y=50.0,Z=50.0) | (X=50.000000,Y=50.000000,Z=50.000000)
Inventory | GrenadeWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Inventory | GrenadeWeaponSS | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_SS_Grenade' | SkeletalMesh'MP_Weapons.MP_SS_Grenade'
Inventory | HandCuffsAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | HandCuffsAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | HandCuffsWeapon | Mesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Nothing' | SkeletalMesh'FP_Weapons.FP_Dude_Nothing'
Inventory | HandsAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | HandsAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | HandsWeapon | ShakeOffsetMag | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | HandsWeapon | ShakeOffsetRate | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | HandsWeapon | ShakeOffsetTime | VALUE_DIFF | 0 | 2.000000
Inventory | HandsWeapon | ShakeRotMag | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | HandsWeapon | ShakeRotRate | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | HandsWeaponLeft | DrawScale3D | VALUE_DIFF | (X=-1,Y=1,Z=1) | (X=-1.000000,Y=1.000000,Z=1.000000)
Inventory | HandsWeaponSS | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_SS_Nothing' | SkeletalMesh'MP_Weapons.MP_SS_Nothing'
Inventory | KevlarMesh | RelativeLocation | VALUE_DIFF | (X=-9.500000,Y=-0.2000,Z=0.600) | (X=-9.500000,Y=-0.200000,Z=0.600000)
Inventory | KevlarMesh | DrawScale3D | VALUE_DIFF | (X=1.1,Y=1.2,Z=1.1) | (X=1.100000,Y=1.200000,Z=1.100000)
Inventory | LauncherAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | LauncherAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | LauncherPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=10,Max=100) | (Min=0.000000,Max=0.000000)
Inventory | LauncherProjectile | Acceleration | VALUE_DIFF | (Z=-1000) | (Z=-1000.000000)
Inventory | LauncherSeekingProjectile | TargetRadius | VALUE_DIFF | 2000 | 4096.000000
Inventory | LauncherSeekingProjectile | BounceMax | VALUE_DIFF | 1000 | 232
Inventory | LauncherSeekingProjectile | BumpReadjustFreq | VALUE_DIFF | 0.4 | 0.300000
Inventory | LauncherSeekingProjectile | SeekingAccelerationMag | VALUE_DIFF | 300 | 100.000000
Inventory | LauncherSeekingProjectile | ReadjustSpeed | VALUE_DIFF | 0.15 | 0.200000
Inventory | LauncherSeekingProjectileTrad | BounceMax | VALUE_DIFF | 1000 | 232
Inventory | LauncherWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Launcher' | SkeletalMesh'FP_Weapons.FP_Dude_Launcher'
Inventory | LauncherWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_Launcher' | SkeletalMesh'MP_Weapons.MP_LS_Launcher'
Inventory | LauncherWeapon | PlayerViewOffset | VALUE_DIFF | (X=2.0000,Y=0.000000,Z=-15.0000) | (X=2.000000,Z=-15.000000)
Inventory | LauncherWeapon | FireOffset | VALUE_DIFF | (X=60.0000,Y=35.000000,Z=0.00000) | (X=60.000000,Y=35.000000)
Inventory | LauncherWeapon | ShakeOffsetMag | VALUE_DIFF | (X=1.0,Y=1.0,Z=1.0) | (X=1.000000,Y=1.000000,Z=1.000000)
Inventory | LauncherWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
Inventory | LauncherWeapon | ShakeRotMag | VALUE_DIFF | (X=700.0,Y=50.0,Z=50.0) | (X=700.000000,Y=50.000000,Z=50.000000)
Inventory | LauncherWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Inventory | LauncherWeapon | MFRelativeLocation | VALUE_DIFF | (X=-8,Y=5,Z=37) | (X=-8.000000,Y=5.000000,Z=37.000000)
Inventory | LauncherWeapon | CatRelativeLocation | VALUE_DIFF | (X=1.0,Y=-5.0,Z=85.0) | (X=1.000000,Y=-5.000000,Z=85.000000)
Inventory | LauncherWeapon | CatRelativeRotation | VALUE_DIFF | (Yaw=0,Pitch=16384,Roll=-16384) | (Pitch=16384,Roll=-16384)
Inventory | LauncherWeaponSS | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_SS_Launcher' | SkeletalMesh'MP_Weapons.MP_SS_Launcher'
Inventory | MachineGunPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=10,Max=25) | (Min=0.000000,Max=0.000000)
Inventory | MachineGunWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Machinegun' | SkeletalMesh'FP_Weapons.FP_Dude_Machinegun'
Inventory | MachineGunWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_Machinegun' | SkeletalMesh'MP_Weapons.MP_LS_Machinegun'
Inventory | MachineGunWeapon | OldCatMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_MachinegunCat' | SkeletalMesh'FP_Weapons.FP_Dude_MachinegunCat'
Inventory | MachineGunWeapon | CatMesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_MachinegunCat' | SkeletalMesh'MP_Weapons.MP_LS_MachinegunCat'
Inventory | MachineGunWeapon | PlayerViewOffset | VALUE_DIFF | (X=1.0000,Y=0.300000,Z=-10.3000) | (X=1.000000,Y=0.300000,Z=-10.300000)
Inventory | MachineGunWeapon | MFScale[0] | VALUE_DIFF | (Min=1.6,Max=1.6) | (Min=-107552896.000000,Max=0.000000)
Inventory | MachineGunWeapon | MFSizeRange[0] | VALUE_DIFF | (Min=20,Max=25) | (Min=0.000000,Max=0.000000)
Inventory | MachineGunWeapon | MFLifetime[0] | VALUE_DIFF | (Min=0.05,Max=0.05) | (Min=-107552896.000000,Max=0.000000)
Inventory | MachineGunWeapon | MFSpinRan[0] | VALUE_DIFF | (Min=-0.05,Max=0.05) | (Min=-107552896.000000,Max=0.000000)
Inventory | MachineGunWeapon | MFSpinsPerSec[0] | VALUE_DIFF | (Max=1) | (Min=0.000000,Max=8.015503)
Inventory | MachineGunWeapon | MFRelativeLocation | VALUE_DIFF | (X=0,Y=0,Z=98) | (Z=98.000000)
Inventory | MachineGunWeaponSS | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_SS_Machinegun' | SkeletalMesh'MP_Weapons.MP_SS_Machinegun'
Inventory | MachinegunAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | MachinegunAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | MachinegunAttachment | MuzzleRotationOffset | NOT_IN_ORIGINAL | (Pitch=0,Yaw=0,Roll=0) | 
Inventory | MatchesAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | MatchesWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_MatchBox' | SkeletalMesh'FP_Weapons.FP_Dude_MatchBox'
Inventory | MatchesWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_MatchBox' | SkeletalMesh'MP_Weapons.MP_LS_Matchbox'
Inventory | MatchesWeapon | FireOffset | VALUE_DIFF | (X=40.0000,Y=5.000000,Z=-10.00000) | (X=40.000000,Y=5.000000,Z=-10.000000)
Inventory | MatchesWeapon | ShakeOffsetMag | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | MatchesWeapon | ShakeOffsetRate | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | MatchesWeapon | ShakeOffsetTime | VALUE_DIFF | 0 | 2.000000
Inventory | MatchesWeapon | ShakeRotMag | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | MatchesWeapon | ShakeRotRate | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | MolotovAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | MolotovAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | MolotovPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=1,Max=1) | (Min=0.000000,Max=0.000000)
Inventory | MolotovProjectile | Acceleration | VALUE_DIFF | (Z=-1000) | (Z=-1000.000000)
Inventory | MolotovWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Molotov' | SkeletalMesh'FP_Weapons.FP_Dude_Molotov'
Inventory | MolotovWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_Molotov' | SkeletalMesh'MP_Weapons.MP_LS_Molotov'
Inventory | MolotovWeaponSS | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_SS_Molotov' | SkeletalMesh'MP_Weapons.MP_SS_Molotov'
Inventory | MrDKNade | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Inventory | MrDKNadeExplosion | UseColorScale | NOT_IN_ORIGINAL | True | 
Inventory | MrDKNadeExplosion | MaxParticles | NOT_IN_ORIGINAL | 20 | 
Inventory | MrDKNadeExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
Inventory | MrDKNadeExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
Inventory | MrDKNadeExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=2.000000)) | 
Inventory | MrDKNadeExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
Inventory | MrDKNadeExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
Inventory | MrDKNadeExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=35.000000)) | 
Inventory | MrDKNadeExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 300.000000 | 
Inventory | MrDKNadeExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
Inventory | MrDKNadeExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodchunks1' | Texture'Engine.S_Emitter'
Inventory | MrDKNadeExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Inventory | MrDKNadeExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
Inventory | MrDKNadeExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
Inventory | MrDKNadeExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
Inventory | MrDKNadeExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-300.000000,Max=300.000000),Y=(Min=-300.000000,Max=300.000000),Z=(Max=500.000000)) | 
Inventory | MrDKNadeExplosion | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=1.500000),Y=(Min=1.500000,Max=1.500000),Z=(Min=1.500000,Max=1.500000)) | 
Inventory | MrDKNadeExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter200" | 
Inventory | MrDKNadeExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-600.000000) | 
Inventory | MrDKNadeExplosion | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
Inventory | MrDKNadeExplosion | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
Inventory | MrDKNadeExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
Inventory | MrDKNadeExplosion | Disabled | NOT_IN_ORIGINAL | True | 
Inventory | MrDKNadeWeapon | PlayerViewOffset | VALUE_DIFF | (X=1,Y=0,Z=-14) | (X=1.000000,Z=-14.000000)
Inventory | MultiPickup | Texture | VALUE_DIFF | S_Actor | Texture'Engine.S_Actor'
Inventory | NPCUrethraWeapon | ShakeOffsetTime | VALUE_DIFF | 0.000000 | 2.000000
Inventory | NPCUrethraWeapon | FireOffset | VALUE_DIFF | (Z=-70.000000) | (Y=-1.000000,Z=-70.000000)
Inventory | NPCUrethraWeapon | ShakeRotMag | NOT_IN_ORIGINAL | (X=0.000000,Y=0.000000,Z=0.000000) | 
Inventory | NPCUrethraWeapon | ShakeRotRate | NOT_IN_ORIGINAL | (X=0.000000,Y=0.000000,Z=0.000000) | 
Inventory | NPCUrethraWeapon | ShakeOffsetMag | NOT_IN_ORIGINAL | (X=0.000000,Y=0.000000,Z=0.000000) | 
Inventory | NPCUrethraWeapon | ShakeOffsetRate | NOT_IN_ORIGINAL | (X=0.000000,Y=0.000000,Z=0.000000) | 
Inventory | NapalmAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | NapalmAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | NapalmPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=1,Max=3) | (Min=0.000000,Max=0.000000)
Inventory | NapalmProjectile | Acceleration | VALUE_DIFF | (Z=-800) | (Z=-800.000000)
Inventory | NapalmWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Napalm' | SkeletalMesh'FP_Weapons.FP_Dude_Napalm'
Inventory | NapalmWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_Napalm' | SkeletalMesh'MP_Weapons.MP_LS_Napalm'
Inventory | NapalmWeapon | PlayerViewOffset | VALUE_DIFF | (X=1.7000,Y=0.000000,Z=-6.3000) | (X=1.700000,Z=-6.300000)
Inventory | NapalmWeapon | FireOffset | VALUE_DIFF | (X=20.0000,Y=20.000000,Z=0.00000) | (X=20.000000,Y=20.000000)
Inventory | NapalmWeapon | ShakeOffsetMag | VALUE_DIFF | (X=20.0,Y=3.0,Z=3.0) | (X=20.000000,Y=3.000000,Z=3.000000)
Inventory | NapalmWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
Inventory | NapalmWeapon | ShakeOffsetTime | VALUE_DIFF | 2.5 | 2.000000
Inventory | NapalmWeapon | ShakeRotMag | VALUE_DIFF | (X=400.0,Y=50.0,Z=50.0) | (X=400.000000,Y=50.000000,Z=50.000000)
Inventory | NapalmWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Inventory | PistolAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | PistolAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | PistolAttachment | MuzzleRotationOffset | NOT_IN_ORIGINAL | (Pitch=0,Yaw=0,Roll=0) | 
Inventory | PistolAttachment | MuzzleOffset | VALUE_DIFF | (X=28.000000,Y=0.000000,Z=5.000000) | (X=28.000000,Z=5.000000)
Inventory | PistolAttachment | CatOffset | VALUE_DIFF | (X=28.000000,Y=0.000000,Z=7.000000) | (X=28.000000,Z=7.000000)
Inventory | PistolPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=2,Max=5) | (Min=0.000000,Max=0.000000)
Inventory | PistolWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_Pistol' | SkeletalMesh'MP_Weapons.MP_LS_Pistol'
Inventory | PistolWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Pistol' | SkeletalMesh'FP_Weapons.FP_Dude_Pistol'
Inventory | PistolWeapon | PlayerViewOffset | VALUE_DIFF | (X=0.0000,Y=0.000000,Z=-7.0000) | (Z=-7.000000)
Inventory | PistolWeapon | ShakeOffsetMag | VALUE_DIFF | (X=10.0,Y=2.0,Z=2.0) | (X=10.000000,Y=2.000000,Z=2.000000)
Inventory | PistolWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
Inventory | PistolWeapon | ShakeOffsetTime | VALUE_DIFF | 2.2 | 2.000000
Inventory | PistolWeapon | ShakeRotMag | VALUE_DIFF | (X=220.0,Y=30.0,Z=30.0) | (X=220.000000,Y=30.000000,Z=30.000000)
Inventory | PistolWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Inventory | PistolWeapon | MFRelativeLocation | VALUE_DIFF | (X=0,Y=0,Z=-6) | (Z=-6.000000)
Inventory | PistolWeapon | MFScale[0] | VALUE_DIFF | (Min=0.8,Max=0.8) | (Min=-107552896.000000,Max=0.000000)
Inventory | PistolWeapon | MFSizeRange[0] | VALUE_DIFF | (Min=15,Max=20) | (Min=0.000000,Max=0.000000)
Inventory | PistolWeapon | MFLifetime[0] | VALUE_DIFF | (Min=0.05,Max=0.05) | (Min=-107552896.000000,Max=0.000000)
Inventory | PistolWeapon | MFScale[2] | VALUE_DIFF | (Min=0.3,Max=0.5) | (Min=-0.000000,Max=0.000000)
Inventory | PistolWeapon | MFSizeRange[2] | VALUE_DIFF | (Min=12,Max=15) | (Min=0.000000,Max=0.000000)
Inventory | PistolWeapon | MFLifetime[2] | VALUE_DIFF | (Min=0.1,Max=0.15) | (Min=-107552896.000000,Max=0.000000)
Inventory | PistolWeapon | CatRelativeLocation | VALUE_DIFF | (X=0,Y=-2,Z=-2) | (Y=-2.000000,Z=-2.000000)
Inventory | PistolWeaponSS | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_SS_Pistol' | SkeletalMesh'MP_Weapons.MP_SS_Pistol'
Inventory | PlagueAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | PlagueAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | PlaguePickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=1,Max=3) | (Min=0.000000,Max=0.000000)
Inventory | PlagueWeapon | OldMesh | VALUE_DIFF | Mesh'Patch1_FP_Weapons.FP_Dude_WMD' | SkeletalMesh'Patch1_FP_Weapons.FP_Dude_WMD'
Inventory | PlagueWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_WMD' | SkeletalMesh'MP_Weapons.MP_LS_WMD'
Inventory | PlagueWeapon | PlayerViewOffset | VALUE_DIFF | (X=1.7000,Y=0.000000,Z=-15.3000) | (X=1.700000,Z=-15.300000)
Inventory | PlagueWeapon | FireOffset | VALUE_DIFF | (X=30.0000,Y=20.000000,Z=0.00000) | (X=30.000000,Y=20.000000)
Inventory | PlagueWeapon | ShakeOffsetMag | VALUE_DIFF | (X=20.0,Y=3.0,Z=3.0) | (X=20.000000,Y=3.000000,Z=3.000000)
Inventory | PlagueWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
Inventory | PlagueWeapon | ShakeOffsetTime | VALUE_DIFF | 2.5 | 2.000000
Inventory | PlagueWeapon | ShakeRotMag | VALUE_DIFF | (X=400.0,Y=50.0,Z=50.0) | (X=400.000000,Y=50.000000,Z=50.000000)
Inventory | PlagueWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Inventory | RifleAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | RifleAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | RifleAttachment | MuzzleRotationOffset | NOT_IN_ORIGINAL | (Pitch=0,Yaw=0,Roll=0) | 
Inventory | RifleAttachment | MuzzleOffset | VALUE_DIFF | (X=98.000000,Y=0.000000,Z=10.000000) | (X=98.000000,Z=10.000000)
Inventory | RiflePickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=1,Max=4) | (Min=0.000000,Max=0.000000)
Inventory | RifleProjectile | Physics | NOT_IN_ORIGINAL | PHYS_None | 
Inventory | RifleWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Rifle' | SkeletalMesh'FP_Weapons.FP_Dude_Rifle'
Inventory | RifleWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_Rifle' | SkeletalMesh'MP_Weapons.MP_LS_Rifle'
Inventory | RifleWeapon | ShakeOffsetMag | VALUE_DIFF | (X=20.0,Y=2.0,Z=2.0) | (X=20.000000,Y=2.000000,Z=2.000000)
Inventory | RifleWeapon | ShakeOffsetRate | VALUE_DIFF | (X=800.0,Y=800.0,Z=800.0) | (X=800.000000,Y=800.000000,Z=800.000000)
Inventory | RifleWeapon | ShakeRotMag | VALUE_DIFF | (X=450.0,Y=50.0,Z=50.0) | (X=450.000000,Y=50.000000,Z=50.000000)
Inventory | RifleWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Inventory | RifleWeapon | PlayerViewOffset | VALUE_DIFF | (X=2,Y=0,Z=-7.75) | (X=2.000000,Z=-7.750000)
Inventory | RifleWeapon | MFRelativeLocation | VALUE_DIFF | (X=57.5,Y=4,Z=0) | (X=57.500000,Y=4.000000)
Inventory | RifleWeapon | MFScale[0] | VALUE_DIFF | (Min=1.7,Max=1.7) | (Min=-0.000000,Max=0.000000)
Inventory | RifleWeapon | MFSizeRange[0] | VALUE_DIFF | (Min=25,Max=25) | (Min=0.000000,Max=0.000000)
Inventory | RifleWeapon | MFLifetime[0] | VALUE_DIFF | (Min=0.05,Max=0.05) | (Min=-107552896.000000,Max=0.000000)
Inventory | RifleWeapon | CatRelativeLocation | VALUE_DIFF | (X=57,Y=8.2,Z=0) | (X=57.000000,Y=8.200000)
Inventory | RifleWeaponSS | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_SS_Rifle' | SkeletalMesh'MP_Weapons.MP_SS_Rifle'
Inventory | RocketBeeper | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Inventory | ScissorsAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | ScissorsAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | ScissorsPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=2,Max=10) | (Min=0.000000,Max=0.000000)
Inventory | ScissorsProjectile | Acceleration | VALUE_DIFF | (Z=-100) | (Z=-100.000000)
Inventory | ScissorsWeapon | EnhancedSpeedMult | VALUE_DIFF | 1.5f | 1.500000
Inventory | ScissorsWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Scissors' | SkeletalMesh'FP_Weapons.FP_Dude_Scissors'
Inventory | ScissorsWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_Scissors' | SkeletalMesh'MP_Weapons.MP_LS_Scissors'
Inventory | ScissorsWeapon | PlayerViewOffset | VALUE_DIFF | (X=2.0000,Y=0.000000,Z=-13.0000) | (X=2.000000,Z=-13.000000)
Inventory | ScissorsWeapon | FireOffset | VALUE_DIFF | (X=15.0000,Y=5.000000,Z=-5.00000) | (X=15.000000,Y=5.000000,Z=-5.000000)
Inventory | ScissorsWeapon | ShakeOffsetMag | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | ScissorsWeapon | ShakeOffsetRate | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | ScissorsWeapon | ShakeOffsetTime | VALUE_DIFF | 0 | 2.000000
Inventory | ScissorsWeapon | ShakeRotMag | VALUE_DIFF | (X=200.0,Y=30.0,Z=30.0) | (X=200.000000,Y=30.000000,Z=30.000000)
Inventory | ScissorsWeapon | ShakeRotRate | VALUE_DIFF | (X=3000.0,Y=5000.0,Z=5000.0) | (X=3000.000000,Y=5000.000000,Z=5000.000000)
Inventory | ScissorsWeaponSS | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_SS_Scissors' | SkeletalMesh'MP_Weapons.MP_SS_Scissors'
Inventory | ShockerAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | ShockerAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | ShockerAttachment | MuzzleRotationOffset | NOT_IN_ORIGINAL | (Pitch=0,Yaw=0,Roll=0) | 
Inventory | ShockerPickup | Rotation | VALUE_DIFF | (Pitch=48000)) | (Pitch=48000)
Inventory | ShockerWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Tazer' | SkeletalMesh'FP_Weapons.FP_Dude_Tazer'
Inventory | ShockerWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_Tazer' | SkeletalMesh'MP_Weapons.MP_LS_Tazer'
Inventory | ShockerWeapon | PlayerViewOffset | VALUE_DIFF | (X=1.0000,Y=-1.000000,Z=-6.0000) | (X=1.000000,Y=-1.000000,Z=-6.000000)
Inventory | ShockerWeapon | FireOffset | VALUE_DIFF | (X=0.0000,Y=1.30000,Z=-1.00000) | (Y=1.300000,Z=-1.000000)
Inventory | ShockerWeapon | ShakeOffsetMag | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | ShockerWeapon | ShakeOffsetRate | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | ShockerWeapon | ShakeOffsetTime | VALUE_DIFF | 0 | 2.000000
Inventory | ShockerWeapon | ShakeRotMag | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | ShockerWeapon | ShakeRotRate | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | ShockerWeapon | sparkoffset | VALUE_DIFF | (X=20,Y=-4.0,Z=2.0) | (X=20.000000,Y=-4.000000,Z=2.000000)
Inventory | ShotGunPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=2,Max=5) | (Min=0.000000,Max=0.000000)
Inventory | ShotGunProjectile | Acceleration | NOT_IN_ORIGINAL | (Z=0) | 
Inventory | ShotGunWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Shotgun' | SkeletalMesh'FP_Weapons.FP_Dude_Shotgun'
Inventory | ShotGunWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_Shotgun' | SkeletalMesh'MP_Weapons.MP_LS_Shotgun'
Inventory | ShotGunWeapon | OldCatMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_ShotgunCat' | SkeletalMesh'FP_Weapons.FP_Dude_ShotgunCat'
Inventory | ShotGunWeapon | CatMesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_ShotgunCat' | SkeletalMesh'MP_Weapons.MP_LS_ShotgunCat'
Inventory | ShotGunWeapon | ShakeOffsetMag | VALUE_DIFF | (X=20.0,Y=4.0,Z=4.0) | (X=20.000000,Y=4.000000,Z=4.000000)
Inventory | ShotGunWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
Inventory | ShotGunWeapon | ShakeOffsetTime | VALUE_DIFF | 2.5 | 2.000000
Inventory | ShotGunWeapon | ShakeRotMag | VALUE_DIFF | (X=400.0,Y=50.0,Z=50.0) | (X=400.000000,Y=50.000000,Z=50.000000)
Inventory | ShotGunWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Inventory | ShotGunWeapon | MFRelativeLocation | VALUE_DIFF | (X=46.5,Y=0,Z=-1) | (X=46.500000,Z=-1.000000)
Inventory | ShotGunWeapon | MFScale[0] | VALUE_DIFF | (Min=1.3,Max=1.3) | (Min=271702381692044137463808.000000,Max=0.000000)
Inventory | ShotGunWeapon | MFSizeRange[0] | VALUE_DIFF | (Min=25,Max=30) | (Min=0.000000,Max=0.000000)
Inventory | ShotGunWeapon | MFLifetime[0] | VALUE_DIFF | (Min=0.05,Max=0.05) | (Min=-107552896.000000,Max=0.000000)
Inventory | ShotGunWeaponSS | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_SS_Shotgun' | SkeletalMesh'MP_Weapons.MP_SS_Shotgun'
Inventory | ShotgunAttachment | RelativeRotation | VALUE_DIFF | (Pitch=0,Yaw=0,Roll=32768) | (Roll=32768)
Inventory | ShotgunAttachment | RelativeLocation | VALUE_DIFF | (X=0.000000,Y=1.0000,Z=-0.3000) | (Y=1.000000,Z=-0.300000)
Inventory | ShotgunAttachment | MuzzleRotationOffset | NOT_IN_ORIGINAL | (Pitch=0,Yaw=0,Roll=0) | 
Inventory | ShotgunAttachment | MuzzleOffset | VALUE_DIFF | (X=75.000000,Y=0.000000,Z=5.000000) | (X=75.000000,Z=5.000000)
Inventory | ShovelAttachment | RelativeRotation | NOT_IN_ORIGINAL | (Pitch=0,Yaw=0,Roll=0) | 
Inventory | ShovelWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_LS_Shovel' | SkeletalMesh'MP_Weapons.MP_LS_Shovel'
Inventory | ShovelWeapon | OldMesh | VALUE_DIFF | Mesh'FP_Weapons.FP_Dude_Shovel' | SkeletalMesh'FP_Weapons.FP_Dude_Shovel'
Inventory | ShovelWeapon | FireOffset | NOT_IN_ORIGINAL | (X=0.000000,Y=0.00000,Z=0.00000) | 
Inventory | ShovelWeapon | ShakeOffsetMag | VALUE_DIFF | (X=5.0,Y=5.0,Z=5.0) | (X=5.000000,Y=5.000000,Z=5.000000)
Inventory | ShovelWeapon | ShakeOffsetRate | VALUE_DIFF | (X=1000.0,Y=1000.0,Z=1000.0) | (X=1000.000000,Y=1000.000000,Z=1000.000000)
Inventory | ShovelWeapon | ShakeOffsetTime | VALUE_DIFF | 6 | 2.000000
Inventory | ShovelWeapon | ShakeRotMag | VALUE_DIFF | (X=50.0,Y=50.0,Z=50.0) | (X=50.000000,Y=50.000000,Z=50.000000)
Inventory | ShovelWeapon | ShakeRotRate | VALUE_DIFF | (X=10000.0,Y=10000.0,Z=10000.0) | (X=10000.000000,Y=10000.000000,Z=10000.000000)
Inventory | ShovelWeaponSS | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_SS_Shovel' | SkeletalMesh'MP_Weapons.MP_SS_Shovel'
Inventory | UrethraWeapon | ElephantPourSpeedMult | VALUE_DIFF | 2.0f | 2.000000
Inventory | UrethraWeapon | ElephantParticleScaleMult | VALUE_DIFF | 4.0f | 4.000000
Inventory | UrethraWeapon | Mesh | VALUE_DIFF | Mesh'MP_Weapons.MP_Urethra' | SkeletalMesh'MP_Weapons.MP_Urethra'
Inventory | UrethraWeapon | PlayerViewOffset | VALUE_DIFF | (X=-6.0000,Y=-4.000000,Z=-20.0000) | (X=-6.000000,Y=-4.000000,Z=-20.000000)
Inventory | UrethraWeapon | FireOffset | VALUE_DIFF | (X=0.000000,Y=0.00000,Z=-70.00000) | (Z=-70.000000)
Inventory | UrethraWeapon | ShakeOffsetMag | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | UrethraWeapon | ShakeOffsetRate | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | UrethraWeapon | ShakeOffsetTime | VALUE_DIFF | 0 | 2.000000
Inventory | UrethraWeapon | ShakeRotMag | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | UrethraWeapon | ShakeRotRate | NOT_IN_ORIGINAL | (X=0.0,Y=0.0,Z=0.0) | 
Inventory | UrethraWeapon | Color | NOT_IN_ORIGINAL | (A=255,B=255,G=192,R=128) | 
Inventory | UrethraWeapon | CombineOperation | NOT_IN_ORIGINAL | CO_Multiply | 
Inventory | UrethraWeapon | Material1 | NOT_IN_ORIGINAL | Texture'Nathans.Inventory.Zipper' | 
Inventory | UrethraWeapon | Material2 | NOT_IN_ORIGINAL | ConstantColor'ConstantColor_Napalm' | 
Inventory | UrethraWeapon | FallbackMaterial | NOT_IN_ORIGINAL | Texture'Nathans.Inventory.Zipper' | 
Inventory | xLauncherCatSilencer | IdleAnim | VALUE_DIFF | "stand" | "idle_mg"
Inventory | xNPCUrethraWeapon | ThirdPersonRelativeLocation | VALUE_DIFF | (Y=-20) | (Y=-20.000000)
IpDrv | UdpBeacon | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
IpDrv | UdpServerQuery | QueryName | VALUE_DIFF | MasterUplink | "MasterUplink"
IpDrv | UdpServerQuery | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
IpDrv | UdpServerUplink | TargetQueryName | VALUE_DIFF | MasterUplink | "MasterUplink"
IpDrv | UdpServerUplink | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
MoreGame | ACTION_SetMood | Mood | NOT_IN_ORIGINAL | MOOD_Normal | 
MoreGame | AnimatingFlag | Mesh | VALUE_DIFF | FlagAnim | VertMesh'MoreGame.FlagAnim'
MoreGame | CameraSpot | Texture | VALUE_DIFF | Engine.S_Interp | Texture'Engine.S_Interp'
MoreGame | RotatingAttachment | Physics | NOT_IN_ORIGINAL | PHYS_None | 
MoreGame | TriggeredBlockingVolume | InitialState | VALUE_DIFF | TriggerToggles_StartOn | "TriggerToggles_StartOn"
MoreGame | TriggeredProjector | InitialState | VALUE_DIFF | TriggerToggles | "TriggerToggles"
MultiBase | AssaultPath | PathTag | VALUE_DIFF | Path1 | "Path1"
MultiBase | Bot | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
MultiBase | CTFFlag | RotationRate | VALUE_DIFF | (Pitch=0,Yaw=65000,Roll=2048) | (Yaw=65000,Roll=2048)
MultiBase | CTFMessage2 | RedColor | VALUE_DIFF | (R=255,G=0,B=0,A=255) | (R=255,A=255)
MultiBase | CTFMessage2 | YellowColor | VALUE_DIFF | (R=255,G=255,B=0,A=255) | (G=255,R=255,A=255)
MultiBase | CheerleadersBlue2 | Mesh | VALUE_DIFF | Mesh'MP_Strippers.MP_PostalBabe_Jeans' | SkeletalMesh'MP_Strippers.MP_PostalBabe_Jeans'
MultiBase | CheerleadersHotBlue | Mesh | VALUE_DIFF | Mesh'MP_Strippers.MP_PostalBabe_Thong' | SkeletalMesh'MP_Strippers.MP_PostalBabe_Thong'
MultiBase | CheerleadersHotBlue2 | Mesh | VALUE_DIFF | Mesh'MP_Strippers.MP_PostalBabe_Thong' | SkeletalMesh'MP_Strippers.MP_PostalBabe_Thong'
MultiBase | CheerleadersHotRed | Mesh | VALUE_DIFF | Mesh'MP_Strippers.MP_PostalBabe_Thong' | SkeletalMesh'MP_Strippers.MP_PostalBabe_Thong'
MultiBase | CheerleadersHotRed2 | Mesh | VALUE_DIFF | Mesh'MP_Strippers.MP_PostalBabe_Thong' | SkeletalMesh'MP_Strippers.MP_PostalBabe_Thong'
MultiBase | CheerleadersRed2 | Mesh | VALUE_DIFF | Mesh'MP_Strippers.MP_PostalBabe_Jeans' | SkeletalMesh'MP_Strippers.MP_PostalBabe_Jeans'
MultiBase | DMSquad | CurrentOrders | VALUE_DIFF | Freelance | "Freelance"
MultiBase | GBMessage | YellowColor | VALUE_DIFF | (R=255,G=255,B=0,A=255) | (G=255,R=255,A=255)
MultiBase | GBMessage2 | YellowColor | VALUE_DIFF | (R=255,G=255,B=0,A=255) | (G=255,R=255,A=255)
MultiBase | GameObject | MaxDropTime | VALUE_DIFF | 25.f | 25.000000
MultiBase | GameObject | Physics | NOT_IN_ORIGINAL | PHYS_None | 
MultiBase | LevelGameRules | Event | VALUE_DIFF | EndGame | "EndGame"
MultiBase | LevelGameRules | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
MultiBase | MatchIntro | WhiteColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
MultiBase | MpPawn | FlavinMult | NOT_IN_ORIGINAL | 0.25 | 
MultiBase | MpScriptedSequence | PauseTime | NOT_IN_ORIGINAL | 3.0 | 
MultiBase | RosterEntry | Accuracy | NOT_IN_ORIGINAL | +0.0 | 
MultiBase | TeamAI | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
MultiBase | WillowWhisp | UseRotationFrom | NOT_IN_ORIGINAL | PTRS_Actor | 
MultiBase | WillowWhisp | AutomaticInitialSpawning | NOT_IN_ORIGINAL | True | 
MultiBase | WillowWhisp | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 20 | 
MultiBase | WillowWhisp | ParticlesPersecond | NOT_IN_ORIGINAL | 20 | 
MultiBase | WillowWhisp | RespawnDeadParticles | NOT_IN_ORIGINAL | true | 
MultiBase | WillowWhisp | ColorMultiplierRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.500000),Y=(Min=0.400000,Max=0.400000),Z=(Min=0.200000,Max=0.200000)) | 
MultiBase | WillowWhisp | FadeOutStartTime | NOT_IN_ORIGINAL | 1.000000 | 
MultiBase | WillowWhisp | FadeOut | NOT_IN_ORIGINAL | True | 
MultiBase | WillowWhisp | FadeInEndTime | NOT_IN_ORIGINAL | 0.00000 | 
MultiBase | WillowWhisp | FadeIn | NOT_IN_ORIGINAL | True | 
MultiBase | WillowWhisp | MaxParticles | NOT_IN_ORIGINAL | 50 | 
MultiBase | WillowWhisp | SpinParticles | NOT_IN_ORIGINAL | True | 
MultiBase | WillowWhisp | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
MultiBase | WillowWhisp | DampRotation | NOT_IN_ORIGINAL | True | 
MultiBase | WillowWhisp | UseSizeScale | NOT_IN_ORIGINAL | True | 
MultiBase | WillowWhisp | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=30.000000,Max=30.000000),Y=(Min=30.000000,Max=30.000000),Z=(Min=30.000000,Max=30.000000)) | 
MultiBase | WillowWhisp | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
MultiBase | WillowWhisp | Texture | VALUE_DIFF | Texture'S_Pawn' | Texture'Engine.S_Emitter'
MultiBase | WillowWhisp | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
MultiBase | WillowWhisp | StartVelocityRange | NOT_IN_ORIGINAL | (Z=(Min=10.000000,Max=30.000000)) | 
MultiBase | WillowWhisp | StartLocationOffset | NOT_IN_ORIGINAL | (X=0,Y=0,Z=0) | 
MultiBase | WillowWhisp | Name | NOT_IN_ORIGINAL | "SpriteEmitter0" | 
MultiGame | CTFHUD | FlagIconPX | NOT_IN_ORIGINAL | -0.35 | 
MultiGame | CTFHUD | FlagIconPY | NOT_IN_ORIGINAL | 0.40 | 
MultiGame | CTFHUD | FlagIconPW | NOT_IN_ORIGINAL | 0.04 | 
MultiGame | CTFHUD | bHideOwnScore | NOT_IN_ORIGINAL | true | 
MultiGame | GBHUD | RadarStar | NOT_IN_ORIGINAL | Texture'MpHUD.Radar.StarFish' | 
MultiGame | MpHUD | IdentityFadeDuration | NOT_IN_ORIGINAL | 1.0 | 
MultiGame | MpHUD | IdentityInfoPY | NOT_IN_ORIGINAL | 0.55 | 
MultiGame | MpHUD | IdentityHealthPW | NOT_IN_ORIGINAL | 0.060 | 
MultiGame | MpHUD | IdentityHealthPH | NOT_IN_ORIGINAL | 0.004 | 
MultiGame | MpHUD | IdentityBorderPS | NOT_IN_ORIGINAL | 0.001 | 
MultiGame | MpHUD | ViewFrom | NOT_IN_ORIGINAL | "Tracking " | 
MultiGame | MpHUD | LoadOutMessage | NOT_IN_ORIGINAL | "Your next character:" | 
MultiGame | MpHUD | LoadOutCycle | NOT_IN_ORIGINAL | " (F7 cycles)" | 
MultiGame | MpHUD | TimeMessageClassName | NOT_IN_ORIGINAL | "MultiGame.TimeMessage" | 
MultiGame | MpHUD | BlinkDir | NOT_IN_ORIGINAL | +2.0 | 
MultiGame | MpHUD | FontInfoClass | NOT_IN_ORIGINAL | "FPSGame.FontInfo" | 
MultiGame | MpHUD | SmallFont | NOT_IN_ORIGINAL | Font'Engine.SmallFont' | 
MultiGame | MpHUD | MedFont | NOT_IN_ORIGINAL | font'P2Fonts.Plain24' | 
MultiGame | MpHUD | BigFont | NOT_IN_ORIGINAL | font'P2Fonts.Plain30' | 
MultiGame | MpHUD | LargeFont | NOT_IN_ORIGINAL | font'P2Fonts.Plain38' | 
MultiGame | MpHUD | ScoreWindow | NOT_IN_ORIGINAL | Texture'nathans.Inventory.bloodsplat-1' | 
MultiGame | MpHUD | MessageWindow | NOT_IN_ORIGINAL | Texture'MpHUD.MessageWindow' | 
MultiGame | MpHUD | RankingBlinkDuration | NOT_IN_ORIGINAL | 2.0 | 
MultiGame | MpHUD | OwnScoreWindowPX | NOT_IN_ORIGINAL | 0.01 | 
MultiGame | MpHUD | OwnScoreWindowPY | NOT_IN_ORIGINAL | 0.01 | 
MultiGame | MpHUD | OwnScoreWindowPW | NOT_IN_ORIGINAL | 0.08 | 
MultiGame | MpHUD | OwnScoreInfoPY | NOT_IN_ORIGINAL | 0.05 | 
MultiGame | MpHUD | OwnScoreRankPX | NOT_IN_ORIGINAL | 0.5 | 
MultiGame | MpScoreBoard | LocalPlayerColorHigh | VALUE_DIFF | (R=244,G=237,B=160,A=255) | (B=160,G=237,R=244,A=255)
MultiGame | MpScoreBoard | LocalPlayerColorLow | VALUE_DIFF | (R=244,G=237,B=160,A=128) | (B=160,G=237,R=244,A=128)
MultiGame | MpScoreBoard | OtherPlayerColorHigh | VALUE_DIFF | (R=244,G=237,B=213,A=255) | (B=213,G=237,R=244,A=255)
MultiGame | MpScoreBoard | OtherPlayerColorLow | VALUE_DIFF | (R=244,G=237,B=213,A=128) | (B=213,G=237,R=244,A=128)
MultiGame | MpScoreBoard | WinnerColor | VALUE_DIFF | (R=249,G=183,B=97,A=255) | (B=97,G=183,R=249,A=255)
MultiGame | MpScoreBoard | GeneralTextColor | VALUE_DIFF | (R=211,G=199,B=156,A=255) | (B=156,G=199,R=211,A=255)
MultiGame | MpScoreBoard | WhiteColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
MultiGame | TeamBand | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpBandmember' | 
MultiGame | TeamBand | PlayerName | NOT_IN_ORIGINAL | "Band16" | 
MultiGame | TeamBand | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamBand | DefaultRosterEntry | VALUE_DIFF | RosterEntry'BandRosterEntryDefault' | RosterEntry'MultiGame.BandRosterEntryDefault'
MultiGame | TeamBand | Roster | NOT_IN_ORIGINAL | (RosterEntry'BandRosterEntry0',RosterEntry'BandRosterEntry1',RosterEntry'BandRosterEntry2',RosterEntry'BandRosterEntry3',RosterEntry'BandRosterEntry4',RosterEntry'BandRosterEntry5',RosterEntry'BandRosterEntry6',RosterEntry'BandRosterEntry7',RosterEntry'BandRosterEntry8',RosterEntry'BandRosterEntry9',RosterEntry'BandRosterEntry10',RosterEntry'BandRosterEntry11',RosterEntry'BandRosterEntry12',RosterEntry'BandRosterEntry13',RosterEntry'BandRosterEntry14',RosterEntry'BandRosterEntry15') | 
MultiGame | TeamButchers | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpButcher' | 
MultiGame | TeamButchers | PlayerName | NOT_IN_ORIGINAL | "Butcher16" | 
MultiGame | TeamButchers | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamButchers | DefaultRosterEntry | VALUE_DIFF | RosterEntry'ButcherRosterEntryDefault' | RosterEntry'MultiGame.ButcherRosterEntryDefault'
MultiGame | TeamButchers | Roster | NOT_IN_ORIGINAL | (RosterEntry'ButcherRosterEntry0',RosterEntry'ButcherRosterEntry1',RosterEntry'ButcherRosterEntry2',RosterEntry'ButcherRosterEntry3',RosterEntry'ButcherRosterEntry4',RosterEntry'ButcherRosterEntry5',RosterEntry'ButcherRosterEntry6',RosterEntry'ButcherRosterEntry7',RosterEntry'ButcherRosterEntry8',RosterEntry'ButcherRosterEntry9',RosterEntry'ButcherRosterEntry10',RosterEntry'ButcherRosterEntry11',RosterEntry'ButcherRosterEntry12',RosterEntry'ButcherRosterEntry13',RosterEntry'ButcherRosterEntry14',RosterEntry'ButcherRosterEntry15') | 
MultiGame | TeamCops | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpCop' | 
MultiGame | TeamCops | PlayerName | NOT_IN_ORIGINAL | "Cop16" | 
MultiGame | TeamCops | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamCops | DefaultRosterEntry | VALUE_DIFF | RosterEntry'CopRosterEntryDefault' | RosterEntry'MultiGame.CopRosterEntryDefault'
MultiGame | TeamCops | Roster | NOT_IN_ORIGINAL | (RosterEntry'CopRosterEntry0',RosterEntry'CopRosterEntry1',RosterEntry'CopRosterEntry2',RosterEntry'CopRosterEntry3',RosterEntry'CopRosterEntry4',RosterEntry'CopRosterEntry5',RosterEntry'CopRosterEntry6',RosterEntry'CopRosterEntry7',RosterEntry'CopRosterEntry8',RosterEntry'CopRosterEntry9',RosterEntry'CopRosterEntry10',RosterEntry'CopRosterEntry11',RosterEntry'CopRosterEntry12',RosterEntry'CopRosterEntry13',RosterEntry'CopRosterEntry14',RosterEntry'CopRosterEntry15') | 
MultiGame | TeamDude | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpDude' | 
MultiGame | TeamDude | PlayerName | NOT_IN_ORIGINAL | "Dude16" | 
MultiGame | TeamDude | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamDude | DefaultRosterEntry | VALUE_DIFF | RosterEntry'DudeRosterEntryDefault' | RosterEntry'MultiGame.DudeRosterEntryDefault'
MultiGame | TeamDude | Roster | NOT_IN_ORIGINAL | (RosterEntry'DudeRosterEntry0',RosterEntry'DudeRosterEntry1',RosterEntry'DudeRosterEntry2',RosterEntry'DudeRosterEntry3',RosterEntry'DudeRosterEntry4',RosterEntry'DudeRosterEntry5',RosterEntry'DudeRosterEntry6',RosterEntry'DudeRosterEntry7',RosterEntry'DudeRosterEntry8',RosterEntry'DudeRosterEntry9',RosterEntry'DudeRosterEntry10',RosterEntry'DudeRosterEntry11',RosterEntry'DudeRosterEntry12',RosterEntry'DudeRosterEntry13',RosterEntry'DudeRosterEntry14',RosterEntry'DudeRosterEntry15') | 
MultiGame | TeamFanatics | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpFanatic' | 
MultiGame | TeamFanatics | PlayerName | NOT_IN_ORIGINAL | "Taliban16" | 
MultiGame | TeamFanatics | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamFanatics | DefaultRosterEntry | VALUE_DIFF | RosterEntry'FanaticRosterEntryDefault' | RosterEntry'MultiGame.FanaticRosterEntryDefault'
MultiGame | TeamFanatics | Roster | NOT_IN_ORIGINAL | (RosterEntry'FanaticRosterEntry0',RosterEntry'FanaticRosterEntry1',RosterEntry'FanaticRosterEntry2',RosterEntry'FanaticRosterEntry3',RosterEntry'FanaticRosterEntry4',RosterEntry'FanaticRosterEntry5',RosterEntry'FanaticRosterEntry6',RosterEntry'FanaticRosterEntry7',RosterEntry'FanaticRosterEntry8',RosterEntry'FanaticRosterEntry9',RosterEntry'FanaticRosterEntry10',RosterEntry'FanaticRosterEntry11',RosterEntry'FanaticRosterEntry12',RosterEntry'FanaticRosterEntry13',RosterEntry'FanaticRosterEntry14',RosterEntry'FanaticRosterEntry15') | 
MultiGame | TeamGary | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpGary' | 
MultiGame | TeamGary | PlayerName | NOT_IN_ORIGINAL | "Gary16" | 
MultiGame | TeamGary | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamGary | DefaultRosterEntry | VALUE_DIFF | RosterEntry'GaryRosterEntryDefault' | RosterEntry'MultiGame.GaryRosterEntryDefault'
MultiGame | TeamGary | Roster | NOT_IN_ORIGINAL | (RosterEntry'GaryRosterEntry0',RosterEntry'GaryRosterEntry1',RosterEntry'GaryRosterEntry2',RosterEntry'GaryRosterEntry3',RosterEntry'GaryRosterEntry4',RosterEntry'GaryRosterEntry5',RosterEntry'GaryRosterEntry6',RosterEntry'GaryRosterEntry7',RosterEntry'GaryRosterEntry8',RosterEntry'GaryRosterEntry9',RosterEntry'GaryRosterEntry10',RosterEntry'GaryRosterEntry11',RosterEntry'GaryRosterEntry12',RosterEntry'GaryRosterEntry13',RosterEntry'GaryRosterEntry14',RosterEntry'GaryRosterEntry15') | 
MultiGame | TeamGimp | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpGimp' | 
MultiGame | TeamGimp | PlayerName | NOT_IN_ORIGINAL | "Gimp16" | 
MultiGame | TeamGimp | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamGimp | DefaultRosterEntry | VALUE_DIFF | RosterEntry'GimpRosterEntryDefault' | RosterEntry'MultiGame.GimpRosterEntryDefault'
MultiGame | TeamGimp | Roster | NOT_IN_ORIGINAL | (RosterEntry'GimpRosterEntry0',RosterEntry'GimpRosterEntry1',RosterEntry'GimpRosterEntry2',RosterEntry'GimpRosterEntry3',RosterEntry'GimpRosterEntry4',RosterEntry'GimpRosterEntry5',RosterEntry'GimpRosterEntry6',RosterEntry'GimpRosterEntry7',RosterEntry'GimpRosterEntry8',RosterEntry'GimpRosterEntry9',RosterEntry'GimpRosterEntry10',RosterEntry'GimpRosterEntry11',RosterEntry'GimpRosterEntry12',RosterEntry'GimpRosterEntry13',RosterEntry'GimpRosterEntry14',RosterEntry'GimpRosterEntry15') | 
MultiGame | TeamHUD | NumOrders | NOT_IN_ORIGINAL | 5 | 
MultiGame | TeamHUD | StartupTeamPrefix | NOT_IN_ORIGINAL | "You are on " | 
MultiGame | TeamHUD | StartupTeamChange | NOT_IN_ORIGINAL | "(F4 changes)" | 
MultiGame | TeamHUD | MatchScorePY | NOT_IN_ORIGINAL | 0.008 | 
MultiGame | TeamHUD | MatchScoreWindowPX | NOT_IN_ORIGINAL | 0.11 | 
MultiGame | TeamHUD | MatchScoreWindowPW | NOT_IN_ORIGINAL | 0.22 | 
MultiGame | TeamHUD | MatchScorePX | NOT_IN_ORIGINAL | -0.10 | 
MultiGame | TeamHUD | TeamIconPX | NOT_IN_ORIGINAL | 0.12 | 
MultiGame | TeamHUD | TeamIconPY | NOT_IN_ORIGINAL | 0.50 | 
MultiGame | TeamHUD | TeamIconPW | NOT_IN_ORIGINAL | 0.040 | 
MultiGame | TeamHUD | CriticalMessageYP | NOT_IN_ORIGINAL | 0.17 | 
MultiGame | TeamMilitary | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpMilitary' | 
MultiGame | TeamMilitary | PlayerName | NOT_IN_ORIGINAL | "Military16" | 
MultiGame | TeamMilitary | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamMilitary | DefaultRosterEntry | VALUE_DIFF | RosterEntry'MilitaryRosterEntryDefault' | RosterEntry'MultiGame.MilitaryRosterEntryDefault'
MultiGame | TeamMilitary | Roster | NOT_IN_ORIGINAL | (RosterEntry'MilitaryRosterEntry0',RosterEntry'MilitaryRosterEntry1',RosterEntry'MilitaryRosterEntry2',RosterEntry'MilitaryRosterEntry3',RosterEntry'MilitaryRosterEntry4',RosterEntry'MilitaryRosterEntry5',RosterEntry'MilitaryRosterEntry6',RosterEntry'MilitaryRosterEntry7',RosterEntry'MilitaryRosterEntry8',RosterEntry'MilitaryRosterEntry9',RosterEntry'MilitaryRosterEntry10',RosterEntry'MilitaryRosterEntry11',RosterEntry'MilitaryRosterEntry12',RosterEntry'MilitaryRosterEntry13',RosterEntry'MilitaryRosterEntry14',RosterEntry'MilitaryRosterEntry15') | 
MultiGame | TeamParcelworkers | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpParcelworker' | 
MultiGame | TeamParcelworkers | PlayerName | NOT_IN_ORIGINAL | "Parcelworker16" | 
MultiGame | TeamParcelworkers | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamParcelworkers | DefaultRosterEntry | VALUE_DIFF | RosterEntry'ParcelworkerRosterEntryDefault' | RosterEntry'MultiGame.ParcelworkerRosterEntryDefault'
MultiGame | TeamParcelworkers | Roster | NOT_IN_ORIGINAL | (RosterEntry'ParcelworkerRosterEntry0',RosterEntry'ParcelworkerRosterEntry1',RosterEntry'ParcelworkerRosterEntry2',RosterEntry'ParcelworkerRosterEntry3',RosterEntry'ParcelworkerRosterEntry4',RosterEntry'ParcelworkerRosterEntry5',RosterEntry'ParcelworkerRosterEntry6',RosterEntry'ParcelworkerRosterEntry7',RosterEntry'ParcelworkerRosterEntry8',RosterEntry'ParcelworkerRosterEntry9',RosterEntry'ParcelworkerRosterEntry10',RosterEntry'ParcelworkerRosterEntry11',RosterEntry'ParcelworkerRosterEntry12',RosterEntry'ParcelworkerRosterEntry13',RosterEntry'ParcelworkerRosterEntry14',RosterEntry'ParcelworkerRosterEntry15') | 
MultiGame | TeamPostal | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpDude' | 
MultiGame | TeamPostal | PlayerName | NOT_IN_ORIGINAL | "[Postal]Dude16" | 
MultiGame | TeamPostal | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamPostal | DefaultRosterEntry | VALUE_DIFF | RosterEntry'PostalRosterEntryDefault' | RosterEntry'MultiGame.PostalRosterEntryDefault'
MultiGame | TeamPostal | Roster | NOT_IN_ORIGINAL | (RosterEntry'PostalRosterEntry0',RosterEntry'PostalRosterEntry1',RosterEntry'PostalRosterEntry2',RosterEntry'PostalRosterEntry3',RosterEntry'PostalRosterEntry4',RosterEntry'PostalRosterEntry5',RosterEntry'PostalRosterEntry6',RosterEntry'PostalRosterEntry7',RosterEntry'PostalRosterEntry8',RosterEntry'PostalRosterEntry9',RosterEntry'PostalRosterEntry10',RosterEntry'PostalRosterEntry11',RosterEntry'PostalRosterEntry12',RosterEntry'PostalRosterEntry13',RosterEntry'PostalRosterEntry14',RosterEntry'PostalRosterEntry15') | 
MultiGame | TeamPriests | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpPriest' | 
MultiGame | TeamPriests | PlayerName | NOT_IN_ORIGINAL | "Clergy16" | 
MultiGame | TeamPriests | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamPriests | DefaultRosterEntry | VALUE_DIFF | RosterEntry'PriestRosterEntryDefault' | RosterEntry'MultiGame.PriestRosterEntryDefault'
MultiGame | TeamPriests | Roster | NOT_IN_ORIGINAL | (RosterEntry'PriestRosterEntry0',RosterEntry'PriestRosterEntry1',RosterEntry'PriestRosterEntry2',RosterEntry'PriestRosterEntry3',RosterEntry'PriestRosterEntry4',RosterEntry'PriestRosterEntry5',RosterEntry'PriestRosterEntry6',RosterEntry'PriestRosterEntry7',RosterEntry'PriestRosterEntry8',RosterEntry'PriestRosterEntry9',RosterEntry'PriestRosterEntry10',RosterEntry'PriestRosterEntry11',RosterEntry'PriestRosterEntry12',RosterEntry'PriestRosterEntry13',RosterEntry'PriestRosterEntry14',RosterEntry'PriestRosterEntry15') | 
MultiGame | TeamRWS | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpRWSVince' | 
MultiGame | TeamRWS | PlayerName | NOT_IN_ORIGINAL | "RWS16" | 
MultiGame | TeamRWS | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamRWS | DefaultRosterEntry | VALUE_DIFF | RosterEntry'RWSRosterEntryDefault' | RosterEntry'MultiGame.RWSRosterEntryDefault'
MultiGame | TeamRWS | Roster | NOT_IN_ORIGINAL | (RosterEntry'RWSRosterEntry0',RosterEntry'RWSRosterEntry1',RosterEntry'RWSRosterEntry2',RosterEntry'RWSRosterEntry3',RosterEntry'RWSRosterEntry4',RosterEntry'RWSRosterEntry5',RosterEntry'RWSRosterEntry6',RosterEntry'RWSRosterEntry7',RosterEntry'RWSRosterEntry8',RosterEntry'RWSRosterEntry9',RosterEntry'RWSRosterEntry10',RosterEntry'RWSRosterEntry11',RosterEntry'RWSRosterEntry12',RosterEntry'RWSRosterEntry13',RosterEntry'RWSRosterEntry14',RosterEntry'RWSRosterEntry15') | 
MultiGame | TeamRednecks | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpRedneck' | 
MultiGame | TeamRednecks | PlayerName | NOT_IN_ORIGINAL | "Redneck16" | 
MultiGame | TeamRednecks | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamRednecks | DefaultRosterEntry | VALUE_DIFF | RosterEntry'RedneckRosterEntryDefault' | RosterEntry'MultiGame.RedneckRosterEntryDefault'
MultiGame | TeamRednecks | Roster | NOT_IN_ORIGINAL | (RosterEntry'RedneckRosterEntry0',RosterEntry'RedneckRosterEntry1',RosterEntry'RedneckRosterEntry2',RosterEntry'RedneckRosterEntry3',RosterEntry'RedneckRosterEntry4',RosterEntry'RedneckRosterEntry5',RosterEntry'RedneckRosterEntry6',RosterEntry'RedneckRosterEntry7',RosterEntry'RedneckRosterEntry8',RosterEntry'RedneckRosterEntry9',RosterEntry'RedneckRosterEntry10',RosterEntry'RedneckRosterEntry11',RosterEntry'RedneckRosterEntry12',RosterEntry'RedneckRosterEntry13',RosterEntry'RedneckRosterEntry14',RosterEntry'RedneckRosterEntry15') | 
MultiGame | TeamRobbers | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpRobber' | 
MultiGame | TeamRobbers | PlayerName | NOT_IN_ORIGINAL | "Robber16" | 
MultiGame | TeamRobbers | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamRobbers | DefaultRosterEntry | VALUE_DIFF | RosterEntry'RobberRosterEntryDefault' | RosterEntry'MultiGame.RobberRosterEntryDefault'
MultiGame | TeamRobbers | Roster | NOT_IN_ORIGINAL | (RosterEntry'RobberRosterEntry0',RosterEntry'RobberRosterEntry1',RosterEntry'RobberRosterEntry2',RosterEntry'RobberRosterEntry3',RosterEntry'RobberRosterEntry4',RosterEntry'RobberRosterEntry5',RosterEntry'RobberRosterEntry6',RosterEntry'RobberRosterEntry7',RosterEntry'RobberRosterEntry8',RosterEntry'RobberRosterEntry9',RosterEntry'RobberRosterEntry10',RosterEntry'RobberRosterEntry11',RosterEntry'RobberRosterEntry12',RosterEntry'RobberRosterEntry13',RosterEntry'RobberRosterEntry14',RosterEntry'RobberRosterEntry15') | 
MultiGame | TeamSWAT | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpSWAT' | 
MultiGame | TeamSWAT | PlayerName | NOT_IN_ORIGINAL | "SWAT16" | 
MultiGame | TeamSWAT | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamSWAT | DefaultRosterEntry | VALUE_DIFF | RosterEntry'SwatRosterEntryDefault' | RosterEntry'MultiGame.SwatRosterEntryDefault'
MultiGame | TeamSWAT | Roster | NOT_IN_ORIGINAL | (RosterEntry'SwatRosterEntry0',RosterEntry'SwatRosterEntry1',RosterEntry'SwatRosterEntry2',RosterEntry'SwatRosterEntry3',RosterEntry'SwatRosterEntry4',RosterEntry'SwatRosterEntry5',RosterEntry'SwatRosterEntry6',RosterEntry'SwatRosterEntry7',RosterEntry'SwatRosterEntry8',RosterEntry'SwatRosterEntry9',RosterEntry'SwatRosterEntry10',RosterEntry'SwatRosterEntry11',RosterEntry'SwatRosterEntry12',RosterEntry'SwatRosterEntry13',RosterEntry'SwatRosterEntry14',RosterEntry'SwatRosterEntry15') | 
MultiGame | TeamTheMan | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpCop' | 
MultiGame | TeamTheMan | PlayerName | NOT_IN_ORIGINAL | "TheMan16" | 
MultiGame | TeamTheMan | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamTheMan | DefaultRosterEntry | VALUE_DIFF | RosterEntry'TheManRosterEntryDefault' | RosterEntry'MultiGame.TheManRosterEntryDefault'
MultiGame | TeamTheMan | Roster | NOT_IN_ORIGINAL | (RosterEntry'TheManRosterEntry0',RosterEntry'TheManRosterEntry1',RosterEntry'TheManRosterEntry2',RosterEntry'TheManRosterEntry3',RosterEntry'TheManRosterEntry4',RosterEntry'TheManRosterEntry5',RosterEntry'TheManRosterEntry6',RosterEntry'TheManRosterEntry7',RosterEntry'TheManRosterEntry8',RosterEntry'TheManRosterEntry9',RosterEntry'TheManRosterEntry10',RosterEntry'TheManRosterEntry11',RosterEntry'TheManRosterEntry12',RosterEntry'TheManRosterEntry13',RosterEntry'TheManRosterEntry14',RosterEntry'TheManRosterEntry15') | 
MultiGame | TeamZealots | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpUncleDave' | 
MultiGame | TeamZealots | PlayerName | NOT_IN_ORIGINAL | "Zealot16" | 
MultiGame | TeamZealots | Orders | NOT_IN_ORIGINAL | ORDERS_Attack | 
MultiGame | TeamZealots | DefaultRosterEntry | VALUE_DIFF | RosterEntry'ZealotRosterEntryDefault' | RosterEntry'MultiGame.ZealotRosterEntryDefault'
MultiGame | TeamZealots | Roster | NOT_IN_ORIGINAL | (RosterEntry'ZealotRosterEntry0',RosterEntry'ZealotRosterEntry1',RosterEntry'ZealotRosterEntry2',RosterEntry'ZealotRosterEntry3',RosterEntry'ZealotRosterEntry4',RosterEntry'ZealotRosterEntry5',RosterEntry'ZealotRosterEntry6',RosterEntry'ZealotRosterEntry7',RosterEntry'ZealotRosterEntry8',RosterEntry'ZealotRosterEntry9',RosterEntry'ZealotRosterEntry10',RosterEntry'ZealotRosterEntry11',RosterEntry'ZealotRosterEntry12',RosterEntry'ZealotRosterEntry13',RosterEntry'ZealotRosterEntry14',RosterEntry'ZealotRosterEntry15') | 
MultiGame | xCTFBase | Mesh | VALUE_DIFF | Mesh'MP_Strippers.MP_PostalBabe_Jeans' | SkeletalMesh'MP_Strippers.MP_PostalBabe_Jeans'
MultiGame | xCTFFlag | Mesh | VALUE_DIFF | Mesh'MP_Strippers.MP_PostalBabe_Jeans' | SkeletalMesh'MP_Strippers.MP_PostalBabe_Jeans'
MultiGame | xCTFFlag | CarriedMesh | VALUE_DIFF | Mesh'MP_Strippers.MP_PostalBabe_Held' | SkeletalMesh'MP_Strippers.MP_PostalBabe_Held'
MultiGame | xCTFGame | GameBaseEquipment[0] | VALUE_DIFF | (weapclass=class'Inventory.UrethraWeapon') | (WeapClass=ObjectProperty'MultiGame.TeamVoicePack.Phrase')
MultiGame | xCTFGame | GameBaseEquipment[1] | VALUE_DIFF | (weapclass=class'Inventory.FootWeapon') | (WeapClass=FloatProperty'MultiGame.MpScoreBoard.PlayerFontLgYL')
MultiGame | xCTFGame | GameBaseEquipment[2] | VALUE_DIFF | (weapclass=class'Inventory.BatonWeapon') | (WeapClass=Class'Inventory.UrethraWeapon')
MultiGame | xCTFGame | GameBaseEquipment[3] | NOT_IN_ORIGINAL | (weapclass=class'Inventory.PistolWeapon') | 
MultiGame | xCTFGame | GameBaseEquipment[4] | VALUE_DIFF | (weapclass=class'Inventory.MachinegunWeapon') | (WeapClass=ObjectProperty'MultiGame.TeamVoicePack.Phrase')
MultiGame | xDMRoster | PawnClass | NOT_IN_ORIGINAL | class'MultiStuff.MpRobber' | 
MultiGame | xDMRoster | PlayerName | NOT_IN_ORIGINAL | "Robber" | 
MultiGame | xDMRoster | Orders | NOT_IN_ORIGINAL | ORDERS_Defend | 
MultiGame | xDMRoster | DefaultRosterEntry | VALUE_DIFF | RosterEntry'DMRosterEntryDefault' | RosterEntry'MultiGame.DMRosterEntryDefault'
MultiGame | xDMRoster | Roster | NOT_IN_ORIGINAL | (RosterEntry'DMRosterEntry0',RosterEntry'DMRosterEntry1',RosterEntry'DMRosterEntry2',RosterEntry'DMRosterEntry3',RosterEntry'DMRosterEntry4',RosterEntry'DMRosterEntry5',RosterEntry'DMRosterEntry6',RosterEntry'DMRosterEntry7',RosterEntry'DMRosterEntry8',RosterEntry'DMRosterEntry9',RosterEntry'DMRosterEntry10',RosterEntry'DMRosterEntry11',RosterEntry'DMRosterEntry12',RosterEntry'DMRosterEntry13',RosterEntry'DMRosterEntry14',RosterEntry'DMRosterEntry15') | 
MultiGame | xDeathMatch | GameBaseEquipment[0] | VALUE_DIFF | (weapclass=class'Inventory.UrethraWeapon') | (WeapClass=ObjectProperty'MultiGame.TeamVoicePack.Phrase')
MultiGame | xDeathMatch | GameBaseEquipment[1] | VALUE_DIFF | (weapclass=class'Inventory.FootWeapon') | (WeapClass=FloatProperty'MultiGame.MpScoreBoard.PlayerFontLgYL')
MultiGame | xDeathMatch | GameBaseEquipment[2] | VALUE_DIFF | (weapclass=class'Inventory.BatonWeapon') | (WeapClass=Class'Inventory.UrethraWeapon')
MultiGame | xDeathMatch | GameBaseEquipment[3] | NOT_IN_ORIGINAL | (weapclass=class'Inventory.PistolWeapon') | 
MultiGame | xGrabBag | GameBaseEquipment[0] | VALUE_DIFF | (weapclass=class'Inventory.UrethraWeapon') | (WeapClass=ObjectProperty'MultiGame.TeamVoicePack.Phrase')
MultiGame | xGrabBag | GameBaseEquipment[1] | VALUE_DIFF | (weapclass=class'Inventory.FootWeapon') | (WeapClass=FloatProperty'MultiGame.MpScoreBoard.PlayerFontLgYL')
MultiGame | xGrabBag | GameBaseEquipment[2] | VALUE_DIFF | (weapclass=class'Inventory.BatonWeapon') | (WeapClass=Class'Inventory.UrethraWeapon')
MultiGame | xGrabBag | GameBaseEquipment[3] | NOT_IN_ORIGINAL | (weapclass=class'Inventory.PistolWeapon') | 
MultiGame | xGrabBag | GameBaseEquipment[4] | VALUE_DIFF | (weapclass=class'Inventory.RadarInv') | (WeapClass=ObjectProperty'MultiGame.TeamVoicePack.Phrase')
MultiGame | xTeamGame | GameBaseEquipment[0] | VALUE_DIFF | (weapclass=class'Inventory.UrethraWeapon') | (WeapClass=ObjectProperty'MultiGame.TeamVoicePack.Phrase')
MultiGame | xTeamGame | GameBaseEquipment[1] | VALUE_DIFF | (weapclass=class'Inventory.FootWeapon') | (WeapClass=FloatProperty'MultiGame.MpScoreBoard.PlayerFontLgYL')
MultiGame | xTeamGame | GameBaseEquipment[2] | VALUE_DIFF | (weapclass=class'Inventory.BatonWeapon') | (WeapClass=Class'Inventory.UrethraWeapon')
MultiGame | xTeamGame | GameBaseEquipment[3] | NOT_IN_ORIGINAL | (weapclass=class'Inventory.PistolWeapon') | 
MultiStuff | MpBandmember | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_Jacket_Pants' | 
MultiStuff | MpBandmember | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_Jacket_Pants' | 
MultiStuff | MpBandmember | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MW__012__Avg_M_Jacket_Pants' | 
MultiStuff | MpBandmember | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MMA__016__AvgMale' | 
MultiStuff | MpBandmember | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpBandmember | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.LS_arms.LS_hands_band' | 
MultiStuff | MpBandmember | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MW__012__Avg_M_Jacket_Pants' | 
MultiStuff | MpBandmember | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMale' | 
MultiStuff | MpBandmember | Menuname | NOT_IN_ORIGINAL | "Bandmember" | 
MultiStuff | MpBum | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_Jacket_Pants' | 
MultiStuff | MpBum | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_Jacket_Pants' | 
MultiStuff | MpBum | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MB__014__Avg_M_Jacket_Pants' | 
MultiStuff | MpBum | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MBA__013__AvgBrotha' | 
MultiStuff | MpBum | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgBrotha' | 
MultiStuff | MpBum | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.LS_arms.LS_hands_bum' | 
MultiStuff | MpBum | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MB__014__Avg_M_Jacket_Pants' | 
MultiStuff | MpBum | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMale' | 
MultiStuff | MpBum | Menuname | NOT_IN_ORIGINAL | "Bum" | 
MultiStuff | MpButcher | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Pants' | 
MultiStuff | MpButcher | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
MultiStuff | MpButcher | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MW__056__Avg_M_SS_Pants' | 
MultiStuff | MpButcher | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__001__AvgMale' | 
MultiStuff | MpButcher | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpButcher | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_arms.SS_hands_butcher' | 
MultiStuff | MpButcher | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MW__056__Avg_M_SS_Pants' | 
MultiStuff | MpButcher | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMale' | 
MultiStuff | MpButcher | Menuname | NOT_IN_ORIGINAL | "Butcher" | 
MultiStuff | MpCop | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Pants' | 
MultiStuff | MpCop | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
MultiStuff | MpCop | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MW__038__Avg_M_SS_Pants' | 
MultiStuff | MpCop | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MMA__016__AvgMale' | 
MultiStuff | MpCop | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpCop | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_hands_cop' | 
MultiStuff | MpCop | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MW__038__Avg_M_SS_Pants' | 
MultiStuff | MpCop | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMaleCop' | 
MultiStuff | MpCop | Menuname | NOT_IN_ORIGINAL | "Cop" | 
MultiStuff | MpDude | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_Dude' | 
MultiStuff | MpDude | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Dude' | 
MultiStuff | MpDude | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Dude' | 
MultiStuff | MpDude | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgDude' | 
MultiStuff | MpDude | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.LS_arms.LS_hands_dude' | 
MultiStuff | MpDude | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Dude' | 
MultiStuff | MpDude | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogDude' | 
MultiStuff | MpDude | DudeSuicideSound | NOT_IN_ORIGINAL | Sound'DudeDialog.dude_iregretnothing' | 
MultiStuff | MpDude | Menuname | NOT_IN_ORIGINAL | "Postal Dude" | 
MultiStuff | MpFanatic | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_Dude' | 
MultiStuff | MpFanatic | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_Dude' | 
MultiStuff | MpFanatic | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MF__009__Avg_Dude' | 
MultiStuff | MpFanatic | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MFA__018__AvgFanatic' | 
MultiStuff | MpFanatic | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgFanatic' | 
MultiStuff | MpFanatic | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.LS_arms.LS_hands_fanatic' | 
MultiStuff | MpFanatic | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MF__009__Avg_Dude' | 
MultiStuff | MpFanatic | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogFanatic' | 
MultiStuff | MpFanatic | DudeSuicideSound | NOT_IN_ORIGINAL | Sound'HabibDialog.habib_imreadyformy' | 
MultiStuff | MpFanatic | Menuname | NOT_IN_ORIGINAL | "Fanatic" | 
MultiStuff | MpFemale | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Female.FWA__026__FemLH' | 
MultiStuff | MpFemale | HeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'heads.FemLH' | 
MultiStuff | MpFemale | dialogclass | NOT_IN_ORIGINAL | class'MpFemaleDialog' | 
MultiStuff | MpFemale | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.LS_arms.LS_hands_girl' | 
MultiStuff | MpFemale | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.BystandersF.FW__084__Fem_LS_Skirt' | 
MultiStuff | MpFemale | DudeSuicideSound | NOT_IN_ORIGINAL | Sound'WFemaleDialog.wf_postal_forgiveme' | 
MultiStuff | MpFemale | bIsFemale | NOT_IN_ORIGINAL | true | 
MultiStuff | MpFemale | MenuName | NOT_IN_ORIGINAL | "Girl" | 
MultiStuff | MpFemale | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'Characters.Fem_LS_Skirt' | 
MultiStuff | MpGary | StumpClass | NOT_IN_ORIGINAL | Class'StumpGary' | 
MultiStuff | MpGary | LimbClass | NOT_IN_ORIGINAL | Class'LimbGary' | 
MultiStuff | MpGary | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Gary_Characters.Mini_M_Jacket_Pants' | 
MultiStuff | MpGary | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Gary_Characters.Mini_M_Jacket_Pants' | 
MultiStuff | MpGary | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Gary' | 
MultiStuff | MpGary | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Gary' | 
MultiStuff | MpGary | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.Gary' | 
MultiStuff | MpGary | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.LS_arms.LS_hands_gary' | 
MultiStuff | MpGary | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Gary' | 
MultiStuff | MpGary | CoreMPMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'MP_Gary_Characters.anim_GaryMP' | 
MultiStuff | MpGary | CharacterType | NOT_IN_ORIGINAL | CHARACTER_Mini | 
MultiStuff | MpGary | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogGary' | 
MultiStuff | MpGary | DudeSuicideSound | NOT_IN_ORIGINAL | Sound'GaryDialog.gary_makesuremyass' | 
MultiStuff | MpGary | Menuname | NOT_IN_ORIGINAL | "Gary Coleman" | 
MultiStuff | MpGary | BaseEyeHeight | NOT_IN_ORIGINAL | +00025.000000 | 
MultiStuff | MpGary | EyeHeight | NOT_IN_ORIGINAL | +00025.000000 | 
MultiStuff | MpGimp | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_Gimp' | 
MultiStuff | MpGimp | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Gimp' | 
MultiStuff | MpGimp | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Gimp' | 
MultiStuff | MpGimp | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.Masked' | 
MultiStuff | MpGimp | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.LS_arms.LS_hands_gimp' | 
MultiStuff | MpGimp | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Gimp' | 
MultiStuff | MpGimp | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMale' | 
MultiStuff | MpGimp | Menuname | NOT_IN_ORIGINAL | "The Gimp" | 
MultiStuff | MpHabib | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Pants' | 
MultiStuff | MpHabib | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
MultiStuff | MpHabib | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Habib' | 
MultiStuff | MpHabib | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Habib' | 
MultiStuff | MpHabib | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpHabib | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_hands_habib' | 
MultiStuff | MpHabib | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Habib' | 
MultiStuff | MpHabib | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogHabib' | 
MultiStuff | MpHabib | DudeSuicideSound | NOT_IN_ORIGINAL | Sound'HabibDialog.habib_imreadyformy' | 
MultiStuff | MpHabib | Menuname | NOT_IN_ORIGINAL | "Habib" | 
MultiStuff | MpMenuPawn | Physics | NOT_IN_ORIGINAL | PHYS_None | 
MultiStuff | MpMenuPawn | bHidden | NOT_IN_ORIGINAL | true | 
MultiStuff | MpMilitary | StumpClass | NOT_IN_ORIGINAL | Class'StumpBigGuy' | 
MultiStuff | MpMilitary | LimbClass | NOT_IN_ORIGINAL | Class'LimbBigGuy' | 
MultiStuff | MpMilitary | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Big_M_LS_Pants' | 
MultiStuff | MpMilitary | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Big_M_LS_Pants' | 
MultiStuff | MpMilitary | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MM__074__Big_M_LS_Pants' | 
MultiStuff | MpMilitary | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__021__AvgMaleBig' | 
MultiStuff | MpMilitary | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMaleBig' | 
MultiStuff | MpMilitary | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.LS_arms.LS_hands_military' | 
MultiStuff | MpMilitary | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Dude' | 
MultiStuff | MpMilitary | Boltons[0] | NOT_IN_ORIGINAL | (bone="NODE_Parent",staticmesh=staticmesh'boltons.Swat_Helmet',skin=texture'BoltonSkins.Military_Helmet',bCanDrop=false,bAttachToHead=true) | 
MultiStuff | MpMilitary | Boltons[1] | NOT_IN_ORIGINAL | (bone="MALE01 spine1",staticmesh=staticmesh'boltons.Military_Pack') | 
MultiStuff | MpMilitary | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMaleMilitary' | 
MultiStuff | MpMilitary | Menuname | NOT_IN_ORIGINAL | "Military" | 
MultiStuff | MpParcelWorker | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Shorts' | 
MultiStuff | MpParcelWorker | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Shorts' | 
MultiStuff | MpParcelWorker | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MB__063__Avg_M_SS_Shorts' | 
MultiStuff | MpParcelWorker | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MBA__013__AvgBrotha' | 
MultiStuff | MpParcelWorker | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgBrotha' | 
MultiStuff | MpParcelWorker | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_arms.SS_hands_parcelworker' | 
MultiStuff | MpParcelWorker | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Dude' | 
MultiStuff | MpParcelWorker | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMale' | 
MultiStuff | MpParcelWorker | Menuname | NOT_IN_ORIGINAL | "Parcel Worker" | 
MultiStuff | MpPriest | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_Jacket_Pants' | 
MultiStuff | MpPriest | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_Jacket_Pants' | 
MultiStuff | MpPriest | Skins[0] | NOT_IN_ORIGINAL | Texture'Mp_Misc.priest_bling' | 
MultiStuff | MpPriest | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__007__AvgMale' | 
MultiStuff | MpPriest | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpPriest | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.LS_arms.LS_hands_priest' | 
MultiStuff | MpPriest | FootTexture | NOT_IN_ORIGINAL | Texture'Mp_Misc.priest_bling' | 
MultiStuff | MpPriest | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogPriest' | 
MultiStuff | MpPriest | DudeSuicideSound | NOT_IN_ORIGINAL | Sound'WMaleDialog.wm_postal_godsaidits' | 
MultiStuff | MpPriest | Menuname | NOT_IN_ORIGINAL | "Priest" | 
MultiStuff | MpRWSBryan | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Shorts' | 
MultiStuff | MpRWSBryan | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Shorts' | 
MultiStuff | MpRWSBryan | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Shorts' | 
MultiStuff | MpRWSBryan | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__021__AvgMaleBig' | 
MultiStuff | MpRWSBryan | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgBrotha' | 
MultiStuff | MpRWSBryan | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_arms.SS_hands_RWS' | 
MultiStuff | MpRWSBryan | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Pants' | 
MultiStuff | MpRWSBryan | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMale' | 
MultiStuff | MpRWSBryan | Menuname | NOT_IN_ORIGINAL | "RWS Bryan" | 
MultiStuff | MpRWSGeoff | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Shorts' | 
MultiStuff | MpRWSGeoff | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Shorts' | 
MultiStuff | MpRWSGeoff | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Shorts' | 
MultiStuff | MpRWSGeoff | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__035__AvgMale' | 
MultiStuff | MpRWSGeoff | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpRWSGeoff | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_arms.SS_hands_RWS' | 
MultiStuff | MpRWSGeoff | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Pants' | 
MultiStuff | MpRWSGeoff | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMale' | 
MultiStuff | MpRWSGeoff | Menuname | NOT_IN_ORIGINAL | "RWS Geoff" | 
MultiStuff | MpRWSJosh | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Pants' | 
MultiStuff | MpRWSJosh | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
MultiStuff | MpRWSJosh | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Pants' | 
MultiStuff | MpRWSJosh | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__004__AvgMale' | 
MultiStuff | MpRWSJosh | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpRWSJosh | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_arms.SS_hands_RWS' | 
MultiStuff | MpRWSJosh | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Pants' | 
MultiStuff | MpRWSJosh | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMale' | 
MultiStuff | MpRWSJosh | Menuname | NOT_IN_ORIGINAL | "RWS Josh" | 
MultiStuff | MpRWSMike | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Pants' | 
MultiStuff | MpRWSMike | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
MultiStuff | MpRWSMike | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Pants' | 
MultiStuff | MpRWSMike | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__007__AvgMale' | 
MultiStuff | MpRWSMike | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpRWSMike | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_arms.SS_hands_RWS' | 
MultiStuff | MpRWSMike | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Pants' | 
MultiStuff | MpRWSMike | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMale' | 
MultiStuff | MpRWSMike | Menuname | NOT_IN_ORIGINAL | "RWS Mike" | 
MultiStuff | MpRWSMikeJ | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Shorts' | 
MultiStuff | MpRWSMikeJ | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Shorts' | 
MultiStuff | MpRWSMikeJ | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Shorts' | 
MultiStuff | MpRWSMikeJ | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__006__AvgMale' | 
MultiStuff | MpRWSMikeJ | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpRWSMikeJ | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_arms.SS_hands_RWS' | 
MultiStuff | MpRWSMikeJ | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Pants' | 
MultiStuff | MpRWSMikeJ | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMale' | 
MultiStuff | MpRWSMikeJ | Menuname | NOT_IN_ORIGINAL | "RWS MikeJ" | 
MultiStuff | MpRWSNathan | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Shorts' | 
MultiStuff | MpRWSNathan | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Shorts' | 
MultiStuff | MpRWSNathan | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Shorts' | 
MultiStuff | MpRWSNathan | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__008__AvgMale' | 
MultiStuff | MpRWSNathan | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpRWSNathan | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_arms.SS_hands_RWS' | 
MultiStuff | MpRWSNathan | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Pants' | 
MultiStuff | MpRWSNathan | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMale' | 
MultiStuff | MpRWSNathan | Menuname | NOT_IN_ORIGINAL | "RWS Nathan" | 
MultiStuff | MpRWSSteve | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Pants' | 
MultiStuff | MpRWSSteve | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
MultiStuff | MpRWSSteve | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Pants' | 
MultiStuff | MpRWSSteve | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__010__AvgMale' | 
MultiStuff | MpRWSSteve | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpRWSSteve | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_arms.SS_hands_RWS' | 
MultiStuff | MpRWSSteve | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Pants' | 
MultiStuff | MpRWSSteve | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMale' | 
MultiStuff | MpRWSSteve | Menuname | NOT_IN_ORIGINAL | "RWS Steve" | 
MultiStuff | MpRWSTimb | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Pants' | 
MultiStuff | MpRWSTimb | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
MultiStuff | MpRWSTimb | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Pants' | 
MultiStuff | MpRWSTimb | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__011__AvgMale' | 
MultiStuff | MpRWSTimb | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpRWSTimb | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_arms.SS_hands_RWS' | 
MultiStuff | MpRWSTimb | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Pants' | 
MultiStuff | MpRWSTimb | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMale' | 
MultiStuff | MpRWSTimb | Menuname | NOT_IN_ORIGINAL | "RWS Timb" | 
MultiStuff | MpRWSVince | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Pants' | 
MultiStuff | MpRWSVince | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
MultiStuff | MpRWSVince | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Pants' | 
MultiStuff | MpRWSVince | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Vince' | 
MultiStuff | MpRWSVince | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpRWSVince | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_arms.SS_hands_RWS' | 
MultiStuff | MpRWSVince | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.RWS_Pants' | 
MultiStuff | MpRWSVince | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogVince' | 
MultiStuff | MpRWSVince | DudeSuicideSound | NOT_IN_ORIGINAL | Sound'VinceDialog.vince_nothingpersonal' | 
MultiStuff | MpRWSVince | Menuname | NOT_IN_ORIGINAL | "RWS Vince" | 
MultiStuff | MpRedneck | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Pants' | 
MultiStuff | MpRedneck | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
MultiStuff | MpRedneck | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MW__055__Avg_M_SS_Pants' | 
MultiStuff | MpRedneck | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__009__AvgMale' | 
MultiStuff | MpRedneck | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpRedneck | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_arms.SS_hands_redneck' | 
MultiStuff | MpRedneck | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MW__055__Avg_M_SS_Pants' | 
MultiStuff | MpRedneck | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogRedneck' | 
MultiStuff | MpRedneck | DudeSuicideSound | NOT_IN_ORIGINAL | Sound'RedneckDialog.redneck_realdaddy' | 
MultiStuff | MpRedneck | Menuname | NOT_IN_ORIGINAL | "Redneck" | 
MultiStuff | MpRobber | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_Jacket_Pants' | 
MultiStuff | MpRobber | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_Jacket_Pants' | 
MultiStuff | MpRobber | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MM__018__Avg_M_Jacket_Pants' | 
MultiStuff | MpRobber | HeadSkin | NOT_IN_ORIGINAL | Texture'Mp_Misc.Robber_red' | 
MultiStuff | MpRobber | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.Masked' | 
MultiStuff | MpRobber | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.LS_hands_robber' | 
MultiStuff | MpRobber | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MM__018__Avg_M_Jacket_Pants' | 
MultiStuff | MpRobber | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogRobber' | 
MultiStuff | MpRobber | Menuname | NOT_IN_ORIGINAL | "Robber" | 
MultiStuff | MpSWAT | StumpClass | NOT_IN_ORIGINAL | Class'StumpBigGuy' | 
MultiStuff | MpSWAT | LimbClass | NOT_IN_ORIGINAL | Class'LimbBigGuy' | 
MultiStuff | MpSWAT | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Big_M_LS_Pants' | 
MultiStuff | MpSWAT | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Big_M_LS_Pants' | 
MultiStuff | MpSWAT | Skins[0] | NOT_IN_ORIGINAL | Texture'Mp_Misc.Mp_swat' | 
MultiStuff | MpSWAT | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Robber' | 
MultiStuff | MpSWAT | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.Masked' | 
MultiStuff | MpSWAT | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.LS_arms.LS_hands_swat' | 
MultiStuff | MpSWAT | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Dude' | 
MultiStuff | MpSWAT | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMaleMilitary' | 
MultiStuff | MpSWAT | Menuname | NOT_IN_ORIGINAL | "SWAT" | 
MultiStuff | MpUncleDave | Mesh | NOT_IN_ORIGINAL | Mesh'MP_Characters.Avg_M_SS_Pants' | 
MultiStuff | MpUncleDave | CoreSPMesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
MultiStuff | MpUncleDave | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.UncleDave' | 
MultiStuff | MpUncleDave | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.UncleDave' | 
MultiStuff | MpUncleDave | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
MultiStuff | MpUncleDave | HandsTexture | NOT_IN_ORIGINAL | Texture'MP_FPArms.SS_arms.SS_hands_uncledave' | 
MultiStuff | MpUncleDave | FootTexture | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.UncleDave' | 
MultiStuff | MpUncleDave | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMale' | 
MultiStuff | MpUncleDave | Menuname | NOT_IN_ORIGINAL | "Uncle Dave" | 
MultiStuff | xMpPawn | bNoDismemberment | NOT_IN_ORIGINAL | true | 
MultiStuff | xMpPawn | ControllerClass | NOT_IN_ORIGINAL | class'MultiBase.BotAdvanced' | 
MultiStuff | xMpPawn | GameObjOffset | NOT_IN_ORIGINAL | (x=0,Y=0,Z=0) | 
MultiStuff | xMpPawn | GameObjRot | NOT_IN_ORIGINAL | (Pitch=0,Yaw=0,Roll=0) | 
MultiStuff | xMpPawn | MaxFallSpeed | NOT_IN_ORIGINAL | 2000 | 
MultiStuff | xMpPawn | DudeSuicideSound | NOT_IN_ORIGINAL | Sound'WMaleDialog.wm_postal_forgiveme' | 
MultiStuff | xMpPawn | CrouchHeight | NOT_IN_ORIGINAL | +52.0 | 
MultiStuff | xMpPawn | CrouchRadius | NOT_IN_ORIGINAL | +25.0 | 
MultiStuff | xMpPawn | CarcassCollisionHeight | NOT_IN_ORIGINAL | 35.00000 | 
MultiStuff | xMpPawn | HeadClass | NOT_IN_ORIGINAL | class'MPHead' | 
MultiStuff | xMpPawnSS | bShortSleeves | NOT_IN_ORIGINAL | true | 
MultiStuff | xMpPawnSS | HandsClass | NOT_IN_ORIGINAL | class'Inventory.HandsWeaponSS' | 
P2R | CarExplodable_CC | KFriction | NOT_IN_ORIGINAL | 0.970000 | 
P2R | CarExplodable_CC | KImpactThreshold | NOT_IN_ORIGINAL | 600.000000 | 
P2R | CarExplodable_CC | Name | NOT_IN_ORIGINAL | "KarmaParams0" | 
P2R | CarExplodable_Taxi | KFriction | NOT_IN_ORIGINAL | 0.970000 | 
P2R | CarExplodable_Taxi | KImpactThreshold | NOT_IN_ORIGINAL | 600.000000 | 
P2R | CarExplodable_Taxi | Name | NOT_IN_ORIGINAL | "KarmaParams0" | 
P2R | ProtestSign | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
People | BankRobber | ActorID | NOT_IN_ORIGINAL | "Robber" | 
People | BankRobber | PainThreshold | NOT_IN_ORIGINAL | 1.0 | 
People | BankRobber | Cajones | NOT_IN_ORIGINAL | 1.0 | 
People | BankRobber | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MM__018__Avg_M_Jacket_Pants' | 
People | BankRobber | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_Jacket_Pants' | 
People | BankRobber | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Robber' | 
People | BankRobber | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.Masked' | 
People | BankRobber | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.ShotgunWeapon') | 
People | BankRobber | ControllerClass | NOT_IN_ORIGINAL | class'RobberController' | 
People | BankRobber | StartWeapon_Group | NOT_IN_ORIGINAL | -1 | 
People | BankRobber | StartWeapon_Offset | NOT_IN_ORIGINAL | -1 | 
People | CowPawn | StoppedRotationRate | NOT_IN_ORIGINAL | (Pitch=0,Yaw=0,Roll=0) | 
People | ElephantPawn | StoppedRotationRate | NOT_IN_ORIGINAL | (Pitch=0,Yaw=0,Roll=0) | 
People | Gary | ActorID | NOT_IN_ORIGINAL | "Gary" | 
People | Gary | Mesh | NOT_IN_ORIGINAL | Mesh'Gary_Characters.Mini_M_Jacket_Pants' | 
People | Gary | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Gary' | 
People | Gary | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Gary' | 
People | Gary | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.Gary' | 
People | Gary | CharacterType | NOT_IN_ORIGINAL | CHARACTER_Mini | 
People | Gary | CoreMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'Gary_Characters.animMini' | 
People | Gary | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogGary' | 
People | Gary | PeeBody | NOT_IN_ORIGINAL | class'UrineSmallBodyDrip' | 
People | Gary | GasBody | NOT_IN_ORIGINAL | class'GasSmallBodyDrip' | 
People | Gary | bPersistent | NOT_IN_ORIGINAL | true | 
People | Gary | bKeepForMovie | NOT_IN_ORIGINAL | true | 
People | Gary | AnimGroupUsed | NOT_IN_ORIGINAL | -1 | 
People | Gary | ControllerClass | NOT_IN_ORIGINAL | class'GaryController' | 
People | Gary | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.MachinegunWeapon') | 
People | Gary | BaseEquipment[1] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.GrenadeWeapon') | 
People | Gary | BaseEquipment[2] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.GaryBookInv') | 
People | Gary | WeapChangeDist | NOT_IN_ORIGINAL | 800 | 
People | Gary | DamageMult | NOT_IN_ORIGINAL | 2.0 | 
People | Gary | Psychic | NOT_IN_ORIGINAL | 1.0 | 
People | Gary | Champ | NOT_IN_ORIGINAL | 0.9 | 
People | Gary | Cajones | NOT_IN_ORIGINAL | 1.0 | 
People | Gary | Temper | NOT_IN_ORIGINAL | 1.0 | 
People | Gary | Glaucoma | NOT_IN_ORIGINAL | 0.5 | 
People | Gary | Twitch | NOT_IN_ORIGINAL | 1.0 | 
People | Gary | TwitchFar | NOT_IN_ORIGINAL | 3.5 | 
People | Gary | Rat | NOT_IN_ORIGINAL | 0.1 | 
People | Gary | PainThreshold | NOT_IN_ORIGINAL | 1.0 | 
People | Gary | Reactivity | NOT_IN_ORIGINAL | 0.5 | 
People | Gary | Confidence | NOT_IN_ORIGINAL | 1.0 | 
People | Gary | Curiosity | NOT_IN_ORIGINAL | 0.5 | 
People | Gary | Patience | NOT_IN_ORIGINAL | 0.5 | 
People | Gary | WillDodge | NOT_IN_ORIGINAL | 0.5 | 
People | Gary | WillKneel | NOT_IN_ORIGINAL | 0.05 | 
People | Gary | WillUseCover | NOT_IN_ORIGINAL | 0.9 | 
People | Gary | Talkative | NOT_IN_ORIGINAL | 0.2 | 
People | Gary | Stomach | NOT_IN_ORIGINAL | 1.0 | 
People | Gary | VoicePitch | NOT_IN_ORIGINAL | 1.0 | 
People | Gary | TalkWhileFighting | NOT_IN_ORIGINAL | 0.5 | 
People | Gary | TalkBeforeFighting | NOT_IN_ORIGINAL | 1.0 | 
People | Gary | HealthMax | NOT_IN_ORIGINAL | 550.0 | 
People | Gary | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.05 | 
People | Gary | TakesRifleHeadShot | NOT_IN_ORIGINAL | 0.35 | 
People | Gary | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.15 | 
People | Gary | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.25 | 
People | Gary | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.25 | 
People | Gary | TakesShockerDamage | NOT_IN_ORIGINAL | 0.1 | 
People | Gary | TakesPistolHeadShot | NOT_IN_ORIGINAL | 0.25 | 
People | Gary | TakesMachinegunDamage | NOT_IN_ORIGINAL | 0.3 | 
People | Gary | TakesChemDamage | NOT_IN_ORIGINAL | 0.1 | 
People | Gary | StumpClass | NOT_IN_ORIGINAL | Class'StumpGary' | 
People | Gary | LimbClass | NOT_IN_ORIGINAL | Class'LimbGary' | 
People | Gary | AW_SPMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'AWGary_Characters.animMini_AW' | 
People | Gary | HEAD_RATIO_OF_FULL_HEIGHT | NOT_IN_ORIGINAL | 0.1 | 
People | Gary | PLAnims_Mini | NOT_IN_ORIGINAL | MeshAnimation'Gary_Characters.animMini_PL' | 
People | Gary | PLAnims | NOT_IN_ORIGINAL | MeshAnimation'Gary_Characters.animMini_PL' | 
People | Gary | PLAnims_Fat | NOT_IN_ORIGINAL | MeshAnimation'Gary_Characters.animMini_PL' | 
People | Gimp_AMW | ActorID | NOT_IN_ORIGINAL | "Gimp" | 
People | Gimp_AMW | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_Gimp' | 
People | Gimp_AMW | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Gimp' | 
People | Gimp_AMW | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Gimp' | 
People | Gimp_AMW | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.Masked' | 
People | Gimp_AMW | Beg | NOT_IN_ORIGINAL | 1.0 | 
People | Gimp_AMW | PainThreshold | NOT_IN_ORIGINAL | 1.0 | 
People | Gimp_AMW | Stomach | NOT_IN_ORIGINAL | 1.0 | 
People | Gimp_AMW | ControllerClass | NOT_IN_ORIGINAL | class'GimpController' | 
People | JunkyardGuy | ActorID | NOT_IN_ORIGINAL | "JunkyardGuy" | 
People | JunkyardGuy | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Fat_M_SS_Pants' | 
People | JunkyardGuy | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.MM__107__Fat_M_SS_Pants' | 
People | JunkyardGuy | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Male.MMF__024__FatMale' | 
People | JunkyardGuy | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.FatMale' | 
People | JunkyardGuy | bIsFat | NOT_IN_ORIGINAL | true | 
People | JunkyardGuy | bPersistent | NOT_IN_ORIGINAL | true | 
People | JunkyardGuy | bKeepForMovie | NOT_IN_ORIGINAL | true | 
People | JunkyardGuy | ControllerClass | NOT_IN_ORIGINAL | class'JunkyardController' | 
People | JunkyardGuy | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.ShotgunWeapon') | 
People | JunkyardGuy | bFriendWithAuthority | NOT_IN_ORIGINAL | true | 
People | JunkyardGuy | HealthMax | NOT_IN_ORIGINAL | 200 | 
People | JunkyardGuy | PainThreshold | NOT_IN_ORIGINAL | 0.95 | 
People | JunkyardGuy | Rebel | NOT_IN_ORIGINAL | 1.0 | 
People | JunkyardGuy | Cajones | NOT_IN_ORIGINAL | 1.0 | 
People | JunkyardGuy | Stomach | NOT_IN_ORIGINAL | 0.95 | 
People | JunkyardGuy | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.1 | 
People | JunkyardGuy | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
People | JunkyardGuy | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.3 | 
People | JunkyardGuy | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.35 | 
People | JunkyardGuy | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.35 | 
People | JunkyardGuy | TakesShockerDamage | NOT_IN_ORIGINAL | 0.1 | 
People | JunkyardGuy | TakesPistolHeadShot | NOT_IN_ORIGINAL | 1.0 | 
People | Krotchy | ActorID | NOT_IN_ORIGINAL | "Krotchy" | 
People | Krotchy | Mesh | NOT_IN_ORIGINAL | Mesh'Krotchy_Characters.Krotchy' | 
People | Krotchy | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Krotchy' | 
People | Krotchy | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MBA__013__AvgBrotha' | 
People | Krotchy | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgBrotha' | 
People | Krotchy | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogKrotchy' | 
People | Krotchy | bPersistent | NOT_IN_ORIGINAL | true | 
People | Krotchy | bKeepForMovie | NOT_IN_ORIGINAL | true | 
People | Krotchy | AnimGroupUsed | NOT_IN_ORIGINAL | -1 | 
People | Krotchy | ControllerClass | NOT_IN_ORIGINAL | class'KrotchyController' | 
People | Krotchy | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.ShotgunWeapon') | 
People | Krotchy | BaseEquipment[1] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.LauncherWeapon') | 
People | Krotchy | BaseEquipment[2] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.KrotchyInv') | 
People | Krotchy | bAdvancedFiring | NOT_IN_ORIGINAL | true | 
People | Krotchy | WeapChangeDist | NOT_IN_ORIGINAL | 500 | 
People | Krotchy | bFriendWithAuthority | NOT_IN_ORIGINAL | true | 
People | Krotchy | Psychic | NOT_IN_ORIGINAL | 1.0 | 
People | Krotchy | Champ | NOT_IN_ORIGINAL | 0.9 | 
People | Krotchy | Cajones | NOT_IN_ORIGINAL | 1.0 | 
People | Krotchy | Temper | NOT_IN_ORIGINAL | 1.0 | 
People | Krotchy | Glaucoma | NOT_IN_ORIGINAL | 0.4 | 
People | Krotchy | Twitch | NOT_IN_ORIGINAL | 1.0 | 
People | Krotchy | TwitchFar | NOT_IN_ORIGINAL | 3.0 | 
People | Krotchy | Rat | NOT_IN_ORIGINAL | 0.1 | 
People | Krotchy | PainThreshold | NOT_IN_ORIGINAL | 1.0 | 
People | Krotchy | Reactivity | NOT_IN_ORIGINAL | 0.5 | 
People | Krotchy | Confidence | NOT_IN_ORIGINAL | 1.0 | 
People | Krotchy | Curiosity | NOT_IN_ORIGINAL | 0.5 | 
People | Krotchy | Patience | NOT_IN_ORIGINAL | 0.5 | 
People | Krotchy | WillDodge | NOT_IN_ORIGINAL | 0.1 | 
People | Krotchy | WillKneel | NOT_IN_ORIGINAL | 0.05 | 
People | Krotchy | WillUseCover | NOT_IN_ORIGINAL | 0.1 | 
People | Krotchy | Talkative | NOT_IN_ORIGINAL | 0.2 | 
People | Krotchy | Stomach | NOT_IN_ORIGINAL | 1.0 | 
People | Krotchy | VoicePitch | NOT_IN_ORIGINAL | 1.0 | 
People | Krotchy | TalkWhileFighting | NOT_IN_ORIGINAL | 0.4 | 
People | Krotchy | TalkBeforeFighting | NOT_IN_ORIGINAL | 1.0 | 
People | Krotchy | HealthMax | NOT_IN_ORIGINAL | 500.0 | 
People | Krotchy | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.5 | 
People | Krotchy | bNoDismemberment | NOT_IN_ORIGINAL | True | 
People | Kumquat | ActorID | NOT_IN_ORIGINAL | "Terrorist" | 
People | Kumquat | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Kumquat' | 
People | Kumquat | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Fem_LS_Skirt' | 
People | Kumquat | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Kumquat' | 
People | Kumquat | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.FemSHcropped' | 
People | Kumquat | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.PistolWeapon') | 
People | Kumquat | ControllerClass | NOT_IN_ORIGINAL | class'KumquatController' | 
People | Kumquat | Gang | NOT_IN_ORIGINAL | "Kumquat" | 
People | Kumquat | bIsFemale | NOT_IN_ORIGINAL | true | 
People | Kumquat | bIsHindu | NOT_IN_ORIGINAL | true | 
People | Kumquat | Boltons[0] | NOT_IN_ORIGINAL | (bone="NODE_Parent",staticmesh=staticmesh'boltons.Burka_Mask_Sara',bCanDrop=false,bAttachToHead=true) | 
People | Librarian_AFW | ActorID | NOT_IN_ORIGINAL | "Librarian" | 
People | Librarian_AFW | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Fem_LS_Skirt' | 
People | Librarian_AFW | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.FW__093__Fem_LS_Skirt' | 
People | Librarian_AFW | bIsFemale | NOT_IN_ORIGINAL | true | 
People | Librarian_AFW | bInnocent | NOT_IN_ORIGINAL | true | 
People | PostalDude | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_Dude' | 
People | PostalDude | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Dude' | 
People | PostalDude | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Dude' | 
People | PostalDude | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgDude' | 
People | PostalDude | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogDude' | 
People | PostalDudeNPC | ActorID | NOT_IN_ORIGINAL | "Dude" | 
People | PostalDudeNPC | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_Dude' | 
People | PostalDudeNPC | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Dude' | 
People | PostalDudeNPC | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogDudeNPC' | 
People | PostalDudeNPC | ADJUST_RELATIVE_HEAD_Y | NOT_IN_ORIGINAL | -2 | 
People | PostalDudeNPC | HeadClass | NOT_IN_ORIGINAL | Class'AWDudeHead' | 
People | PostalDudeNPC | HeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Special.Dude_AW' | 
People | PostalDudeNPC | PostInjuryHeadSkin | NOT_IN_ORIGINAL | Texture'AW_Characters.Special.Dude_AW_Bandage' | 
People | PostalDudeNPC | HeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'MoreHeads.AW_Dude' | 
People | PostalDudeNPC | bNoChamelBoltons | NOT_IN_ORIGINAL | true | 
People | PostalDudeNPC | bIsTrained | NOT_IN_ORIGINAL | true | 
People | PostalDudeNPC | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.PistolWeapon') | 
People | PostalDudeNPC | BaseEquipment[1] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.MachinegunWeapon') | 
People | PostalDudeNPC | bPlayerIsEnemy | NOT_IN_ORIGINAL | True | 
People | PostalDudeNPC | Gang | NOT_IN_ORIGINAL | "DudeClones" | 
People | PostalDudeNPC | HealthMax | NOT_IN_ORIGINAL | 200 | 
People | PostalDudeNPC | PainThreshold | NOT_IN_ORIGINAL | 1.0 | 
People | PostalDudeNPC | Rebel | NOT_IN_ORIGINAL | 1.0 | 
People | PostalDudeNPC | DamageMult | NOT_IN_ORIGINAL | 2.5 | 
People | PostalDudeNPC | Cajones | NOT_IN_ORIGINAL | 1.0 | 
People | PostalDudeNPC | Stomach | NOT_IN_ORIGINAL | 1.0 | 
People | PostalDudeNPC | Psychic | NOT_IN_ORIGINAL | 0.4 | 
People | PostalDudeNPC | Glaucoma | NOT_IN_ORIGINAL | 0.3 | 
People | PostalDudeNPC | FriendDamageThreshold | NOT_IN_ORIGINAL | 170 | 
People | PostalDudeNPC | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.25 | 
People | PostalDudeNPC | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.35 | 
People | PostalDudeNPC | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.4 | 
People | PostalDudeNPC | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.5 | 
People | PostalDudeNPC | TakesShockerDamage | NOT_IN_ORIGINAL | 0.3 | 
People | PostalDudeNPC | TakesChemDamage | NOT_IN_ORIGINAL | 0.6 | 
People | PostalDudeNPC | TakesPistolHeadShot | NOT_IN_ORIGINAL | 0.25 | 
People | PostalDudeNPC | BlockMeleeFreq | NOT_IN_ORIGINAL | 1.0 | 
People | Priest_AMW | ActorID | NOT_IN_ORIGINAL | "Priest" | 
People | Priest_AMW | VoicePitch | NOT_IN_ORIGINAL | 1.0 | 
People | Priest_AMW | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Priest' | 
People | Priest_AMW | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_Jacket_Pants' | 
People | Priest_AMW | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__007__AvgMale' | 
People | Priest_AMW | ControllerClass | NOT_IN_ORIGINAL | class'PriestController' | 
People | Priest_AMW | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogPriest' | 
People | RWSBryan | ActorID | NOT_IN_ORIGINAL | "Bryan" | 
People | RWSBryan | HeadScale | NOT_IN_ORIGINAL | (X=0.95,Y=1.0,Z=1.0) | 
People | RWSBryan | ChameleonSkins[2] | NOT_IN_ORIGINAL | "ChameleonSkins2.RWS.MW__206__Avg_M_SS_Shorts" | 
People | RWSBryan | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__021__AvgMaleBig' | 
People | RWSBryan | bNoChamelBoltons | NOT_IN_ORIGINAL | true | 
People | RWSGeoff | ActorID | NOT_IN_ORIGINAL | "Geoff" | 
People | RWSGeoff | ChameleonSkins[2] | NOT_IN_ORIGINAL | "ChameleonSkins2.RWS.MW__206__Avg_M_SS_Shorts" | 
People | RWSGeoff | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__035__AvgMale' | 
People | RWSGeoff | bNoChamelBoltons | NOT_IN_ORIGINAL | true | 
People | RWSJosh | ActorID | NOT_IN_ORIGINAL | "Josh" | 
People | RWSJosh | HeadScale | NOT_IN_ORIGINAL | (X=0.95,Y=1.0,Z=1.0) | 
People | RWSJosh | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__004__AvgMale' | 
People | RWSJosh | bNoChamelBoltons | NOT_IN_ORIGINAL | true | 
People | RWSMike | ActorID | NOT_IN_ORIGINAL | "Mike" | 
People | RWSMike | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__007__AvgMale' | 
People | RWSMike | bNoChamelBoltons | NOT_IN_ORIGINAL | true | 
People | RWSMikeJ | ActorID | NOT_IN_ORIGINAL | "MikeJ" | 
People | RWSMikeJ | UseChance | NOT_IN_ORIGINAL | 1.0 | 
People | RWSMikeJ | Tag | NOT_IN_ORIGINAL | "Costume" | 
People | RWSMikeJ | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__006__AvgMale' | 
People | RWSMikeJ | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
People | RWSMikeJ | ValidHoliday | NOT_IN_ORIGINAL | "SeasonalHalloween" | 
People | RWSMikeJ | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogMikeJ' | 
People | RWSMikeJ | VoicePitch | NOT_IN_ORIGINAL | 1.0 | 
People | RWSMikeJ | ChameleonSkins[2] | NOT_IN_ORIGINAL | "ChameleonSkins2.RWS.MW__206__Avg_M_SS_Shorts" | 
People | RWSMikeJ | ControllerClass | NOT_IN_ORIGINAL | class'RWSMikeJController' | 
People | RWSNathan | ActorID | NOT_IN_ORIGINAL | "Nathan" | 
People | RWSNathan | HeadScale | NOT_IN_ORIGINAL | (X=0.95,Y=1.0,Z=1.0) | 
People | RWSNathan | Conscience | NOT_IN_ORIGINAL | 1.0 | 
People | RWSNathan | PainThreshold | NOT_IN_ORIGINAL | 1.0 | 
People | RWSNathan | Talkative | NOT_IN_ORIGINAL | 0.5 | 
People | RWSNathan | DonutLove | NOT_IN_ORIGINAL | 1.0 | 
People | RWSNathan | VoicePitch | NOT_IN_ORIGINAL | 0.95 | 
People | RWSNathan | Twitch | NOT_IN_ORIGINAL | 1.7 | 
People | RWSNathan | ChameleonSkins[2] | NOT_IN_ORIGINAL | "ChameleonSkins2.RWS.MW__206__Avg_M_SS_Shorts" | 
People | RWSNathan | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__008__AvgMale' | 
People | RWSNathan | bNoChamelBoltons | NOT_IN_ORIGINAL | true | 
People | RWSSteve | ActorID | NOT_IN_ORIGINAL | "Steve" | 
People | RWSSteve | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__010__AvgMale' | 
People | RWSSteve | bNoChamelBoltons | NOT_IN_ORIGINAL | true | 
People | RWSTimb | ActorID | NOT_IN_ORIGINAL | "Tim" | 
People | RWSTimb | HeadScale | NOT_IN_ORIGINAL | (X=0.9,Y=1.0,Z=1.0) | 
People | RWSTimb | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.MWA__011__AvgMale' | 
People | RWSTimb | bNoChamelBoltons | NOT_IN_ORIGINAL | true | 
People | RWSVince | ActorID | NOT_IN_ORIGINAL | "Vince" | 
People | RWSVince | bPersistent | NOT_IN_ORIGINAL | true | 
People | RWSVince | bKeepForMovie | NOT_IN_ORIGINAL | true | 
People | RWSVince | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Vince' | 
People | RWSVince | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
People | RWSVince | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogVince' | 
People | RWSVince | ControllerClass | NOT_IN_ORIGINAL | class'VinceController' | 
People | RWSVince | VoicePitch | NOT_IN_ORIGINAL | 1.0 | 
People | RWSVince | Rebel | NOT_IN_ORIGINAL | 1.0 | 
People | RWSVince | bNoChamelBoltons | NOT_IN_ORIGINAL | true | 
People | Shopkeeper_AMH | ActorID | NOT_IN_ORIGINAL | "Shopkeeper" | 
People | Shopkeeper_AMH | bPersistent | NOT_IN_ORIGINAL | true | 
People | Shopkeeper_AMH | bKeepForMovie | NOT_IN_ORIGINAL | true | 
People | Shopkeeper_AMH | bFriendWithAuthority | NOT_IN_ORIGINAL | true | 
People | Shopkeeper_AMH | Psychic | NOT_IN_ORIGINAL | 1.0 | 
People | Shopkeeper_AMH | Champ | NOT_IN_ORIGINAL | 0.9 | 
People | Shopkeeper_AMH | Cajones | NOT_IN_ORIGINAL | 1.0 | 
People | Shopkeeper_AMH | Temper | NOT_IN_ORIGINAL | 1.0 | 
People | Shopkeeper_AMH | Glaucoma | NOT_IN_ORIGINAL | 0.7 | 
People | Shopkeeper_AMH | Twitch | NOT_IN_ORIGINAL | 1.0 | 
People | Shopkeeper_AMH | Rat | NOT_IN_ORIGINAL | 0.1 | 
People | Shopkeeper_AMH | PainThreshold | NOT_IN_ORIGINAL | 1.0 | 
People | Shopkeeper_AMH | Reactivity | NOT_IN_ORIGINAL | 0.5 | 
People | Shopkeeper_AMH | Confidence | NOT_IN_ORIGINAL | 1.0 | 
People | Shopkeeper_AMH | Curiosity | NOT_IN_ORIGINAL | 0.5 | 
People | Shopkeeper_AMH | Patience | NOT_IN_ORIGINAL | 0.5 | 
People | Shopkeeper_AMH | WillDodge | NOT_IN_ORIGINAL | 0.1 | 
People | Shopkeeper_AMH | WillKneel | NOT_IN_ORIGINAL | 0.05 | 
People | Shopkeeper_AMH | WillUseCover | NOT_IN_ORIGINAL | 0.1 | 
People | Shopkeeper_AMH | Talkative | NOT_IN_ORIGINAL | 0.2 | 
People | Shopkeeper_AMH | Stomach | NOT_IN_ORIGINAL | 1.0 | 
People | Shopkeeper_AMH | VoicePitch | NOT_IN_ORIGINAL | 1.0 | 
People | Shopkeeper_AMH | TalkWhileFighting | NOT_IN_ORIGINAL | 0.25 | 
People | Shopkeeper_AMH | TalkBeforeFighting | NOT_IN_ORIGINAL | 1.0 | 
People | Shopkeeper_AMH | HealthMax | NOT_IN_ORIGINAL | 175.0 | 
People | Shopkeeper_AMH | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
People | Shopkeeper_AMH | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Habib' | 
People | Shopkeeper_AMH | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.Habib' | 
People | Shopkeeper_AMH | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
People | Shopkeeper_AMH | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogHabib' | 
People | Shopkeeper_AMH | bIsHindu | NOT_IN_ORIGINAL | true | 
People | Shopkeeper_AMH | ControllerClass | NOT_IN_ORIGINAL | class'HabibController' | 
People | Shopkeeper_AMH | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.MachinegunWeapon') | 
People | Shopkeeper_AMH | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.15 | 
People | Shopkeeper_AMH | TakesRifleHeadShot | NOT_IN_ORIGINAL | 1.0 | 
People | Shopkeeper_AMH | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.25 | 
People | Shopkeeper_AMH | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.3 | 
People | Shopkeeper_AMH | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.4 | 
People | Shopkeeper_AMH | TakesShockerDamage | NOT_IN_ORIGINAL | 0.1 | 
People | Shopkeeper_AMH | TakesChemDamage | NOT_IN_ORIGINAL | 0.5 | 
People | UncleDave | ActorID | NOT_IN_ORIGINAL | "UncleDave" | 
People | UncleDave | Mesh | NOT_IN_ORIGINAL | Mesh'Characters.Avg_M_SS_Pants' | 
People | UncleDave | Skins[0] | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.UncleDave' | 
People | UncleDave | HeadSkin | NOT_IN_ORIGINAL | Texture'ChamelHeadSkins.Special.UncleDave' | 
People | UncleDave | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.AvgMale' | 
People | UncleDave | bPersistent | NOT_IN_ORIGINAL | true | 
People | UncleDave | bKeepForMovie | NOT_IN_ORIGINAL | true | 
People | UncleDave | bUseForErrands | NOT_IN_ORIGINAL | true | 
People | UncleDave | ControllerClass | NOT_IN_ORIGINAL | class'DaveController' | 
People | UncleDave | bIsTrained | NOT_IN_ORIGINAL | true | 
People | UncleDave | BlockMeleeFreq | NOT_IN_ORIGINAL | 0.75 | 
People | UncleDave | BaseEquipment[0] | NOT_IN_ORIGINAL | (weaponclass=class'Inventory.ShotgunWeapon') | 
People | UncleDave | bPlayerIsFriend | NOT_IN_ORIGINAL | true | 
People | UncleDave | Gang | NOT_IN_ORIGINAL | "DaveGang" | 
People | UncleDave | HealthMax | NOT_IN_ORIGINAL | 200 | 
People | UncleDave | PainThreshold | NOT_IN_ORIGINAL | 0.95 | 
People | UncleDave | VoicePitch | NOT_IN_ORIGINAL | 1.15 | 
People | UncleDave | Rebel | NOT_IN_ORIGINAL | 1.0 | 
People | UncleDave | Cajones | NOT_IN_ORIGINAL | 1.0 | 
People | UncleDave | Stomach | NOT_IN_ORIGINAL | 0.95 | 
People | UncleDave | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.2 | 
People | UncleDave | TakesRifleHeadShot | NOT_IN_ORIGINAL | 0.3 | 
People | UncleDave | TakesShovelHeadShot | NOT_IN_ORIGINAL | 0.3 | 
People | UncleDave | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.3 | 
People | UncleDave | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.4 | 
People | UncleDave | TakesShockerDamage | NOT_IN_ORIGINAL | 0.1 | 
People | UncleDave | TakesPistolHeadShot | NOT_IN_ORIGINAL | 0.3 | 
People | UncleDave | TakesChemDamage | NOT_IN_ORIGINAL | 0.3 | 
Postal2Extras | ATFRUSVendingMachine | Background | NOT_IN_ORIGINAL | texture'P2ETextures.VendingMachine.ATF_screen_bg' | 
Postal2Extras | ATFRUSVendingMachine | Song | NOT_IN_ORIGINAL | "mall_muzak1.ogg" | 
Postal2Extras | FastFoodVendingMachine | Background | NOT_IN_ORIGINAL | texture'Timb.sign.7th_heaven' | 
Postal2Extras | FastFoodVendingMachine | Song | NOT_IN_ORIGINAL | "restaurant_muzak.ogg" | 
Postal2Extras | P2EHandsWeapon | ActorCheckDistance | NOT_IN_ORIGINAL | 192.0f | 
Postal2Extras | P2EHandsWeapon | RagdollSpringConstant | NOT_IN_ORIGINAL | 1024.0f | 
Postal2Extras | P2EHandsWeapon | RagdollThrowVelocity | NOT_IN_ORIGINAL | 10000.0f | 
Postal2Extras | P2EHandsWeapon | RagdollThrowDuration | NOT_IN_ORIGINAL | 0.25f | 
Postal2Extras | P2EHandsWeapon | KActorThrowDuration | NOT_IN_ORIGINAL | 0.25f | 
Postal2Extras | P2EHandsWeapon | HeldActorPolicy | NOT_IN_ORIGINAL | -1 | 
Postal2Extras | P2EHandsWeapon | DebugFont | NOT_IN_ORIGINAL | Font'P2Fonts.Fancy24' | 
Postal2Extras | P2EHandsWeapon | bAllowMiddleFinger | NOT_IN_ORIGINAL | True | 
Postal2Extras | P2EHandsWeapon | FireSound | NOT_IN_ORIGINAL | Sound'AW7Sounds.KarmaGun.object_throw' | 
Postal2Extras | P2EHandsWeapon | bAllowHints | NOT_IN_ORIGINAL | true | 
Postal2Extras | P2EHandsWeapon | bShowHints | NOT_IN_ORIGINAL | true | 
Postal2Extras | P2EHandsWeapon | bShowHint1 | NOT_IN_ORIGINAL | true | 
Postal2Extras | P2EHandsWeapon | HudHint1 | NOT_IN_ORIGINAL | "Press %KEY_Fire% to pick some objects up." | 
Postal2Extras | P2EHandsWeapon | HudHint2 | NOT_IN_ORIGINAL | "Press %KEY_Fire% to drop or %KEY_AltFire% to throw." | 
Postal2Extras | P2EHandsWeapon | ProgressBarColor | NOT_IN_ORIGINAL | (R=255,G=0,B=0,A=192) | 
Postal2Extras | P2EInteraction | CursorDrawScale | VALUE_DIFF | (X=1.0f,Y=1.0f) | (X=1.000000,Y=1.000000)
Postal2Extras | P2EVendingMachineInteraction | ItemButtonOffset | VALUE_DIFF | 0.1f | 0.100000
Postal2Extras | P2EVendingMachineInteraction | ItemButtonScrollIncrement | VALUE_DIFF | 0.04f | 0.040000
Postal2Extras | P2EVendingMachineInteraction | ItemButtonScrollSpringConstant | VALUE_DIFF | 2048.0f | 2048.000000
Postal2Extras | P2EVendingMachineInteraction | ItemButton | VALUE_DIFF | (Pos=(X=0.025f,Y=0.225f),Scale=(X=1.8f,Y=1.0f),TextOffset=(X=0.0375f,Y=0.0175f),TextScale=(X=0.75f,Y=0.75f)) | (pos=(X=-137601328.000000,Y=222895683579928446500864.000000,Z=0.000000),Scale=(X=0.000000,Y=271550952658173431906304.000000,Z=0.000000),TextOffset=(X=0.000000,Y=0.000000,Z=-0.000000),TextScale=(X=190545794590310400.000000,Y=0.000000,Z=0.000000))
Postal2Extras | P2EVendingMachineInteraction | MoneyBox | VALUE_DIFF | (Pos=(X=0.525f,Y=0.025f),Scale=(X=0.9f,Y=0.5f),TextOffset=(X=0.17f,Y=0.03f),TextScale=(X=1.75f,Y=1.75f)) | (pos=(X=154925322376621349404672.000000,Y=-200304224.000000,Z=0.000000),Scale=(X=0.000000,Y=271550952658173431906304.000000,Z=0.000000),TextOffset=(X=0.000000,Y=0.000000,Z=0.000000),TextScale=(X=-71.621445,Y=0.000000,Z=0.000000))
Postal2Extras | P2EVendingMachineInteraction | ItemInfoDescriptionOffset | VALUE_DIFF | 0.035f | 0.035000
Postal2Extras | P2EVendingMachineInteraction | ItemInfoIconTallScale | VALUE_DIFF | (X=1.0f,Y=1.0f) | (X=1.000000,Y=1.000000)
Postal2Extras | P2EVendingMachineInteraction | ItemInfoBox | VALUE_DIFF | (Pos=(X=0.525f,Y=0.2f),Scale=(X=1.8f,Y=1.75f)) | (pos=(X=154925322376621349404672.000000,Y=-200304224.000000,Z=0.000000),Scale=(X=0.000000,Y=271550952658173431906304.000000,Z=0.000000))
Postal2Extras | P2EVendingMachineInteraction | ItemInfoIcon | VALUE_DIFF | (Pos=(X=0.55f,Y=0.25f),Scale=(X=2.0f,Y=2.0f)) | (pos=(X=-137601328.000000,Y=0.000000,Z=0.000000),Scale=(X=0.000000,Y=0.000000,Z=0.000000))
Postal2Extras | P2EVendingMachineInteraction | ItemInfoName | VALUE_DIFF | (Pos=(X=0.55f,Y=0.45f),Scale=(X=0.85f,Y=0.85f)) | (pos=(X=-137601328.000000,Y=225552014726542621933568.000000,Z=0.000000),Scale=(X=0.000000,Y=-0.000000,Z=-0.000000))
Postal2Extras | P2EVendingMachineInteraction | ItemInfoDescription | VALUE_DIFF | (Pos=(X=0.55f,Y=0.5f),Scale=(X=0.5f,Y=0.5f)) | (pos=(X=-137601328.000000,Y=0.000000,Z=0.000000),Scale=(X=0.000000,Y=0.000000,Z=0.000000))
Postal2Extras | P2EVendingMachineInteraction | ItemInfoBuy | VALUE_DIFF | (Pos=(X=0.55f,Y=0.665f),Scale=(X=0.75f,Y=0.75f)) | (pos=(X=-137601328.000000,Y=946033717575596625346451996672.000000,Z=0.000000),Scale=(X=0.000000,Y=0.000000,Z=0.000000))
Postal2Extras | P2EVendingMachineInteraction | ItemInfoSell | VALUE_DIFF | (Pos=(X=0.55f,Y=0.665f),Scale=(X=0.75f,Y=0.75f)) | (pos=(X=-137601328.000000,Y=946033717575596625346451996672.000000,Z=0.000000),Scale=(X=0.000000,Y=0.000000,Z=0.000000))
Postal2Extras | P2EVendingMachineInteraction | ItemInfoInv | VALUE_DIFF | (Pos=(X=0.55f,Y=0.705f),Scale=(X=0.75f,Y=0.75f)) | (pos=(X=-137601328.000000,Y=-220265639381389279232.000000,Z=0.000000),Scale=(X=0.000000,Y=0.000000,Z=0.000000))
Postal2Extras | P2EVendingMachineInteraction | ItemInfoQuantity | VALUE_DIFF | (Pos=(X=0.55f,Y=0.6f),Scale=(X=0.75f,Y=0.75f)) | (pos=(X=-137601328.000000,Y=-0.000000,Z=0.000000),Scale=(X=0.000000,Y=0.000000,Z=0.000000))
Postal2Extras | P2EVendingMachineInteraction | VendingHintTime | NOT_IN_ORIGINAL | 0.f | 
Postal2Extras | P2EVendingMachineInteraction | VendingHintOffset | VALUE_DIFF | 0.035f | 0.035000
Postal2Extras | P2EVendingMachineInteraction | VendingHint | VALUE_DIFF | (Pos=(X=0.54f,Y=0.25f),Scale=(X=0.525f,Y=0.525f)) | (pos=(X=649803899345552432293413388288.000000,Y=0.000000,Z=0.000000),Scale=(X=0.000000,Y=271550952658173431906304.000000,Z=271826717070556582117376.000000))
Postal2Extras | P2EVendingMachineInteraction | ExitButton | VALUE_DIFF | (Pos=(X=0.525f,Y=0.9f),Scale=(X=1.8f,Y=1.0f),TextOffset=(X=0.1f,Y=0.005f),TextScale=(X=1.25f,Y=1.25f)) | (pos=(X=154925322376621349404672.000000,Y=225522507141784090443776.000000,Z=0.000000),Scale=(X=0.000000,Y=271550952658173431906304.000000,Z=0.000000),TextOffset=(X=0.000000,Y=0.000000,Z=-107485648.000000),TextScale=(X=-151998020190208.000000,Y=0.000000,Z=0.000000))
Postal2Extras | P2EVendingMachineInteraction | HelpBox | VALUE_DIFF | (Pos=(X=0.525f,Y=0.8f),Scale=(X=1.8f,Y=1.0f),TextOffset=(X=0.01f,Y=0.01f),TextScale=(X=0.5f,Y=0.5f)) | (pos=(X=154925322376621349404672.000000,Y=-200304224.000000,Z=0.000000),Scale=(X=0.000000,Y=271550952658173431906304.000000,Z=0.000000),TextOffset=(X=0.000000,Y=0.000000,Z=-151746462613504.000000),TextScale=(X=-151990889873408.000000,Y=0.000000,Z=0.000000))
Postal2Extras | P2EVendingMachineTrigger | SongFadeInTime | VALUE_DIFF | 1.0f | 1.000000
Postal2Extras | P2EVendingMachineTrigger | SongFadeOutTime | VALUE_DIFF | 1.0f | 1.000000
Postal2Extras | P2EVendingMachineTrigger | SongVolume | VALUE_DIFF | 0.25f | 0.250000
Postal2Extras | P2EVendingMachineTrigger | CollisionHeight | VALUE_DIFF | 80.0f | 80.000000
Postal2Extras | P2EVendingMachineTrigger | CollisionRadius | VALUE_DIFF | 90.0f | 90.000000
Postal2Extras | P2EWeaponSelectionMenu | AmmoFont | NOT_IN_ORIGINAL | Font'P2Fonts.Fancy48' | 
Postal2Extras | P2EWeaponSelectionMenu | WeaponBoxTexture | NOT_IN_ORIGINAL | texture'MpHUD.HUD.field_gray' | 
Postal2Extras | P2EWeaponSelectionMenu | WeaponBarPos | NOT_IN_ORIGINAL | (X=0.255f,Y=0.93f) | 
Postal2Extras | P2EWeaponSelectionMenu | WeaponBarScale | NOT_IN_ORIGINAL | (X=0.175f,Y=0.35f) | 
Postal2Extras | P2EWeaponSelectionMenu | WeaponBarAmmoOffset | NOT_IN_ORIGINAL | (X=0.005f,Y=0.025f) | 
Postal2Extras | P2EWeaponSelectionMenu | WeaponBarAmmoScale | NOT_IN_ORIGINAL | (X=0.55f,Y=0.55f) | 
Postal2Extras | P2EWeaponSelectionMenu | WeaponBarIconOffset | NOT_IN_ORIGINAL | (X=0.025f,Y=0.005f) | 
Postal2Extras | P2EWeaponSelectionMenu | WeaponBarIconWideOffset | NOT_IN_ORIGINAL | (X=0.005f,Y=0.005f) | 
Postal2Extras | P2EWeaponSelectionMenu | WeaponBarIconScale | NOT_IN_ORIGINAL | (X=0.6f,Y=0.6f) | 
Postal2Extras | P2EWeaponSelectionMenu | WeaponBoxOffset | NOT_IN_ORIGINAL | 0.099f | 
Postal2Extras | P2EWeaponSelectionMenu | SelectedSlotSize | NOT_IN_ORIGINAL | 2 | 
Postal2Extras | P2EWeaponSelectionMenu | SelectedScaleOffset | NOT_IN_ORIGINAL | 0.55f | 
Postal2Extras | P2EWeaponSelectionMenu | SelectedOffset | NOT_IN_ORIGINAL | (X=-0.025f,Y=-0.1f) | 
Postal2Extras | P2EWeaponSelectionMenu | SelectedInterpExponent | NOT_IN_ORIGINAL | 2.0f | 
Postal2Extras | P2EWeaponSelectionMenu | SelectedInterpTime | NOT_IN_ORIGINAL | 0.5f | 
Postal2Extras | P2EWeaponSelectionMenu | ScrollWheelOffset | NOT_IN_ORIGINAL | 0.1f | 
Postal2Extras | P2EWeaponSelectionMenu | ScrollSpringConstant | NOT_IN_ORIGINAL | 1000.0f | 
Postal2Extras | P2EWeedActor | CollisionRadius | VALUE_DIFF | 1.0f | 1.000000
Postal2Extras | P2EWeedActor | CollisionHeight | VALUE_DIFF | 1.0f | 1.000000
Postal2Extras | P2EWeedActor | WeedHealPct | VALUE_DIFF | 0.01f | 0.010000
Postal2Extras | P2EWeedActor | WeedOverhealPct | VALUE_DIFF | 2.0f | 2.000000
Postal2Extras | P2EWeedActor | WeedHealInterval | VALUE_DIFF | 0.2f | 0.200000
Postal2Extras | P2EWeedActor | WeedHealRadius | VALUE_DIFF | 256.0f | 256.000000
Postal2Extras | P2EWeedActor | WeedBurnTime | VALUE_DIFF | 20.0f | 20.000000
Postal2Extras | P2EWeedActor | WeedFireOffset | VALUE_DIFF | (X=0.0f,Y=0.0f,Z=48.0f) | (Z=48.000000)
Postal2Extras | P2EWeedActor | WeedHealOffset | VALUE_DIFF | (X=0.0f,Y=0.0f,Z=48.0f) | (Z=48.000000)
Postal2Extras | P2EWeedFireEmitter | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
Postal2Extras | P2EWeedFireEmitter | FadeOut | NOT_IN_ORIGINAL | true | 
Postal2Extras | P2EWeedFireEmitter | MaxParticles | NOT_IN_ORIGINAL | 200 | 
Postal2Extras | P2EWeedFireEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-50.000000)) | 
Postal2Extras | P2EWeedFireEmitter | SpinParticles | NOT_IN_ORIGINAL | true | 
Postal2Extras | P2EWeedFireEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
Postal2Extras | P2EWeedFireEmitter | UseSizeScale | NOT_IN_ORIGINAL | true | 
Postal2Extras | P2EWeedFireEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=50.000000,Max=50.000000)) | 
Postal2Extras | P2EWeedFireEmitter | ParticlesPerSecond | NOT_IN_ORIGINAL | 20.000000 | 
Postal2Extras | P2EWeedFireEmitter | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 20.000000 | 
Postal2Extras | P2EWeedFireEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
Postal2Extras | P2EWeedFireEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'PostEd.Icons_256.FireEmitter'
Postal2Extras | P2EWeedFireEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Extras | P2EWeedFireEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
Postal2Extras | P2EWeedFireEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | true | 
Postal2Extras | P2EWeedFireEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=2.000000) | 
Postal2Extras | P2EWeedFireEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-240.000000,Max=240.000000),Y=(Min=-240.000000,Max=240.000000),Z=(Min=0.000000,Max=240.000000)) | 
Postal2Extras | P2EWeedFireEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter1" | 
Postal2Extras | xATFRUSVendingMachine | Background | NOT_IN_ORIGINAL | texture'P2ETextures.VendingMachine.ATF_screen_bg' | 
Postal2Extras | xATFRUSVendingMachine | ItemBox | NOT_IN_ORIGINAL | Texture'xVendingTex.Vending.button_bg256x256' | 
Postal2Extras | xATFRUSVendingMachine | Song | NOT_IN_ORIGINAL | "mall_muzak2.ogg" | 
Postal2Extras | xATFRUSVendingMachine | Texture | NOT_IN_ORIGINAL | Texture'Engine.S_UseTrigger' | 
Postal2Extras | xATFRUSVendingMachine | HUDIcon | NOT_IN_ORIGINAL | Texture'xVendingTex.Vending.Icon_Vendor_ATF' | 
Postal2Extras | xATFRUSVendingMachine | DrawScale | NOT_IN_ORIGINAL | 0.25 | 
Postal2Extras | xATFRUSVendingMachine | Message | NOT_IN_ORIGINAL | "Press %KEY_InventoryActivate% to buy weapons and ammo!" | 
Postal2Extras | xATFRUSVendingMachine | bDayInventoryStacks | NOT_IN_ORIGINAL | true | 
Postal2Extras | xCrackolaVendingMachine | Background | NOT_IN_ORIGINAL | Texture'xVendingTex.Vending.Cola_screen_bg' | 
Postal2Extras | xCrackolaVendingMachine | MoneyBox | NOT_IN_ORIGINAL | Texture'xVendingTex.Vending.cash_bg' | 
Postal2Extras | xCrackolaVendingMachine | ItemBox | NOT_IN_ORIGINAL | Texture'xVendingTex.Vending.button_bg256x256' | 
Postal2Extras | xCrackolaVendingMachine | Song | NOT_IN_ORIGINAL | "mall_muzak1.ogg" | 
Postal2Extras | xCrackolaVendingMachine | Texture | NOT_IN_ORIGINAL | Texture'Engine.S_UseTrigger' | 
Postal2Extras | xCrackolaVendingMachine | DrawScale | NOT_IN_ORIGINAL | 0.25 | 
Postal2Extras | xCrackolaVendingMachine | HUDIcon | NOT_IN_ORIGINAL | Texture'xVendingTex.Vending.Icon_Vendor_Cola' | 
Postal2Extras | xCrackolaVendingMachine | Message | NOT_IN_ORIGINAL | "Press %KEY_InventoryActivate% to buy crackola!" | 
Postal2Game | BloodDripSplat | ProjTexture | VALUE_DIFF | nathans.Skins.blooddripblend1 | FinalBlend'nathans.Skins.blooddripblend1'
Postal2Game | BloodImpactHeadShot | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Forward | 
Postal2Game | BloodImpactHeadShot | MaxParticles | NOT_IN_ORIGINAL | 4 | 
Postal2Game | BloodImpactHeadShot | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
Postal2Game | BloodImpactHeadShot | UseSizeScale | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactHeadShot | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=10.000000,Max=18.000000)) | 
Postal2Game | BloodImpactHeadShot | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
Postal2Game | BloodImpactHeadShot | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
Postal2Game | BloodImpactHeadShot | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodchunks1' | Texture'Engine.S_Emitter'
Postal2Game | BloodImpactHeadShot | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Game | BloodImpactHeadShot | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
Postal2Game | BloodImpactHeadShot | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactHeadShot | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.500000,Max=2.500000) | 
Postal2Game | BloodImpactHeadShot | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-200.000000,Max=200.000000),Y=(Min=-200.000000,Max=200.000000),Z=(Max=500.000000)) | 
Postal2Game | BloodImpactHeadShot | Name | NOT_IN_ORIGINAL | "SpriteEmitter12" | 
Postal2Game | BloodImpactHeadShot | FadeOut | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactHeadShot | SpinParticles | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactHeadShot | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
Postal2Game | BloodImpactHeadShot | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
Postal2Game | BloodImpactHeadShot | Acceleration | NOT_IN_ORIGINAL | (Z=-250.000000) | 
Postal2Game | BloodImpactHeadShot | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.500000),Y=(Min=0.500000,Max=0.500000),Z=(Min=0.000000,Max=0.300000)) | 
Postal2Game | BloodImpactHeadShot | DampRotation | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactHeadShot | RotationDampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.100000,Max=0.300000)) | 
Postal2Game | BloodImpactHeadShot | UniformSize | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactHeadShot | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactHeadShot | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Postal2Game | BloodImpactMP | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
Postal2Game | BloodImpactMP | MaxParticles | NOT_IN_ORIGINAL | 4 | 
Postal2Game | BloodImpactMP | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Max=30.000000)) | 
Postal2Game | BloodImpactMP | UseSizeScale | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactMP | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=11.000000,Max=19.000000)) | 
Postal2Game | BloodImpactMP | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 50.000000 | 
Postal2Game | BloodImpactMP | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
Postal2Game | BloodImpactMP | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodimpacts' | Texture'Engine.S_Emitter'
Postal2Game | BloodImpactMP | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Game | BloodImpactMP | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
Postal2Game | BloodImpactMP | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactMP | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.400000,Max=0.600000) | 
Postal2Game | BloodImpactMP | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=-10.000000,Max=10.000000)) | 
Postal2Game | BloodImpactMP | Name | NOT_IN_ORIGINAL | "SpriteEmitter17" | 
Postal2Game | BloodImpactMP | FadeOut | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactMP | SpinParticles | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactMP | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
Postal2Game | BloodImpactMP | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
Postal2Game | BloodImpactMP | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Postal2Game | BloodImpactMachineGun | FadeOut | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactMachineGun | MaxParticles | NOT_IN_ORIGINAL | 4 | 
Postal2Game | BloodImpactMachineGun | SpinParticles | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactMachineGun | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.500000)) | 
Postal2Game | BloodImpactMachineGun | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
Postal2Game | BloodImpactMachineGun | UseSizeScale | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactMachineGun | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=4.000000,Max=7.000000)) | 
Postal2Game | BloodImpactMachineGun | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 35.000000 | 
Postal2Game | BloodImpactMachineGun | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
Postal2Game | BloodImpactMachineGun | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodchunks1' | Texture'Engine.S_Emitter'
Postal2Game | BloodImpactMachineGun | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Game | BloodImpactMachineGun | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
Postal2Game | BloodImpactMachineGun | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
Postal2Game | BloodImpactMachineGun | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.600000,Max=0.800000) | 
Postal2Game | BloodImpactMachineGun | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-30.000000,Max=30.000000),Y=(Min=-30.000000,Max=30.000000),Z=(Min=100.000000,Max=500.000000)) | 
Postal2Game | BloodImpactMachineGun | Name | NOT_IN_ORIGINAL | "SpriteEmitter10" | 
Postal2Game | BloodImpactMachineGun | Acceleration | NOT_IN_ORIGINAL | (Z=-300.000000) | 
Postal2Game | BloodMachineGunSplat | ProjTexture | VALUE_DIFF | nathans.Skins.bloodsplatblend1 | FinalBlend'nathans.Skins.bloodsplatblend1'
Postal2Game | BulletTracer | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
Postal2Game | BulletTracer | FadeOutStartTime | NOT_IN_ORIGINAL | -0.3 | 
Postal2Game | BulletTracer | FadeOut | NOT_IN_ORIGINAL | True | 
Postal2Game | BulletTracer | MaxParticles | NOT_IN_ORIGINAL | 1 | 
Postal2Game | BulletTracer | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
Postal2Game | BulletTracer | UseRegularSizeScale | NOT_IN_ORIGINAL | True | 
Postal2Game | BulletTracer | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.500000),Y=(Min=500.000000,Max=500.000000)) | 
Postal2Game | BulletTracer | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 500.000000 | 
Postal2Game | BulletTracer | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
Postal2Game | BulletTracer | Texture | VALUE_DIFF | Texture'Zo_Smeg.Particles.zo_falls' | Texture'Engine.S_Emitter'
Postal2Game | BulletTracer | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.300000,Max=0.400000) | 
Postal2Game | BulletTracer | Name | NOT_IN_ORIGINAL | "SpriteEmitter58" | 
Postal2Game | BulletTracer | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Postal2Game | ChamelHead | DefaultMesh | VALUE_DIFF | Mesh'Heads.AvgMale' | SkeletalMesh'heads.AvgMale'
Postal2Game | Chameleon | DefaultMesh | VALUE_DIFF | Mesh'Characters.Avg_M_SS_Pants' | SkeletalMesh'Characters.Avg_M_SS_Pants'
Postal2Game | Chameleon | DesiredBalance | VALUE_DIFF | (Gender=(Females=50,Males=50),RacialFemale=(Blacks=10,Mexicans=15,Whites=75),RacialMale=(Blacks=10,Mexicans=15,Whites=75),OverallMaleGay=3,OverallFemaleFem=10,OverallFat=5,OverallTall=3) | (Gender=(Females=1968832840,Males=712183594),RacialFemale=(Blacks=12834,Mexicans=573206528,Whites=50),RacialMale=(Blacks=1512729600,Mexicans=1813386859,Whites=664086),OverallMaleGay=376242176,OverallFemaleFem=3874,OverallFat=571895296,OverallTall=75)
Postal2Game | ChemTorsoEmitter | UseColorScale | NOT_IN_ORIGINAL | true | 
Postal2Game | ChemTorsoEmitter | Acceleration | NOT_IN_ORIGINAL | (Z=-100.000000) | 
Postal2Game | ChemTorsoEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
Postal2Game | ChemTorsoEmitter | MaxParticles | NOT_IN_ORIGINAL | 3 | 
Postal2Game | ChemTorsoEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20.000000,Max=20.000000),Y=(Min=-20.000000,Max=20.000000),Z=(Min=-50.000000,Max=40.000000)) | 
Postal2Game | ChemTorsoEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
Postal2Game | ChemTorsoEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
Postal2Game | ChemTorsoEmitter | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
Postal2Game | ChemTorsoEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
Postal2Game | ChemTorsoEmitter | UseRegularSizeScale | NOT_IN_ORIGINAL | True | 
Postal2Game | ChemTorsoEmitter | SizeScaleRepeats | NOT_IN_ORIGINAL | 3.000000 | 
Postal2Game | ChemTorsoEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=40.000000,Max=60.000000)) | 
Postal2Game | ChemTorsoEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
Postal2Game | ChemTorsoEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Game | ChemTorsoEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
Postal2Game | ChemTorsoEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
Postal2Game | ChemTorsoEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.200000,Max=1.400000) | 
Postal2Game | ChemTorsoEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=0.000000,Max=40.000000)) | 
Postal2Game | ChemTorsoEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter14" | 
Postal2Game | ChemTorsoEmitter | FadeInEndTime | NOT_IN_ORIGINAL | 0.300000 | 
Postal2Game | ChemTorsoEmitter | FadeIn | NOT_IN_ORIGINAL | True | 
Postal2Game | ChemTorsoEmitter | FadeOutStartTime | NOT_IN_ORIGINAL | 0.300000 | 
Postal2Game | ChemTorsoEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
Postal2Game | DoorMover | InitialState | VALUE_DIFF | BumpPlayerStandOpenTimedPawn | "BumpPlayerStandOpenTimedPawn"
Postal2Game | DoorMover | ParticleColor | VALUE_DIFF | (R=48,G=32,B=8) | (B=8,G=32,R=48)
Postal2Game | FellOutOfMapVolume | BrushColor | VALUE_DIFF | (A=255,B=238,G=0,R=238) | (B=238,R=238,A=255)
Postal2Game | FireTorsoEmitter | FadeOutStartTime | NOT_IN_ORIGINAL | 0.400000 | 
Postal2Game | FireTorsoEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
Postal2Game | FireTorsoEmitter | MaxParticles | NOT_IN_ORIGINAL | 20 | 
Postal2Game | FireTorsoEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
Postal2Game | FireTorsoEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-40.000000,Max=40.000000),Y=(Min=-40.000000,Max=40.000000),Z=(Min=-20.000000,Max=150.000000)) | 
Postal2Game | FireTorsoEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000)) | 
Postal2Game | FireTorsoEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
Postal2Game | FireTorsoEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=50.000000,Max=100.000000)) | 
Postal2Game | FireTorsoEmitter | ParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
Postal2Game | FireTorsoEmitter | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 3.000000 | 
Postal2Game | FireTorsoEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
Postal2Game | FireTorsoEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'PostEd.Icons_256.FireEmitter'
Postal2Game | FireTorsoEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Game | FireTorsoEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
Postal2Game | FireTorsoEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
Postal2Game | FireTorsoEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
Postal2Game | FireTorsoEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000),Z=(Min=70.000000,Max=120.000000)) | 
Postal2Game | FireTorsoEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter13" | 
Postal2Game | GameState | InValidDudeKills[00] | NOT_IN_ORIGINAL | class'Crushed' | 
Postal2Game | GameState | InValidDudeKills[01] | NOT_IN_ORIGINAL | class'fell' | 
Postal2Game | GameState | InValidDudeKills[02] | NOT_IN_ORIGINAL | class'Gibbed' | 
Postal2Game | GameState | InValidDudeKills[03] | NOT_IN_ORIGINAL | class'P2Damage' | 
Postal2Game | GameState | InValidDudeKills[04] | NOT_IN_ORIGINAL | class'AcidMilkDamage' | 
Postal2Game | GameState | InValidDudeKills[05] | NOT_IN_ORIGINAL | class'BloodNoKillDamage' | 
Postal2Game | GameState | InValidDudeKills[06] | NOT_IN_ORIGINAL | class'DervishDamage' | 
Postal2Game | GameState | InValidDudeKills[07] | NOT_IN_ORIGINAL | class'DogBiteDamage' | 
Postal2Game | GameState | InValidDudeKills[08] | NOT_IN_ORIGINAL | class'WindowJumpThroughDamage' | 
Postal2Game | GameState | InValidDudeKills[09] | NOT_IN_ORIGINAL | class'CrackSmokingDamage' | 
Postal2Game | InterestVolume | Gravity | VALUE_DIFF | (X=0.000000,Y=0.000000,Z=-3000.000000) | (Z=-3000.000000)
Postal2Game | InterestVolume | BrushColor | VALUE_DIFF | (A=255,B=238,G=0,R=238) | (B=238,R=238,A=255)
Postal2Game | LambController | MyOldState | VALUE_DIFF | "Thinking" | "'"
Postal2Game | MapScreen | ErrandNameFadeTime | NOT_IN_ORIGINAL | 1.000000 | 
Postal2Game | MapScreen | ErrandNameCommentPad | NOT_IN_ORIGINAL | 0.500000 | 
Postal2Game | MapScreen | ErrandWhereCommentPad | NOT_IN_ORIGINAL | 0.500000 | 
Postal2Game | MapScreen | ErrandLocFadeTime | NOT_IN_ORIGINAL | 1.000000 | 
Postal2Game | MapScreen | ErrandLocCommentPad | NOT_IN_ORIGINAL | 0.500000 | 
Postal2Game | MapScreen | CrossoutFadeTime | NOT_IN_ORIGINAL | 1.000000 | 
Postal2Game | MapScreen | CrossoutCommentPad | NOT_IN_ORIGINAL | 0.500000 | 
Postal2Game | MapScreen | HateTitleTex | NOT_IN_ORIGINAL | Texture'P2Misc.Map.Hate_Title' | 
Postal2Game | MapScreen | HateTitlePosition | NOT_IN_ORIGINAL | (X=182.000000,Y=2.000000) | 
Postal2Game | MapScreen | HaterTitleFadeTime | NOT_IN_ORIGINAL | 1.000000 | 
Postal2Game | MapScreen | HaterTitlePad | NOT_IN_ORIGINAL | 0.500000 | 
Postal2Game | MapScreen | HaterPicFadeTime | NOT_IN_ORIGINAL | 1.000000 | 
Postal2Game | MapScreen | HaterPicPad | NOT_IN_ORIGINAL | 0.500000 | 
Postal2Game | MapScreen | HaterDesFadeTime | NOT_IN_ORIGINAL | 1.000000 | 
Postal2Game | MapScreen | HaterDesPad | NOT_IN_ORIGINAL | 0.500000 | 
Postal2Game | MapScreen | HaterBetweenTime | NOT_IN_ORIGINAL | 0.200000 | 
Postal2Game | MapScreen | HaterCommentPad | NOT_IN_ORIGINAL | 0.500000 | 
Postal2Game | MapScreen | BlackBox | NOT_IN_ORIGINAL | Texture'nathans.Inventory.blackbox64' | 
Postal2Game | MapScreen | PreReadyForHome | NOT_IN_ORIGINAL | 1.000000 | 
Postal2Game | MapScreen | BigHoldTime | NOT_IN_ORIGINAL | 1.500000 | 
Postal2Game | MapScreen | FastTime | NOT_IN_ORIGINAL | 0.200000 | 
Postal2Game | MapScreen | WritingVolume | NOT_IN_ORIGINAL | 0.200000 | 
Postal2Game | MapScreen | DudeVolume | NOT_IN_ORIGINAL | 1.000000 | 
Postal2Game | MapScreen | HeadMesh | NOT_IN_ORIGINAL | StaticMesh'stuff.stuff1.ArrowBox' | 
Postal2Game | MapScreen | HeadScaleMin | NOT_IN_ORIGINAL | 0.013000 | 
Postal2Game | MapScreen | HeadScaleMax | NOT_IN_ORIGINAL | 0.016000 | 
Postal2Game | MapScreen | HeadScaleGiant | NOT_IN_ORIGINAL | 1.000000 | 
Postal2Game | MapScreen | TrailMesh | NOT_IN_ORIGINAL | StaticMesh'stuff.stuff1.DashBox' | 
Postal2Game | MapScreen | TrailScaleMin | NOT_IN_ORIGINAL | 0.001500 | 
Postal2Game | MapScreen | TrailScaleMax | NOT_IN_ORIGINAL | 0.002000 | 
Postal2Game | MapScreen | TrailUpdateDistance | NOT_IN_ORIGINAL | 500.000000 | 
Postal2Game | MapScreen | TrailPulseCycle | NOT_IN_ORIGINAL | 2.000000 | 
Postal2Game | MapScreen | DebugTex1 | NOT_IN_ORIGINAL | Texture'P2Misc.Reticle.Reticle_CrosshairOpen' | 
Postal2Game | MapScreen | DebugTex2 | NOT_IN_ORIGINAL | Texture'P2Misc.Reticle.Reticle_CrosshairOpenLg' | 
Postal2Game | MapScreen | ReminderMessage1 | NOT_IN_ORIGINAL | "Look at the yellow pad of paper in the lower-left" | 
Postal2Game | MapScreen | ReminderMessage2 | NOT_IN_ORIGINAL | "of the screen. Decide on an errand to complete." | 
Postal2Game | MapScreen | ReminderMessage3 | NOT_IN_ORIGINAL | "Now, examine the map and find out where to" | 
Postal2Game | MapScreen | ReminderMessage4 | NOT_IN_ORIGINAL | "journey in order to complete it." | 
Postal2Game | MapScreen | ReminderMessage5 | NOT_IN_ORIGINAL | "OR, ignore this and keep having fun screwing around!" | 
Postal2Game | MapScreen | ReminderMsgX | NOT_IN_ORIGINAL | 0.500000 | 
Postal2Game | MapScreen | ReminderMsgY | NOT_IN_ORIGINAL | 0.020000 | 
Postal2Game | MapScreen | ReminderYInc | NOT_IN_ORIGINAL | 0.035000 | 
Postal2Game | MapScreen | Song | NOT_IN_ORIGINAL | "map_muzak.ogg" | 
Postal2Game | MapScreen | FadeInScreenSound | NOT_IN_ORIGINAL | Sound'MiscSounds.Map.MapUncrumple' | 
Postal2Game | MapScreen | FadeOutScreenSound | NOT_IN_ORIGINAL | Sound'MiscSounds.Map.MapCrumple' | 
Postal2Game | MapScreen | bEnableLogging | NOT_IN_ORIGINAL | True | 
Postal2Game | MapScreen | bShowSubtitles | NOT_IN_ORIGINAL | True | 
Postal2Game | P2AmmoPickup | RotationRate | NOT_IN_ORIGINAL | (Yaw=0) | 
Postal2Game | P2DualWieldWeapon | LeftWeaponViewOffset | NOT_IN_ORIGINAL | (X=0,Y=0,Z=0) | 
Postal2Game | P2GameInfoSingle | MutatorClass | NOT_IN_ORIGINAL | "Postal2Game.P2GameMod" | 
Postal2Game | P2GameInfoSingle | bWaitingToStartMatch | NOT_IN_ORIGINAL | true | 
Postal2Game | P2GameInfoSingle | DefaultPlayerClassName | NOT_IN_ORIGINAL | "GameTypes.AWPostalDude" | 
Postal2Game | P2GameInfoSingle | ApocalypseTex | NOT_IN_ORIGINAL | "p2misc_full.newspaper_day_5a" | 
Postal2Game | P2GameInfoSingle | ApocalypseComment | NOT_IN_ORIGINAL | "DudeDialog.dude_news_Apocalypse" | 
Postal2Game | P2GameInfoSingle | EasySaveMessageString | NOT_IN_ORIGINAL | "Easy Saving" | 
Postal2Game | P2GameInfoSingle | AutoSaveMessageString | NOT_IN_ORIGINAL | "Auto Saving (can be disabled in Options menu)" | 
Postal2Game | P2GameInfoSingle | CheckpointSaveMessageString | NOT_IN_ORIGINAL | "Checkpoint reached, saving..." | 
Postal2Game | P2GameInfoSingle | ForcedSaveMessageString | NOT_IN_ORIGINAL | "Saving start of new day" | 
Postal2Game | P2GameInfoSingle | NormalSaveMessageString | NOT_IN_ORIGINAL | "Saving" | 
Postal2Game | P2GameInfoSingle | RunningStateName | NOT_IN_ORIGINAL | "Running" | 
Postal2Game | P2GameInfoSingle | bAllowBehindView | NOT_IN_ORIGINAL | true | 
Postal2Game | P2GameInfoSingle | bAllowClassicGame | NOT_IN_ORIGINAL | true | 
Postal2Game | P2GameInfoSingle | DifficultyNames[0] | NOT_IN_ORIGINAL | "Liebermode" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[1] | NOT_IN_ORIGINAL | "Too Easy" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[2] | NOT_IN_ORIGINAL | "Very Easy" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[3] | NOT_IN_ORIGINAL | "Easy" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[4] | NOT_IN_ORIGINAL | "Remedial" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[5] | NOT_IN_ORIGINAL | "Average" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[6] | NOT_IN_ORIGINAL | "Aggressive" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[7] | NOT_IN_ORIGINAL | "Hard" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[8] | NOT_IN_ORIGINAL | "Very Hard" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[9] | NOT_IN_ORIGINAL | "Manic" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[10] | NOT_IN_ORIGINAL | "Hestonworld" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[11] | NOT_IN_ORIGINAL | "Insane-o" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[12] | NOT_IN_ORIGINAL | "They Hate Me" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[13] | NOT_IN_ORIGINAL | "POSTAL" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[14] | NOT_IN_ORIGINAL | "Impossible" | 
Postal2Game | P2GameInfoSingle | DifficultyNames[15] | NOT_IN_ORIGINAL | "Ludicrous" | 
Postal2Game | P2GameInfoSingle | CustomDifficultyName | NOT_IN_ORIGINAL | "Custom" | 
Postal2Game | P2GameInfoSingle | FinStop | NOT_IN_ORIGINAL | 41 | 
Postal2Game | P2GameInfoSingle | MultCast | NOT_IN_ORIGINAL | 10 | 
Postal2Game | P2GameInfoSingle | GameStateClass | NOT_IN_ORIGINAL | class'GameState' | 
Postal2Game | P2GameInfoSingle | StatsScreenClassName | NOT_IN_ORIGINAL | "Postal2Game.StatsScreen" | 
Postal2Game | P2GameInfoSingle | MapScreenClassName | NOT_IN_ORIGINAL | "Postal2Game.MapScreen" | 
Postal2Game | P2GameInfoSingle | DayNames[0] | NOT_IN_ORIGINAL | "Monday" | 
Postal2Game | P2GameInfoSingle | LoadingScreens[0] | NOT_IN_ORIGINAL | Texture'p2misc_full.loading1' | 
Postal2Game | P2GameInfoSingle | DayNames[1] | NOT_IN_ORIGINAL | "Tuesday" | 
Postal2Game | P2GameInfoSingle | LoadingScreens[1] | NOT_IN_ORIGINAL | Texture'p2misc_full.loading2' | 
Postal2Game | P2GameInfoSingle | DayNames[2] | NOT_IN_ORIGINAL | "Wednesday" | 
Postal2Game | P2GameInfoSingle | LoadingScreens[2] | NOT_IN_ORIGINAL | Texture'p2misc_full.loading3' | 
Postal2Game | P2GameInfoSingle | DayNames[3] | NOT_IN_ORIGINAL | "Thursday" | 
Postal2Game | P2GameInfoSingle | LoadingScreens[3] | NOT_IN_ORIGINAL | Texture'p2misc_full.loading4' | 
Postal2Game | P2GameInfoSingle | DayNames[4] | NOT_IN_ORIGINAL | "Friday" | 
Postal2Game | P2GameInfoSingle | LoadingScreens[4] | NOT_IN_ORIGINAL | Texture'p2misc_full.loading5' | 
Postal2Game | P2GameInfoSingle | DayNames[5] | NOT_IN_ORIGINAL | "Saturday" | 
Postal2Game | P2GameInfoSingle | LoadingScreens[5] | NOT_IN_ORIGINAL | Texture'aw_textures.loading_sat' | 
Postal2Game | P2GameInfoSingle | DayNames[6] | NOT_IN_ORIGINAL | "Sunday" | 
Postal2Game | P2GameInfoSingle | LoadingScreens[6] | NOT_IN_ORIGINAL | Texture'aw_textures.loading_sun' | 
Postal2Game | P2GameInfoSingle | ForceDayOnStartup | NOT_IN_ORIGINAL | -1 | 
Postal2Game | P2GameInfoSingle | HolidayDisplayName[0] | NOT_IN_ORIGINAL | "Valentine's Day" | 
Postal2Game | P2GameInfoSingle | HolidayDisplayName[1] | NOT_IN_ORIGINAL | "St. Patrick's Day" | 
Postal2Game | P2GameInfoSingle | HolidayDisplayName[2] | NOT_IN_ORIGINAL | "April Fool's Day" | 
Postal2Game | P2GameInfoSingle | HolidayDisplayName[3] | NOT_IN_ORIGINAL | "Easter Sunday" | 
Postal2Game | P2GameInfoSingle | HolidayDisplayName[4] | NOT_IN_ORIGINAL | "Halloween" | 
Postal2Game | P2GameInfoSingle | HolidayDisplayName[5] | NOT_IN_ORIGINAL | "Night Mode" | 
Postal2Game | P2GameInfoSingle | HolidayDescription[0] | NOT_IN_ORIGINAL | "Love is in the air! Don't forget to visit the Kissing Booth!" | 
Postal2Game | P2GameInfoSingle | HolidayDescription[1] | NOT_IN_ORIGINAL | "Can you catch me lucky charms?" | 
Postal2Game | P2GameInfoSingle | HolidayDescription[2] | NOT_IN_ORIGINAL | "Adds a new feature to the main menu!" | 
Postal2Game | P2GameInfoSingle | HolidayDescription[3] | NOT_IN_ORIGINAL | "Go hunting for Easter eggs in the forest!" | 
Postal2Game | P2GameInfoSingle | HolidayDescription[4] | NOT_IN_ORIGINAL | "3spooky5me" | 
Postal2Game | P2GameInfoSingle | HolidayDescription[5] | NOT_IN_ORIGINAL | "Goes great with Halloween!" | 
Postal2Game | P2GameInfoSingle | Holidays[0] | NOT_IN_ORIGINAL | (HolidayName="SeasonalValentine",Dates=((Month=(Min=2,Max=2),Day=(Min=12,Max=16)))) | 
Postal2Game | P2GameInfoSingle | Holidays[1] | NOT_IN_ORIGINAL | (HolidayName="SeasonalStPatricks",Dates=((Month=(Min=3,Max=3),Day=(Min=14,Max=19)))) | 
Postal2Game | P2GameInfoSingle | Holidays[2] | NOT_IN_ORIGINAL | (HolidayName="SeasonalAprilFools",Dates=((Month=(Min=3,Max=3),Day=(Min=25,Max=31)),(Month=(Min=4,Max=4),Day=(Min=1,Max=1)))) | 
Postal2Game | P2GameInfoSingle | Holidays[3] | NOT_IN_ORIGINAL | (HolidayName="SeasonalEaster",Dates=((Month=(Min=4,Max=4),Day=(Min=16,Max=23),Year=(Min=2014,Max=2014)),(Month=(Min=5,Max=5),Day=(Min=1,Max=7),Year=(Min=2014,Max=2014)),(Month=(Min=4,Max=4),Day=(Min=1,Max=8),Year=(Min=2015,Max=2015)),(Month=(Min=3,Max=3),Day=(Min=23,Max=30),Year=(Min=2016,Max=2016)),(Month=(Min=4,Max=4),Day=(Min=12,Max=19),Year=(Min=2017,Max=2017)))) | 
Postal2Game | P2GameInfoSingle | Holidays[4] | NOT_IN_ORIGINAL | (HolidayName="SeasonalHalloween",Dates=((Month=(Min=10,Max=10),Day=(Min=28,Max=31)),(Month=(Min=11,Max=11),Day=(Min=1,Max=2)))) | 
Postal2Game | P2GameInfoSingle | Holidays[5] | NOT_IN_ORIGINAL | (HolidayName="NightMode",Dates=((Month=(Min=10,Max=10),Day=(Min=28,Max=31)),(Month=(Min=11,Max=11),Day=(Min=1,Max=2)))) | 
Postal2Game | P2GameInfoSingle | ArrestedScreenTex | NOT_IN_ORIGINAL | "P2Misc.Backgrounds.menu_busted" | 
Postal2Game | P2GameInfoSingle | MenuTitleTex | NOT_IN_ORIGINAL | "P2Misc.Logos.postal2underlined" | 
Postal2Game | P2GameInfoSingle | MainMenuName | NOT_IN_ORIGINAL | "Shell.MenuMain" | 
Postal2Game | P2GameInfoSingle | StartMenuName | NOT_IN_ORIGINAL | "Shell.MenuMain" | 
Postal2Game | P2GameInfoSingle | GameMenuName | NOT_IN_ORIGINAL | "Shell.MenuGame" | 
Postal2Game | P2GameInfoSingle | ClassicSaveText | NOT_IN_ORIGINAL | "(Classic)" | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[0] | NOT_IN_ORIGINAL | (ClassName="EDStuff.MP5Pickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[1] | NOT_IN_ORIGINAL | (ClassName="EDStuff.MP5AmmoPickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[2] | NOT_IN_ORIGINAL | (ClassName="EDStuff.GSelectPickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[4] | NOT_IN_ORIGINAL | (ClassName="EDStuff.GSelectAmmoPickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[5] | NOT_IN_ORIGINAL | (ClassName="EDStuff.ShearsPickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[6] | NOT_IN_ORIGINAL | (ClassName="EDStuff.AxePickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[7] | NOT_IN_ORIGINAL | (ClassName="EDStuff.BaliPickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[8] | NOT_IN_ORIGINAL | (ClassName="EDStuff.DynamitePickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[9] | NOT_IN_ORIGINAL | (ClassName="EDStuff.GrenadeLauncherPickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[10] | NOT_IN_ORIGINAL | (ClassName="AWPStuff.BaseballBatPickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[11] | NOT_IN_ORIGINAL | (ClassName="AWPStuff.ChainSawPickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[12] | NOT_IN_ORIGINAL | (ClassName="AWPStuff.DustersPickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[13] | NOT_IN_ORIGINAL | (ClassName="AWPStuff.FlamePickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[14] | NOT_IN_ORIGINAL | (ClassName="AWPStuff.SawnOffPickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[15] | NOT_IN_ORIGINAL | (ClassName="AWPStuff.NukePickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[16] | NOT_IN_ORIGINAL | (ClassName="Inventory.MrDKNadePickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[17] | NOT_IN_ORIGINAL | (ClassName="P2R.ProtestSignPickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[18] | NOT_IN_ORIGINAL | (ClassName="AWPStuff.NukeAmmoPickup") | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[19] | NOT_IN_ORIGINAL | (ClassName="AWInventory.MachetePickup",bAWPickup=True) | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[20] | NOT_IN_ORIGINAL | (ClassName="AWInventory.SledgePickup",bAWPickup=True) | 
Postal2Game | P2GameInfoSingle | NonClassicPickupList[21] | NOT_IN_ORIGINAL | (ClassName="AWInventory.ScythePickup",bAWPickup=True) | 
Postal2Game | P2GameInfoSingle | ClassicLoadTex[0] | NOT_IN_ORIGINAL | Texture'xPatchTex.Loading.loading1' | 
Postal2Game | P2GameInfoSingle | ClassicLoadTex[1] | NOT_IN_ORIGINAL | Texture'xPatchTex.Loading.loading2' | 
Postal2Game | P2GameInfoSingle | ClassicLoadTex[2] | NOT_IN_ORIGINAL | Texture'xPatchTex.Loading.loading3' | 
Postal2Game | P2GameInfoSingle | ClassicLoadTex[3] | NOT_IN_ORIGINAL | Texture'xPatchTex.Loading.loading4' | 
Postal2Game | P2GameInfoSingle | ClassicLoadTex[4] | NOT_IN_ORIGINAL | Texture'xPatchTex.Loading.loading5' | 
Postal2Game | P2GameInfoSingle | ClassicLoadTex[5] | NOT_IN_ORIGINAL | Texture'xPatchTex.Loading.loading_sat' | 
Postal2Game | P2GameInfoSingle | ClassicLoadTex[6] | NOT_IN_ORIGINAL | Texture'xPatchTex.Loading.loading_sun' | 
Postal2Game | P2MoCapPawn | bPhysicsAnimUpdate | NOT_IN_ORIGINAL | true | 
Postal2Game | P2MoCapPawn | RotationRate | NOT_IN_ORIGINAL | (Pitch=0,Yaw=35000,Roll=0) | 
Postal2Game | P2MoCapPawn | CombatRotationRate | NOT_IN_ORIGINAL | (Pitch=0,Yaw=48000,Roll=0) | 
Postal2Game | P2MoCapPawn | DeathCrawlRotationRate | NOT_IN_ORIGINAL | (Pitch=0,Yaw=500,Roll=0) | 
Postal2Game | P2MoCapPawn | DeathCrawlRadius | NOT_IN_ORIGINAL | 80 | 
Postal2Game | P2MoCapPawn | DeathCrawlHeight | NOT_IN_ORIGINAL | 12 | 
Postal2Game | P2MoCapPawn | MovementPct | NOT_IN_ORIGINAL | 1.0 | 
Postal2Game | P2MoCapPawn | DeathCrawlingPct | NOT_IN_ORIGINAL | 0.02 | 
Postal2Game | P2MoCapPawn | ProtestingPct | NOT_IN_ORIGINAL | 0.5 | 
Postal2Game | P2MoCapPawn | MarchingPct | NOT_IN_ORIGINAL | 1.0 | 
Postal2Game | P2MoCapPawn | SingleGunWalkPct | NOT_IN_ORIGINAL | 0.4 | 
Postal2Game | P2MoCapPawn | DoubleGunWalkPct | NOT_IN_ORIGINAL | 0.35 | 
Postal2Game | P2MoCapPawn | GhettoFemWalkPct | NOT_IN_ORIGINAL | 0.3 | 
Postal2Game | P2MoCapPawn | GhettoWalkPct | NOT_IN_ORIGINAL | 0.3 | 
Postal2Game | P2MoCapPawn | FemWalkPct | NOT_IN_ORIGINAL | 0.3 | 
Postal2Game | P2MoCapPawn | BlockMeleeFreq | NOT_IN_ORIGINAL | 0.05 | 
Postal2Game | P2MoCapPawn | HeadScale | NOT_IN_ORIGINAL | (X=1.0,Y=1.0,Z=1.0) | 
Postal2Game | P2MoCapPawn | bRandomizeHeadScale | NOT_IN_ORIGINAL | true | 
Postal2Game | P2MoCapPawn | DeathVelMag | NOT_IN_ORIGINAL | 150 | 
Postal2Game | P2MoCapPawn | FirstPersonMeshPrefix | NOT_IN_ORIGINAL | "FP_Dude_" | 
Postal2Game | P2MoCapPawn | TimeBetweenPainSounds | NOT_IN_ORIGINAL | 0.5 | 
Postal2Game | P2MoCapPawn | BodyHitSounds[0] | NOT_IN_ORIGINAL | Sound'MiscSounds.People.bodyhitground1' | 
Postal2Game | P2MoCapPawn | BodyHitSounds[1] | NOT_IN_ORIGINAL | Sound'MiscSounds.People.bodyhitground2' | 
Postal2Game | P2MoCapPawn | NormalStepSound | NOT_IN_ORIGINAL | Sound'MiscSounds.People.footstep' | 
Postal2Game | P2MoCapPawn | CoreMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'Characters.animAvg' | 
Postal2Game | P2MoCapPawn | TurnLeftAnim | NOT_IN_ORIGINAL | s_turn1 | 
Postal2Game | P2MoCapPawn | TurnRightAnim | NOT_IN_ORIGINAL | s_turn1 | 
Postal2Game | P2MoCapPawn | MovementAnims[0] | NOT_IN_ORIGINAL | s_walk1 | 
Postal2Game | P2MoCapPawn | MovementAnims[1] | NOT_IN_ORIGINAL | s_walkback | 
Postal2Game | P2MoCapPawn | MovementAnims[2] | NOT_IN_ORIGINAL | s_strafel | 
Postal2Game | P2MoCapPawn | MovementAnims[3] | NOT_IN_ORIGINAL | s_strafer | 
Postal2Game | P2MoCapPawn | RootBone | NOT_IN_ORIGINAL | "MALE01" | 
Postal2Game | P2MoCapPawn | HeadBone | NOT_IN_ORIGINAL | "MALE01 head" | 
Postal2Game | P2MoCapPawn | SpineBone1 | NOT_IN_ORIGINAL | "MALE01 Spine1" | 
Postal2Game | P2MoCapPawn | SpineBone2 | NOT_IN_ORIGINAL | "MALE01 Spine2" | 
Postal2Game | P2MoCapPawn | bDoTorsoTwist | NOT_IN_ORIGINAL | true | 
Postal2Game | P2MoCapPawn | Gender | NOT_IN_ORIGINAL | Gender_Male | 
Postal2Game | P2MoCapPawn | BodyType | NOT_IN_ORIGINAL | Body_Avg | 
Postal2Game | P2MoCapPawn | Tag | NOT_IN_ORIGINAL | "PitchFork" | 
Postal2Game | P2MoCapPawn | ValidDates | NOT_IN_ORIGINAL | (MonthMin=2,MonthMax=2,DayMin=12,DayMax=16) | 
Postal2Game | P2MoCapPawn | SpecialFlags | NOT_IN_ORIGINAL | (bHalloween=true) | 
Postal2Game | P2MoCapPawn | InvalidHoliday | NOT_IN_ORIGINAL | "NightMode" | 
Postal2Game | P2MoCapPawn | Lifestyle | NOT_IN_ORIGINAL | Lifestyle_Gay | 
Postal2Game | P2MoCapPawn | Race | NOT_IN_ORIGINAL | Race_Black | 
Postal2Game | P2MoCapPawn | RareTag | NOT_IN_ORIGINAL | "Rasta" | 
Postal2Game | P2MoCapPawn | IncludedMeshes | NOT_IN_ORIGINAL | SkeletalMesh'Characters.Avg_M_LS_Pants' | 
Postal2Game | P2MoCapPawn | BodySkin | NOT_IN_ORIGINAL | Texture'Halloweeen_Tex.Black_M_Devil' | 
Postal2Game | P2MoCapPawn | HeadSkin | NOT_IN_ORIGINAL | Texture'Halloweeen_Tex.SexyWitchFace' | 
Postal2Game | P2MoCapPawn | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.FemLH' | 
Postal2Game | P2MoCapPawn | ValidHoliday | NOT_IN_ORIGINAL | "SeasonalHalloween" | 
Postal2Game | P2MoCapPawn | HoldingVase | NOT_IN_ORIGINAL | -1 | 
Postal2Game | P2MoCapPawn | IdleCellPct | NOT_IN_ORIGINAL | .001 | 
Postal2Game | P2MoCapPawn | IdleFartPct | NOT_IN_ORIGINAL | .0009 | 
Postal2Game | P2MoCapPawn | IdleSneezePct | NOT_IN_ORIGINAL | .001 | 
Postal2Game | P2MoCapPawn | GroundSpeedMult | NOT_IN_ORIGINAL | 1.0 | 
Postal2Game | P2MoCapPawn | FootstepSounds[0] | NOT_IN_ORIGINAL | (SurfaceType=EST_Default,Sounds=("MoreMiscSounds.loudfootsteps.footstep1h","MoreMiscSounds.loudfootsteps.footstep2h","MoreMiscSounds.loudfootsteps.footstep4h","MoreMiscSounds.loudfootsteps.footstep5h","MoreMiscSounds.loudfootsteps.footstep6h")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[1] | NOT_IN_ORIGINAL | (SurfaceType=EST_Rock,Sounds=("MoreMiscSounds.loudfootsteps.footstep1h","MoreMiscSounds.loudfootsteps.footstep2h","MoreMiscSounds.loudfootsteps.footstep4h","MoreMiscSounds.loudfootsteps.footstep5h","MoreMiscSounds.loudfootsteps.footstep6h")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[2] | NOT_IN_ORIGINAL | (SurfaceType=EST_Dirt,Sounds=("Footsteps.BFootstepDirt1","Footsteps.BFootstepDirt2","Footsteps.BFootstepDirt4","Footsteps.BFootstepDirt5","Footsteps.BFootstepDirt6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[3] | NOT_IN_ORIGINAL | (SurfaceType=EST_Metal,Sounds=("Footsteps.BFootstepMetal1","Footsteps.BFootstepMetal2","Footsteps.BFootstepMetal4","Footsteps.BFootstepMetal5","Footsteps.BFootstepMetal6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[4] | NOT_IN_ORIGINAL | (SurfaceType=EST_Wood,Sounds=("Footsteps.BFootstepWood1","Footsteps.BFootstepWood2","Footsteps.BFootstepWood3","Footsteps.BFootstepWood4","Footsteps.BFootstepWood5","Footsteps.BFootstepWood6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[5] | NOT_IN_ORIGINAL | (SurfaceType=EST_Plant,Sounds=("Footsteps.BFootstepPlant1","Footsteps.BFootstepPlant2","Footsteps.BFootstepPlant3","Footsteps.BFootstepPlant4","Footsteps.BFootstepPlant5","Footsteps.BFootstepPlant6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[6] | NOT_IN_ORIGINAL | (SurfaceType=EST_Flesh,Sounds=("Footsteps.BFootstepFlesh1","Footsteps.BFootstepFlesh2","Footsteps.BFootstepFlesh3","Footsteps.BFootstepFlesh4","Footsteps.BFootstepFlesh5","Footsteps.BFootstepFlesh6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[7] | NOT_IN_ORIGINAL | (SurfaceType=EST_Ice,Sounds=("Footsteps.BFootstepIce1","Footsteps.BFootstepIce2","Footsteps.BFootstepIce4","Footsteps.BFootstepIce4b","Footsteps.BFootstepIce5","Footsteps.BFootstepIce5b","Footsteps.BFootstepIce6","Footsteps.BFootstepIce6b")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[8] | NOT_IN_ORIGINAL | (SurfaceType=EST_Snow,Sounds=("Footsteps.BFootstepSnow1","Footsteps.BFootstepSnow2","Footsteps.BFootstepSnow3","Footsteps.BFootstepSnow4","Footsteps.BFootstepSnow5","Footsteps.BFootstepSnow6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[9] | NOT_IN_ORIGINAL | (SurfaceType=EST_Water,Sounds=("Footsteps.BFootstepWater1","Footsteps.BFootstepWater2","Footsteps.BFootstepWater4","Footsteps.BFootstepWater5","Footsteps.BFootstepWater6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[10] | NOT_IN_ORIGINAL | (SurfaceType=EST_Glass,Sounds=("Footsteps.BFootstepGlass1","Footsteps.BFootstepGlass2","Footsteps.BFootstepGlass4","Footsteps.BFootstepGlass5","Footsteps.BFootstepGlass6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[11] | NOT_IN_ORIGINAL | (SurfaceType=EST_Sand,Sounds=("Footsteps.BFootstepSand1","Footsteps.BFootstepSand2","Footsteps.BFootstepSand4","Footsteps.BFootstepSand5","Footsteps.BFootstepSand6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[12] | NOT_IN_ORIGINAL | (SurfaceType=EST_BrokenGlass,Sounds=("Footsteps.BFootstepBrokenGlass1","Footsteps.BFootstepBrokenGlass2","Footsteps.BFootstepBrokenGlass3","Footsteps.BFootstepBrokenGlass4","Footsteps.BFootstepBrokenGlass5","Footsteps.BFootstepBrokenGlass6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[13] | NOT_IN_ORIGINAL | (SurfaceType=EST_Carpet,Sounds=("Footsteps.BFootstepCarpet1","Footsteps.BFootstepCarpet2","Footsteps.BFootstepCarpet4","Footsteps.BFootstepCarpet5","Footsteps.BFootstepCarpet6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[14] | NOT_IN_ORIGINAL | (SurfaceType=EST_Ceramic,Sounds=("Footsteps.BFootstepCeramic1","Footsteps.BFootstepCeramic2","Footsteps.BFootstepCeramic3","Footsteps.BFootstepCeramic4","Footsteps.BFootstepCeramic5","Footsteps.BFootstepCeramic6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[15] | NOT_IN_ORIGINAL | (SurfaceType=EST_MutedWood,Sounds=("Footsteps.BFootstepMutedWood1","Footsteps.BFootstepMutedWood2","Footsteps.BFootstepMutedWood3","Footsteps.BFootstepMutedWood4","Footsteps.BFootstepMutedWood5","Footsteps.BFootstepMutedWood6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[16] | NOT_IN_ORIGINAL | (SurfaceType=EST_LightMetal,Sounds=("Footsteps.BFootstepLightMetal1","Footsteps.BFootstepLightMetal2","Footsteps.BFootstepLightMetal4","Footsteps.BFootstepLightMetal5","Footsteps.BFootstepLightMetal6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[17] | NOT_IN_ORIGINAL | (SurfaceType=EST_Trash,Sounds=("Footsteps.BFootstepTrash1","Footsteps.BFootstepTrash2","Footsteps.BFootstepTrash3","Footsteps.BFootstepTrash4","Footsteps.BFootstepTrash5","Footsteps.BFootstepTrash6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[18] | NOT_IN_ORIGINAL | (SurfaceType=EST_Shit,Sounds=("Footsteps.BFootstepShit1","Footsteps.BFootstepShit2","Footsteps.BFootstepShit4","Footsteps.BFootstepShit5","Footsteps.BFootstepShit6")) | 
Postal2Game | P2MoCapPawn | FootstepSounds[19] | NOT_IN_ORIGINAL | (SurfaceType=EST_Puddle,Sounds=("Footsteps.BFootstepPuddles1","Footsteps.BFootstepPuddles2","Footsteps.BFootstepPuddles4","Footsteps.BFootstepPuddles5","Footsteps.BFootstepPuddles6")) | 
Postal2Game | P2MoCapPawn | SurfaceTypeTensions[0] | NOT_IN_ORIGINAL | (SurfaceType=EST_Default,GroundSpeedMult=1.0,GroundFriction=8.0) | 
Postal2Game | P2MoCapPawn | SurfaceTypeTensions[1] | NOT_IN_ORIGINAL | (SurfaceType=EST_Ice,GroundSpeedMult=1.1,GroundFriction=1.0) | 
Postal2Game | P2MoCapPawn | SurfaceTypeTensions[2] | NOT_IN_ORIGINAL | (SurfaceType=EST_Snow,GroundSpeedMult=0.8,GroundFriction=13.0) | 
Postal2Game | P2MoCapPawn | SurfaceTypeTensions[3] | NOT_IN_ORIGINAL | (SurfaceType=EST_Dirt,GroundSpeedMult=0.9,GroundFriction=9.0) | 
Postal2Game | P2MoCapPawn | SurfaceTypeTensions[4] | NOT_IN_ORIGINAL | (SurfaceType=EST_Sand,GroundSpeedMult=0.9,GroundFriction=10.0) | 
Postal2Game | P2MoCapPawn | SurfaceTypeTensions[5] | NOT_IN_ORIGINAL | (SurfaceType=EST_Water,GroundSpeedMult=0.8,GroundFriction=13.0) | 
Postal2Game | P2MoCapPawn | bDoFootsteps | NOT_IN_ORIGINAL | True | 
Postal2Game | P2MoCapPawn | HoldingCigarette | NOT_IN_ORIGINAL | -1 | 
Postal2Game | P2Pawn | AttackRange | VALUE_DIFF | (Min=1024,Max=2048) | (Min=0.000000,Max=0.000000)
Postal2Game | P2Player | ReplaceHandsSkins[0] | VALUE_DIFF | (NewSkin=Texture'MP_FPArms.LS_hands_robber',OldSkin=Texture'WeaponSkins.Cop_Hands') | (NewSkin=StructProperty'Postal2Game.P2Pawn.ModifyDamageByBodyLocation.XYdir',OldSkin=Class'Postal2Game.P2PowerupInv')
Postal2Game | P2Player | ReplaceHandsSkins[1] | VALUE_DIFF | (NewSkin=Texture'MP_FPArms.LS_arms.LS_hands_gimp',OldSkin=Texture'WeaponSkins.Gimp_Hands') | (NewSkin=Texture'MP_FPArms.LS_arms.LS_hands_robber',OldSkin=ObjectProperty'Postal2Game.PersonController.DetectAttacker.checkpawn')
Postal2Game | P2Player | ReplaceHandsSkins[2] | VALUE_DIFF | (NewSkin=Texture'MP_FPArms.LS_arms.LS_hands_dude',OldSkin=Texture'WeaponSkins.Dude_Hands') | (NewSkin=Class'Postal2Game.P2PowerupInv',OldSkin=Texture'WeaponSkins.Cop_Hands')
Postal2Game | P2Player | ReticleColor | VALUE_DIFF | (R=255,G=255,B=255,A=90) | (B=255,G=255,R=255,A=90)
Postal2Game | P2Player | NewReticles[8] | NOT_IN_ORIGINAL | Texture'xPatchTex.UniqueCrosshair' | 
Postal2Game | P2Player | AltHandsSkins[1] | NOT_IN_ORIGINAL | Texture'xPatchExtraTex.LS_hands_dude_black' | 
Postal2Game | P2Player | AltHandsSkins[2] | NOT_IN_ORIGINAL | Texture'xPatchExtraTex.LS_hands_dude_black2' | 
Postal2Game | P2PowerupInv | ExamineAnimType | NOT_IN_ORIGINAL | "None" | 
Postal2Game | P2PowerupPickup | RotationRate | NOT_IN_ORIGINAL | (Yaw=0) | 
Postal2Game | P2ShellCase | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Postal2Game | P2ShellMaker | DrawType | NOT_IN_ORIGINAL | DT_None | 
Postal2Game | P2TriggerVolume | BrushColor | VALUE_DIFF | (A=255,B=254,G=249,R=33) | (B=254,G=249,R=33,A=255)
Postal2Game | P2Weapon | PlayerViewOffset | VALUE_DIFF | (X=2.0000,Y=0.000000,Z=-10.0000) | (X=2.000000,Z=-10.000000)
Postal2Game | P2Weapon | FireOffset | VALUE_DIFF | (X=0,Y=-1,Z=0) | (Y=-1.000000)
Postal2Game | P2Weapon | ShakeOffsetTime | VALUE_DIFF | 1 | 2.000000
Postal2Game | P2Weapon | holdstyle | NOT_IN_ORIGINAL | WEAPONHOLDSTYLE_None | 
Postal2Game | P2Weapon | switchstyle | NOT_IN_ORIGINAL | WEAPONHOLDSTYLE_None | 
Postal2Game | P2Weapon | firingstyle | NOT_IN_ORIGINAL | WEAPONHOLDSTYLE_None | 
Postal2Game | P2Weapon | ReticleDefaultColor | VALUE_DIFF | (R=255,G=255,B=255,A=90) | (B=255,G=255,R=255,A=90)
Postal2Game | P2Weapon | ReticleColor | VALUE_DIFF | (R=255,G=255,B=255,A=90) | (B=255,G=255,R=255,A=90)
Postal2Game | P2WeaponPickup | RotationRate | NOT_IN_ORIGINAL | (Yaw=0) | 
Postal2Game | P2WeaponPickup | DeadNPCAmmoGiveRange | VALUE_DIFF | (Min=1,Max=1) | (Min=0.000000,Max=0.000000)
Postal2Game | PersonController | RotationRate | VALUE_DIFF | (Pitch=0,Yaw=50000,Roll=0) | (Yaw=50000)
Postal2Game | PickupHitPuff | UseColorScale | NOT_IN_ORIGINAL | True | 
Postal2Game | PickupHitPuff | MaxParticles | NOT_IN_ORIGINAL | 3 | 
Postal2Game | PickupHitPuff | SpinParticles | NOT_IN_ORIGINAL | True | 
Postal2Game | PickupHitPuff | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
Postal2Game | PickupHitPuff | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
Postal2Game | PickupHitPuff | UseSizeScale | NOT_IN_ORIGINAL | True | 
Postal2Game | PickupHitPuff | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=25.000000,Max=40.000000)) | 
Postal2Game | PickupHitPuff | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 5.000000 | 
Postal2Game | PickupHitPuff | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
Postal2Game | PickupHitPuff | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
Postal2Game | PickupHitPuff | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Game | PickupHitPuff | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
Postal2Game | PickupHitPuff | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
Postal2Game | PickupHitPuff | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.500000) | 
Postal2Game | PickupHitPuff | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Max=5.000000),) | 
Postal2Game | PickupHitPuff | Name | NOT_IN_ORIGINAL | "SpriteEmitter10" | 
Postal2Game | PropAnimated | LoopCount | NOT_IN_ORIGINAL | -1 | 
Postal2Game | PropAnimated | AnimAction | VALUE_DIFF | CustomAnimAction'CustomAnimAction_PBabeDefault' | CustomAnimAction'Postal2Game.CustomAnimAction_PBabeDefault'
Postal2Game | QPoint | UseExtent | VALUE_DIFF | (X=60,Y=60,Z=60) | (X=60.000000,Y=60.000000,Z=60.000000)
Postal2Game | ShockerSteamEmitter | FadeOut | NOT_IN_ORIGINAL | True | 
Postal2Game | ShockerSteamEmitter | MaxParticles | NOT_IN_ORIGINAL | 15 | 
Postal2Game | ShockerSteamEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=-10.000000,Max=10.000000)) | 
Postal2Game | ShockerSteamEmitter | SpinParticles | NOT_IN_ORIGINAL | True | 
Postal2Game | ShockerSteamEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.200000)) | 
Postal2Game | ShockerSteamEmitter | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
Postal2Game | ShockerSteamEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
Postal2Game | ShockerSteamEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=30.000000,Max=50.000000)) | 
Postal2Game | ShockerSteamEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
Postal2Game | ShockerSteamEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.wispsmoke' | Texture'Engine.S_Emitter'
Postal2Game | ShockerSteamEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
Postal2Game | ShockerSteamEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
Postal2Game | ShockerSteamEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
Postal2Game | ShockerSteamEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.500000,Max=2.000000) | 
Postal2Game | ShockerSteamEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=20.000000,Max=40.000000)) | 
Postal2Game | ShockerSteamEmitter | Name | NOT_IN_ORIGINAL | "SuperSpriteEmitter11" | 
Postal2Game | StatsScreen | PinkC | VALUE_DIFF | (G=105,R=255,B=180,A=200) | (B=180,G=105,R=255,A=200)
Postal2Game | xCatSilencer | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Postal2Game | xMuzzleFlashEmitter | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
Postal2Game | xMuzzleFlashEmitter | MaxParticles | NOT_IN_ORIGINAL | 1 | 
Postal2Game | xMuzzleFlashEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.000000)) | 
Postal2Game | xMuzzleFlashEmitter | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=0.000000)) | 
Postal2Game | xMuzzleFlashEmitter | UseSizeScale | NOT_IN_ORIGINAL | True | 
Postal2Game | xMuzzleFlashEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=25.000000,Max=25.000000)) | 
Postal2Game | xMuzzleFlashEmitter | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100.000000 | 
Postal2Game | xMuzzleFlashEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
Postal2Game | xMuzzleFlashEmitter | Texture | VALUE_DIFF | Texture'Timb.muzzleflash.machine_gun_corona' | Texture'Engine.S_Emitter'
Postal2Game | xMuzzleFlashEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Game | xMuzzleFlashEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Game | xMuzzleFlashEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
Postal2Game | xMuzzleFlashEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.05,Max=0.05) | 
Postal2Game | xMuzzleFlashEmitter | VelocityLossRange | NOT_IN_ORIGINAL | (Z=(Min=5.000000,Max=5.000000)) | 
Postal2Game | xMuzzleFlashEmitter | Name | NOT_IN_ORIGINAL | "MFEmitterBase" | 
Postal2Game | xMuzzleFlashEmitter | RemoteRole | NOT_IN_ORIGINAL | ROLE_None | 
Postal2Holidays | BoneExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-500.000000) | 
Postal2Holidays | BoneExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
Postal2Holidays | BoneExplosion | MaxParticles | NOT_IN_ORIGINAL | 6 | 
Postal2Holidays | BoneExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
Postal2Holidays | BoneExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
Postal2Holidays | BoneExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1.000000),Y=(Max=1.000000),Z=(Max=1.000000)) | 
Postal2Holidays | BoneExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000),Y=(Max=1.000000),Z=(Max=1.000000)) | 
Postal2Holidays | BoneExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
Postal2Holidays | BoneExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.100000,Max=0.300000),Y=(Min=0.100000,Max=0.300000),Z=(Min=0.500000,Max=0.600000)) | 
Postal2Holidays | BoneExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 300.000000 | 
Postal2Holidays | BoneExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
Postal2Holidays | BoneExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.darkchunks' | Texture'Engine.S_Emitter'
Postal2Holidays | BoneExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Holidays | BoneExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
Postal2Holidays | BoneExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
Postal2Holidays | BoneExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.500000,Max=1.500000) | 
Postal2Holidays | BoneExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-80.000000,Max=80.000000),Y=(Min=-80.000000,Max=80.000000),Z=(Max=250.000000)) | 
Postal2Holidays | BoneExplosion | Name | NOT_IN_ORIGINAL | "MeshEmitter1" | 
Postal2Holidays | BoneExplosion | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'Timb_mesh.Champ.champ_bone_timb' | 
Postal2Holidays | BoneTrail | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'Timb_mesh.Champ.champ_bone_timb' | 
Postal2Holidays | BoneTrail | CoordinateSystem | NOT_IN_ORIGINAL | PTCS_Relative | 
Postal2Holidays | BoneTrail | MaxParticles | NOT_IN_ORIGINAL | 5 | 
Postal2Holidays | BoneTrail | SpinParticles | NOT_IN_ORIGINAL | True | 
Postal2Holidays | BoneTrail | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.300000),Y=(Max=0.300000),Z=(Max=0.300000)) | 
Postal2Holidays | BoneTrail | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000),Y=(Max=1.000000),Z=(Max=1.000000)) | 
Postal2Holidays | BoneTrail | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=0.100000,Max=0.300000),Y=(Min=0.100000,Max=0.300000),Z=(Min=0.400000,Max=0.600000)) | 
Postal2Holidays | BoneTrail | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
Postal2Holidays | BoneTrail | Name | NOT_IN_ORIGINAL | "MeshEmitter2" | 
Postal2Holidays | BoneTrail | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 9999 | 
Postal2Holidays | BoneTrail | Acceleration | NOT_IN_ORIGINAL | (Z=-200.000000) | 
Postal2Holidays | BoneTrail | FadeOut | NOT_IN_ORIGINAL | True | 
Postal2Holidays | BoneTrail | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-5.000000,Max=5.000000)) | 
Postal2Holidays | BoneTrail | UseSizeScale | NOT_IN_ORIGINAL | True | 
Postal2Holidays | BoneTrail | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
Postal2Holidays | BoneTrail | Texture | VALUE_DIFF | Texture'nathans.Skins.darkchunks' | Texture'Engine.S_Emitter'
Postal2Holidays | BoneTrail | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Holidays | BoneTrail | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
Postal2Holidays | BoneTrail | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
Postal2Holidays | BoneTrail | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-60.000000,Max=60.000000),Y=(Min=-60.000000,Max=60.000000),Z=(Min=-60.000000,Max=60.000000)) | 
Postal2Holidays | EasterBunny | ActorID | NOT_IN_ORIGINAL | "EasterBunny" | 
Postal2Holidays | EasterBunny | BludgeonDamageCoef | NOT_IN_ORIGINAL | 5 | 
Postal2Holidays | EasterBunny | CloneMaxHealth | NOT_IN_ORIGINAL | 75 | 
Postal2Holidays | EasterBunny | GrappleRunAnimCoef | NOT_IN_ORIGINAL | 0.33 | 
Postal2Holidays | EasterBunny | FinisherRunAnimCoef | NOT_IN_ORIGINAL | 0.46 | 
Postal2Holidays | EasterBunny | RotationRate | NOT_IN_ORIGINAL | (Pitch=0,Yaw=48000,Roll=0) | 
Postal2Holidays | EasterBunny | GroundSpeed | NOT_IN_ORIGINAL | 750 | 
Postal2Holidays | EasterBunny | HealthMax | NOT_IN_ORIGINAL | 3000 | 
Postal2Holidays | EasterBunny | ControllerClass | NOT_IN_ORIGINAL | class'EasterBunnyController' | 
Postal2Holidays | EasterBunny | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunny | TakesRifleHeadShot | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunny | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunny | TakesShockerDamage | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunny | TakesPistolHeadShot | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunny | TakesChemDamage | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunny | TakesSledgeDamage | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunny | TakesMacheteDamage | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunny | TakesScytheDamage | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunny | bKeepForMovie | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunny | HeadSkin | NOT_IN_ORIGINAL | texture'EasterTextures.ninjarabbithead' | 
Postal2Holidays | EasterBunny | HeadMesh | NOT_IN_ORIGINAL | Mesh'EasterAnims.Rabbit_Head' | 
Postal2Holidays | EasterBunny | Mesh | NOT_IN_ORIGINAL | Mesh'EasterAnims.Avg_Rabbit' | 
Postal2Holidays | EasterBunny | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogVince' | 
Postal2Holidays | EasterBunny | bNoChamelBoltons | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyController | AdvancedAttacksHealthPct | NOT_IN_ORIGINAL | 0.75 | 
Postal2Holidays | EasterBunnyController | SuperAttacksHealthPct | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunnyController | FinisherAttackHealthPct | NOT_IN_ORIGINAL | 0.35 | 
Postal2Holidays | EasterBunnyController | IdleThinkDelay | NOT_IN_ORIGINAL | 0.2 | 
Postal2Holidays | EasterBunnyController | MoveThinkInterval | NOT_IN_ORIGINAL | 0.2 | 
Postal2Holidays | EasterBunnyController | MoveReachedRange | NOT_IN_ORIGINAL | 32 | 
Postal2Holidays | EasterBunnyController | EntranceAnim | NOT_IN_ORIGINAL | (Anim="s_angry",Rate=1,AnimTime=1.36) | 
Postal2Holidays | EasterBunnyController | EntranceDialog | NOT_IN_ORIGINAL | sound'EasterSounds.Misc.enterence' | 
Postal2Holidays | EasterBunnyController | bCanUseSmokeBomb | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyController | SmokeBombMinDistance | NOT_IN_ORIGINAL | 64 | 
Postal2Holidays | EasterBunnyController | SmokeBombTeleport | NOT_IN_ORIGINAL | (MoveTime=1,ReuseTime=15,UseRange=512) | 
Postal2Holidays | EasterBunnyController | SmokeBombBlendTime | NOT_IN_ORIGINAL | 0.2 | 
Postal2Holidays | EasterBunnyController | SmokeBombAnim | NOT_IN_ORIGINAL | (Anim="SmokeBomb",Rate=1,AnimTime=1.2) | 
Postal2Holidays | EasterBunnyController | SmokeBombBone | NOT_IN_ORIGINAL | "MALE01 r hand" | 
Postal2Holidays | EasterBunnyController | SmokeBombOffset | NOT_IN_ORIGINAL | (X=8,Y=-3.5,Z=0) | 
Postal2Holidays | EasterBunnyController | SmokeBombStaticMesh | NOT_IN_ORIGINAL | StaticMesh'TP_Weapons.Grenade3' | 
Postal2Holidays | EasterBunnyController | SmokeBombEmitter | NOT_IN_ORIGINAL | class'EasterBunnySmokeExplosion' | 
Postal2Holidays | EasterBunnyController | bCanUseCloneSummon | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyController | CloneSummon | NOT_IN_ORIGINAL | (MoveTime=1,ReuseTime=60,CloneDamageCoef=0.25) | 
Postal2Holidays | EasterBunnyController | CloneSummonBlendTime | NOT_IN_ORIGINAL | 0.2 | 
Postal2Holidays | EasterBunnyController | CloneSummonAnim | NOT_IN_ORIGINAL | (Anim="CloneSummon",Rate=1,AnimTime=1.36) | 
Postal2Holidays | EasterBunnyController | GroundAttackBlendTime | NOT_IN_ORIGINAL | 0.2 | 
Postal2Holidays | EasterBunnyController | GroundSwooshSound | NOT_IN_ORIGINAL | sound'WeaponSounds.foot_fire' | 
Postal2Holidays | EasterBunnyController | GroundImpactSound | NOT_IN_ORIGINAL | sound'LevelSoundsToo.library.woodCrash03' | 
Postal2Holidays | EasterBunnyController | GroundEmitterOffset | NOT_IN_ORIGINAL | (X=64,Y=0,Z=-64) | 
Postal2Holidays | EasterBunnyController | GroundRockEmitter | NOT_IN_ORIGINAL | class'EasterBunnyGroundImpact' | 
Postal2Holidays | EasterBunnyController | GroundExplosionEmitter | NOT_IN_ORIGINAL | class'EasterBunnyGroundExplosion' | 
Postal2Holidays | EasterBunnyController | DashAttackUpdateInterval | NOT_IN_ORIGINAL | 0.1 | 
Postal2Holidays | EasterBunnyController | DashCollisionCheckDist | NOT_IN_ORIGINAL | 64 | 
Postal2Holidays | EasterBunnyController | DashAttackBlendTime | NOT_IN_ORIGINAL | 0.2 | 
Postal2Holidays | EasterBunnyController | DashStartSound | NOT_IN_ORIGINAL | sound'WeaponSounds.rocket_launch' | 
Postal2Holidays | EasterBunnyController | DashAmbientSound | NOT_IN_ORIGINAL | sound'WeaponSounds.rocket_flying' | 
Postal2Holidays | EasterBunnyController | DashHitSound | NOT_IN_ORIGINAL | sound'WeaponSounds.foot_kickhead' | 
Postal2Holidays | EasterBunnyController | DashFireEmitterBurnTime | NOT_IN_ORIGINAL | 5 | 
Postal2Holidays | EasterBunnyController | DashFireEmitterPerDistance | NOT_IN_ORIGINAL | 64 | 
Postal2Holidays | EasterBunnyController | DashFireEmitterOffset | NOT_IN_ORIGINAL | (X=0,Y=0,Z=-32) | 
Postal2Holidays | EasterBunnyController | DashSmokeEmitter | NOT_IN_ORIGINAL | class'EasterBunnyDashSmoke' | 
Postal2Holidays | EasterBunnyController | DashFireEmitter | NOT_IN_ORIGINAL | class'EasterBunnyFireEmitter' | 
Postal2Holidays | EasterBunnyController | DiveKickUpdateInterval | NOT_IN_ORIGINAL | 0.1 | 
Postal2Holidays | EasterBunnyController | DiveKickCollisionCheckDist | NOT_IN_ORIGINAL | 64 | 
Postal2Holidays | EasterBunnyController | DiveKickBlendTime | NOT_IN_ORIGINAL | 0.2 | 
Postal2Holidays | EasterBunnyController | DiveKickJumpAnimPct | NOT_IN_ORIGINAL | 0.69 | 
Postal2Holidays | EasterBunnyController | DiveKickLandingAnimDelay | NOT_IN_ORIGINAL | 0.1 | 
Postal2Holidays | EasterBunnyController | DiveKickJumpAnim | NOT_IN_ORIGINAL | (Anim="DiveKickAirJump",Rate=1,AnimTime=0.86) | 
Postal2Holidays | EasterBunnyController | DiveKickStartAnim | NOT_IN_ORIGINAL | (Anim="DiveKickStart",Rate=1,AnimTime=0.63) | 
Postal2Holidays | EasterBunnyController | DiveKickLoopAnim | NOT_IN_ORIGINAL | (Anim="DashKickLoop",Rate=1,AnimTime=1) | 
Postal2Holidays | EasterBunnyController | DiveKickWallHitAnim | NOT_IN_ORIGINAL | (Anim="DiveKickWallHit",Rate=1,AnimTime=1.8) | 
Postal2Holidays | EasterBunnyController | DiveKickFallAnim | NOT_IN_ORIGINAL | (Anim="DiveKickFall",Rate=1,AnimTime=1) | 
Postal2Holidays | EasterBunnyController | DiveKickLandingAnim | NOT_IN_ORIGINAL | (Anim="DiveKickEnd",Rate=1,AnimTime=1.8) | 
Postal2Holidays | EasterBunnyController | DiveKickJumpSound | NOT_IN_ORIGINAL | sound'WeaponSounds.molotov_fire' | 
Postal2Holidays | EasterBunnyController | DiveKickStartSound | NOT_IN_ORIGINAL | sound'WeaponSounds.rocket_launch' | 
Postal2Holidays | EasterBunnyController | DiveKickAmbientSound | NOT_IN_ORIGINAL | sound'WeaponSounds.rocket_flying' | 
Postal2Holidays | EasterBunnyController | DiveKickHitSound | NOT_IN_ORIGINAL | sound'WeaponSounds.foot_kickhead' | 
Postal2Holidays | EasterBunnyController | DiveKickWallHitSound | NOT_IN_ORIGINAL | sound'WeaponSounds.foot_kickwall' | 
Postal2Holidays | EasterBunnyController | DiveKickLandEmitterOffset | NOT_IN_ORIGINAL | (X=0,Y=0,Z=-40) | 
Postal2Holidays | EasterBunnyController | DiveKickLandEmitter | NOT_IN_ORIGINAL | class'EasterBunnyGroundImpact' | 
Postal2Holidays | EasterBunnyController | bCanUseGrappleAttack | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyController | GrappleUpdateInterval | NOT_IN_ORIGINAL | 0.1 | 
Postal2Holidays | EasterBunnyController | GrappleReuseTime | NOT_IN_ORIGINAL | 20 | 
Postal2Holidays | EasterBunnyController | GrappleFallDownSpeedCoef | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunnyController | GrappleBlendTime | NOT_IN_ORIGINAL | 0.2 | 
Postal2Holidays | EasterBunnyController | GrappleLiftPct | NOT_IN_ORIGINAL | 0.17 | 
Postal2Holidays | EasterBunnyController | GrappleLiftStartOffset | NOT_IN_ORIGINAL | (X=48,Y=16,Z=0) | 
Postal2Holidays | EasterBunnyController | GrappleLiftDestOffset | NOT_IN_ORIGINAL | (X=48,Y=16,Z=32) | 
Postal2Holidays | EasterBunnyController | GrapplePrepAnim | NOT_IN_ORIGINAL | (Anim="GrabPrep",Rate=1,AnimTime=1.66) | 
Postal2Holidays | EasterBunnyController | GrappleRunAnim | NOT_IN_ORIGINAL | (Anim="GrabRun",Rate=1,AnimTime=0.63) | 
Postal2Holidays | EasterBunnyController | GrappleAttackAnim | NOT_IN_ORIGINAL | (Anim="GrabAttack",Rate=1,AnimTime=4.2) | 
Postal2Holidays | EasterBunnyController | GrappleFallAnim | NOT_IN_ORIGINAL | (Anim="GrabFallDown",Rate=1,AnimTime=1.6) | 
Postal2Holidays | EasterBunnyController | GrappleGetUpAnim | NOT_IN_ORIGINAL | (Anim="GrabGetUp",Rate=1,AnimTime=1.5) | 
Postal2Holidays | EasterBunnyController | GrappleSwooshSound | NOT_IN_ORIGINAL | sound'WeaponSounds.foot_fire' | 
Postal2Holidays | EasterBunnyController | GrappleHitSound | NOT_IN_ORIGINAL | sound'WeaponSounds.foot_kickhead' | 
Postal2Holidays | EasterBunnyController | bCanUseFinisherAttack | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyController | FinisherUpdateInterval | NOT_IN_ORIGINAL | 0.1 | 
Postal2Holidays | EasterBunnyController | FinisherReuseTime | NOT_IN_ORIGINAL | 20 | 
Postal2Holidays | EasterBunnyController | FinisherAttack | NOT_IN_ORIGINAL | (PrepTime=0.5,UppercutTime=0.75,JumpTime=0.25,FlurryPunchTime=3,DownPunchTime=0.75,LandingTime=1,FallDownTime=1.5,GetUpTime=1,RunSpeed=750,UppercutHeight=512,FallDownDamage=200,UppercutDamage=30,FlurryPunchDamage=3,DownPunchDamage=30,FlyVelocity=1024,FlyDir=(X=0.5,Y=0,Z=-0.5),FlurryViewPitch=2500,FlurryViewYaw=5000,UppercutDamageType=class'BludgeonDamage',FlurryPunchDamageType=class'BludgeonDamage',DownPunchDamageType=class'BludgeonDamage') | 
Postal2Holidays | EasterBunnyController | FinisherBlendTime | NOT_IN_ORIGINAL | 0.2 | 
Postal2Holidays | EasterBunnyController | FinisherUppercutPct | NOT_IN_ORIGINAL | 0.37 | 
Postal2Holidays | EasterBunnyController | FinisherUppercutStartOffset | NOT_IN_ORIGINAL | (X=128,Y=16,Z=0) | 
Postal2Holidays | EasterBunnyController | FinisherPrepAnim | NOT_IN_ORIGINAL | (Anim="FinisherPrep",Rate=1,AnimTime=1.36) | 
Postal2Holidays | EasterBunnyController | FinisherRunAnim | NOT_IN_ORIGINAL | (Anim="FinisherRun",Rate=1,AnimTime=0.63) | 
Postal2Holidays | EasterBunnyController | FinisherUppercutAnim | NOT_IN_ORIGINAL | (Anim="FinisherUppercut",Rate=1,AnimTime=1.43) | 
Postal2Holidays | EasterBunnyController | FinisherJumpAnim | NOT_IN_ORIGINAL | (Anim="FinisherAirJump",Rate=1,AnimTime=0.9) | 
Postal2Holidays | EasterBunnyController | FinisherFlurryPunchAnim | NOT_IN_ORIGINAL | (Anim="FinisherFlurryPunch",Rate=1,AnimTime=4.86) | 
Postal2Holidays | EasterBunnyController | FinisherDownPunchAnim | NOT_IN_ORIGINAL | (Anim="FinisherDownPunch",Rate=1,AnimTime=1.46) | 
Postal2Holidays | EasterBunnyController | FinisherJumpSound | NOT_IN_ORIGINAL | sound'WeaponSounds.molotov_fire' | 
Postal2Holidays | EasterBunnyController | FinisherSwooshSound | NOT_IN_ORIGINAL | sound'WeaponSounds.foot_fire' | 
Postal2Holidays | EasterBunnyController | FinisherHitSound | NOT_IN_ORIGINAL | sound'WeaponSounds.foot_kickhead' | 
Postal2Holidays | EasterBunnyController | KnockoutTime | NOT_IN_ORIGINAL | 2 | 
Postal2Holidays | EasterBunnyController | KnockoutSpeed | NOT_IN_ORIGINAL | 512 | 
Postal2Holidays | EasterBunnyController | KnockoutAnim | NOT_IN_ORIGINAL | (Anim="Knockout",Rate=1,AnimTime=2.73) | 
Postal2Holidays | EasterBunnyController | KnockoutLoopAnim | NOT_IN_ORIGINAL | (Anim="KnockoutLoop",Rate=1,AnimTime=1) | 
Postal2Holidays | EasterBunnyController | KnockoutItemDropVelocity | NOT_IN_ORIGINAL | 400 | 
Postal2Holidays | EasterBunnyController | KnockoutItemDropRange | NOT_IN_ORIGINAL | 32 | 
Postal2Holidays | EasterBunnyController | HumiliationWalkSpeed | NOT_IN_ORIGINAL | 112 | 
Postal2Holidays | EasterBunnyController | HumiliationTime | NOT_IN_ORIGINAL | 4 | 
Postal2Holidays | EasterBunnyController | HumiliationUpdateInterval | NOT_IN_ORIGINAL | 0.1 | 
Postal2Holidays | EasterBunnyController | HumiliationBlendTime | NOT_IN_ORIGINAL | 0.2 | 
Postal2Holidays | EasterBunnyController | HumiliationPrepAnim | NOT_IN_ORIGINAL | (Anim="s_idle_crotch",Rate=1,AnimTime=2.86) | 
Postal2Holidays | EasterBunnyController | HumiliationAnim | NOT_IN_ORIGINAL | (Anim="Squat",Rate=1,AnimTime=6.7) | 
Postal2Holidays | EasterBunnyController | HumiliationSound | NOT_IN_ORIGINAL | sound'AmbientSounds.fart1' | 
Postal2Holidays | EasterBunnyController | AttackCancelDialogChance | NOT_IN_ORIGINAL | 1 | 
Postal2Holidays | EasterBunnyController | DashHitDialogChance | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunnyController | DashHitDialogSound | NOT_IN_ORIGINAL | sound'EasterSounds.Taunts.taunt4' | 
Postal2Holidays | EasterBunnyController | DiveDialogChance | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunnyController | DiveDialogSound | NOT_IN_ORIGINAL | sound'EasterSounds.Taunts.taunt3' | 
Postal2Holidays | EasterBunnyController | GrappleGrabDialogChance | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunnyController | GrappleGrabDialogSound | NOT_IN_ORIGINAL | sound'EasterSounds.GrappleTaunts.grabattack2' | 
Postal2Holidays | EasterBunnyController | GrappleUppercutDialogChance | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | EasterBunnyController | GrappleUppercutDialogSound | NOT_IN_ORIGINAL | sound'EasterSounds.GrappleTaunts.grabattack1' | 
Postal2Holidays | EasterBunnyController | bPlayHitSound | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyController | HitSoundInterval | NOT_IN_ORIGINAL | 2 | 
Postal2Holidays | EasterBunnyController | TauntSoundInterval | NOT_IN_ORIGINAL | 20 | 
Postal2Holidays | EasterBunnyController | FightSongFadeInTime | NOT_IN_ORIGINAL | 1 | 
Postal2Holidays | EasterBunnyController | FightSongFadeOutTime | NOT_IN_ORIGINAL | 1 | 
Postal2Holidays | EasterBunnyController | FightSongName | NOT_IN_ORIGINAL | "Holy_Defication.ogg" | 
Postal2Holidays | EasterBunnyDashSmoke | UseColorScale | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyDashSmoke | FadeOut | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyDashSmoke | MaxParticles | NOT_IN_ORIGINAL | 12 | 
Postal2Holidays | EasterBunnyDashSmoke | SpinParticles | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyDashSmoke | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
Postal2Holidays | EasterBunnyDashSmoke | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1)) | 
Postal2Holidays | EasterBunnyDashSmoke | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=80,Max=90)) | 
Postal2Holidays | EasterBunnyDashSmoke | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 100 | 
Postal2Holidays | EasterBunnyDashSmoke | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
Postal2Holidays | EasterBunnyDashSmoke | Texture | VALUE_DIFF | Texture'nathans.Skins.wispsmoke' | Texture'Engine.S_Emitter'
Postal2Holidays | EasterBunnyDashSmoke | TextureUSubdivisions | NOT_IN_ORIGINAL | 2 | 
Postal2Holidays | EasterBunnyDashSmoke | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
Postal2Holidays | EasterBunnyDashSmoke | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyDashSmoke | LifetimeRange | NOT_IN_ORIGINAL | (Min=5,Max=3) | 
Postal2Holidays | EasterBunnyDashSmoke | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-240,Max=240),Y=(Min=-240,Max=240),Z=(Min=-240,Max=80)) | 
Postal2Holidays | EasterBunnyDashSmoke | Name | NOT_IN_ORIGINAL | "SpriteEmitter0" | 
Postal2Holidays | EasterBunnyFireEmitter | FadeOut | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyFireEmitter | MaxParticles | NOT_IN_ORIGINAL | 25 | 
Postal2Holidays | EasterBunnyFireEmitter | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-20,Max=20),Y=(Min=-60,Max=60)) | 
Postal2Holidays | EasterBunnyFireEmitter | SpinParticles | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyFireEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Min=0.2,Max=0.4)) | 
Postal2Holidays | EasterBunnyFireEmitter | UseSizeScale | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyFireEmitter | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=25,Max=40)) | 
Postal2Holidays | EasterBunnyFireEmitter | DrawStyle | NOT_IN_ORIGINAL | PTDS_Brighten | 
Postal2Holidays | EasterBunnyFireEmitter | Texture | VALUE_DIFF | Texture'nathans.Skins.firegroup3' | Texture'PostEd.Icons_256.FireEmitter'
Postal2Holidays | EasterBunnyFireEmitter | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Holidays | EasterBunnyFireEmitter | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
Postal2Holidays | EasterBunnyFireEmitter | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyFireEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=0.5,Max=0.6) | 
Postal2Holidays | EasterBunnyFireEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-10,Max=10),Y=(Min=-10,Max=10),Z=(Min=200,Max=330)) | 
Postal2Holidays | EasterBunnyFireEmitter | Name | NOT_IN_ORIGINAL | "SpriteEmitter0" | 
Postal2Holidays | EasterBunnyGroundExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-600) | 
Postal2Holidays | EasterBunnyGroundExplosion | MaxParticles | NOT_IN_ORIGINAL | 20 | 
Postal2Holidays | EasterBunnyGroundExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-30,Max=30),Y=(Min=-30,Max=30),Z=(Min=-30,Max=30)) | 
Postal2Holidays | EasterBunnyGroundExplosion | SpinParticles | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyGroundExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=2)) | 
Postal2Holidays | EasterBunnyGroundExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1)) | 
Postal2Holidays | EasterBunnyGroundExplosion | UseSizeScale | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyGroundExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=7,Max=15)) | 
Postal2Holidays | EasterBunnyGroundExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 300 | 
Postal2Holidays | EasterBunnyGroundExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
Postal2Holidays | EasterBunnyGroundExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.darkchunks' | Texture'Engine.S_Emitter'
Postal2Holidays | EasterBunnyGroundExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Holidays | EasterBunnyGroundExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
Postal2Holidays | EasterBunnyGroundExplosion | UseRandomSubdivision | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyGroundExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=1,Max=1.500000) | 
Postal2Holidays | EasterBunnyGroundExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-600,Max=600),Y=(Min=-600,Max=600),Z=(Max=500)) | 
Postal2Holidays | EasterBunnyGroundExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter0" | 
Postal2Holidays | EasterBunnyGroundImpact | UseColorScale | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyGroundImpact | FadeOut | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyGroundImpact | MaxParticles | NOT_IN_ORIGINAL | 20 | 
Postal2Holidays | EasterBunnyGroundImpact | SpinParticles | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyGroundImpact | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=2)) | 
Postal2Holidays | EasterBunnyGroundImpact | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1)) | 
Postal2Holidays | EasterBunnyGroundImpact | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=7,Max=15)) | 
Postal2Holidays | EasterBunnyGroundImpact | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 300 | 
Postal2Holidays | EasterBunnyGroundImpact | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
Postal2Holidays | EasterBunnyGroundImpact | Texture | VALUE_DIFF | Texture'nathans.Skins.darkchunks' | Texture'Engine.S_Emitter'
Postal2Holidays | EasterBunnyGroundImpact | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Holidays | EasterBunnyGroundImpact | TextureVSubdivisions | NOT_IN_ORIGINAL | 2 | 
Postal2Holidays | EasterBunnyGroundImpact | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyGroundImpact | LifetimeRange | NOT_IN_ORIGINAL | (Min=1,Max=1.500000) | 
Postal2Holidays | EasterBunnyGroundImpact | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-600,Max=600),Y=(Min=-600,Max=600),Z=(Max=500)) | 
Postal2Holidays | EasterBunnyGroundImpact | Name | NOT_IN_ORIGINAL | "SpriteEmitter1" | 
Postal2Holidays | EasterBunnyGroundImpact | Acceleration | NOT_IN_ORIGINAL | (Z=-600) | 
Postal2Holidays | EasterBunnyGroundImpact | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-30,Max=30),Y=(Min=-30,Max=30),Z=(Min=-30,Max=30)) | 
Postal2Holidays | EasterBunnyGroundImpact | UseSizeScale | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterBunnyGroundImpact | UseRandomSubdivision | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterEgg | Health | NOT_IN_ORIGINAL | 3 | 
Postal2Holidays | EasterEgg | RespawnTime | NOT_IN_ORIGINAL | 30 | 
Postal2Holidays | EasterEgg | BreakSound | NOT_IN_ORIGINAL | sound'MiscSounds.Props.plastichitsground1' | 
Postal2Holidays | EasterEgg | ItemDropRange | NOT_IN_ORIGINAL | 32 | 
Postal2Holidays | EasterEgg | ItemDropVelocity | NOT_IN_ORIGINAL | 400 | 
Postal2Holidays | EasterEgg | bEdShouldSnap | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterEgg | DrawScale | NOT_IN_ORIGINAL | 1.05 | 
Postal2Holidays | EasterEgg | DrawType | NOT_IN_ORIGINAL | DT_StaticMesh | 
Postal2Holidays | EasterEgg | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'MRT_Easterprops.Egg_Static' | 
Postal2Holidays | EasterEgg | PrePivot | NOT_IN_ORIGINAL | (X=0,Y=0,Z=34) | 
Postal2Holidays | EasterEgg | bCollideActors | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterEgg | bBlockActors | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterEgg | bBlockPlayers | NOT_IN_ORIGINAL | true | 
Postal2Holidays | EasterEgg | Group | NOT_IN_ORIGINAL | "None,SeasonalEaster" | 
Postal2Holidays | EasterEggBreakEmitter | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'MRT_Easterprops.egg_bottom' | 
Postal2Holidays | EasterEggBreakEmitter | Acceleration | NOT_IN_ORIGINAL | (Z=-800) | 
Postal2Holidays | EasterEggBreakEmitter | MaxParticles | NOT_IN_ORIGINAL | 1 | 
Postal2Holidays | EasterEggBreakEmitter | UseCollision | NOT_IN_ORIGINAL | 5rue | 
Postal2Holidays | EasterEggBreakEmitter | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.5,Max=0.5),Y=(Min=0.5,Max=0.5),Z=(Min=0.5,Max=0.5)) | 
Postal2Holidays | EasterEggBreakEmitter | SpinParticles | NOT_IN_ORIGINAL | 5rue | 
Postal2Holidays | EasterEggBreakEmitter | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=1),Y=(Max=1),Z=(Max=1)) | 
Postal2Holidays | EasterEggBreakEmitter | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1),Y=(Max=1),Z=(Max=1)) | 
Postal2Holidays | EasterEggBreakEmitter | UseSizeScale | NOT_IN_ORIGINAL | 5rue | 
Postal2Holidays | EasterEggBreakEmitter | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 300 | 
Postal2Holidays | EasterEggBreakEmitter | LifetimeRange | NOT_IN_ORIGINAL | (Min=3,Max=4) | 
Postal2Holidays | EasterEggBreakEmitter | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-400,Max=400),Y=(Min=-400,Max=400),Z=(Max=300)) | 
Postal2Holidays | EasterEggBreakEmitter | name | NOT_IN_ORIGINAL | "MeshEmitter0" | 
Postal2Holidays | EasterEggBreakEmitter | StartLocationRange | NOT_IN_ORIGINAL | (Z=(Min=-32,Max=-32)) | 
Postal2Holidays | EasterEggBreakEmitter | Name | NOT_IN_ORIGINAL | "MeshEmitter1" | 
Postal2Holidays | GaryGhost | ActorID | NOT_IN_ORIGINAL | "Ghost" | 
Postal2Holidays | GaryGhost | Color | NOT_IN_ORIGINAL | (A=128,G=255,B=255,R=255) | 
Postal2Holidays | GaryGhost | AlphaBlend | NOT_IN_ORIGINAL | True | 
Postal2Holidays | GaryGhost | Material | NOT_IN_ORIGINAL | Texture'ChameleonSkins.Special.Gary' | 
Postal2Holidays | GaryGhost | Mesh | NOT_IN_ORIGINAL | Mesh'Halloweeen_Anims.GhostGary' | 
Postal2Holidays | GaryGhost | Skins[0] | NOT_IN_ORIGINAL | ColorModifier'WhitePlastic' | 
Postal2Holidays | GaryGhost | Skins[1] | NOT_IN_ORIGINAL | ColorModifier'GaryHead' | 
Postal2Holidays | GaryGhost | Skins[2] | NOT_IN_ORIGINAL | ColorModifier'GaryBody' | 
Postal2Holidays | GaryGhost | HeadSkin | NOT_IN_ORIGINAL | ColorModifier'GaryHead' | 
Postal2Holidays | GaryGhost | HeadMesh | NOT_IN_ORIGINAL | Mesh'Heads.Gary' | 
Postal2Holidays | GaryGhost | CharacterType | NOT_IN_ORIGINAL | CHARACTER_Mini | 
Postal2Holidays | GaryGhost | CoreMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'Halloweeen_Anims.animMiniGhost' | 
Postal2Holidays | GaryGhost | DialogClass | NOT_IN_ORIGINAL | class'BasePeople.DialogGary' | 
Postal2Holidays | GaryGhost | PeeBody | NOT_IN_ORIGINAL | class'UrineSmallBodyDrip' | 
Postal2Holidays | GaryGhost | GasBody | NOT_IN_ORIGINAL | class'GasSmallBodyDrip' | 
Postal2Holidays | GaryGhost | bPersistent | NOT_IN_ORIGINAL | true | 
Postal2Holidays | GaryGhost | bKeepForMovie | NOT_IN_ORIGINAL | true | 
Postal2Holidays | GaryGhost | AnimGroupUsed | NOT_IN_ORIGINAL | -1 | 
Postal2Holidays | GaryGhost | ControllerClass | NOT_IN_ORIGINAL | class'GaryGhostController' | 
Postal2Holidays | GaryGhost | HealthMax | NOT_IN_ORIGINAL | 550.0 | 
Postal2Holidays | GaryGhost | bNoDismemberment | NOT_IN_ORIGINAL | true | 
Postal2Holidays | GaryGhost | AW_SPMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'AWGary_Characters.animMini_AW' | 
Postal2Holidays | GaryGhost | HEAD_RATIO_OF_FULL_HEIGHT | NOT_IN_ORIGINAL | 0.1 | 
Postal2Holidays | GaryGhostController | DestReachedRange | VALUE_DIFF | 128.0f | 128.000000
Postal2Holidays | GaryGhostController | IdleThinkInterval | VALUE_DIFF | 0.1f | 0.100000
Postal2Holidays | GaryGhostController | WanderThinkInterval | VALUE_DIFF | 0.1f | 0.100000
Postal2Holidays | GaryGhostController | IdleSoundInterval | VALUE_DIFF | 20.f | 20.000000
Postal2Holidays | GaryGhostController | FadeAnim | VALUE_DIFF | (Anim="s_base1",Rate=1.0f,AnimTime=1.00f) | (Anim="Anim",Rate=0.000000,AnimTime=-0.000000)
Postal2Holidays | GaryGhostController | WalkSpeed | VALUE_DIFF | 112.0f | 112.000000
Postal2Holidays | GaryGhostController | VisionFOV | VALUE_DIFF | 90.0f | 90.000000
Postal2Holidays | GaryGhostController | VisionRange | VALUE_DIFF | 512.0f | 512.000000
Postal2Holidays | HolidaySpawner | Spawns[0] | NOT_IN_ORIGINAL | (Pawns=(class'SkeletonKamikaze'),HolidayName="SeasonalHalloween",SpawnChancePct=0.05,SpawnLocation=ES_SpawnRadius_WhenSeen,SpawnRadiusMin=400,SpawnRadiusMax=2000,SpawnEffect=class'SkeletonSpawnEffect',SpawnMarker=class'AnimalAttackMarker',SpawnMarkerRadius=250) | 
Postal2Holidays | HolidaySpawner | Spawns[1] | NOT_IN_ORIGINAL | (Pawns=(class'SkeletonMace'),HolidayName="SeasonalHalloween",SpawnChancePct=0.05,SpawnLocation=ES_SpawnRadius_WhenSeen,SpawnRadiusMin=400,SpawnRadiusMax=2000,SpawnEffect=class'SkeletonSpawnEffect',SpawnMarker=class'AnimalAttackMarker',SpawnMarkerRadius=250) | 
Postal2Holidays | HolidaySpawner | Spawns[2] | NOT_IN_ORIGINAL | (Pawns=(class'SkeletonSword'),HolidayName="SeasonalHalloween",SpawnChancePct=0.04,SpawnLocation=ES_SpawnRadius_WhenSeen,SpawnRadiusMin=400,SpawnRadiusMax=2000,SpawnEffect=class'SkeletonSpawnEffect',SpawnMarker=class'AnimalAttackMarker',SpawnMarkerRadius=250) | 
Postal2Holidays | HolidaySpawner | Spawns[3] | NOT_IN_ORIGINAL | (Pawns=(class'SkeletonSwordShield'),HolidayName="SeasonalHalloween",SpawnChancePct=0.04,SpawnLocation=ES_SpawnRadius_WhenSeen,SpawnRadiusMin=400,SpawnRadiusMax=2000,SpawnEffect=class'SkeletonSpawnEffect',SpawnMarker=class'AnimalAttackMarker',SpawnMarkerRadius=250) | 
Postal2Holidays | HolidaySpawner | Spawns[4] | NOT_IN_ORIGINAL | (Pawns=(class'GaryGhost'),HolidayName="SeasonalHalloween",SpawnChancePct=0.03,SpawnLocation=ES_SpawnRadius_NotSeen,SpawnRadiusMin=1000,SpawnRadiusMax=10000,MaxSpawnedPerLevel=1) | 
Postal2Holidays | HotBitchFireEmitter | Lifespan | NOT_IN_ORIGINAL | 0.0f | 
Postal2Holidays | LeprechaunController | bRandomizeStartLocation | NOT_IN_ORIGINAL | true | 
Postal2Holidays | LeprechaunController | bControlAnimations | NOT_IN_ORIGINAL | true | 
Postal2Holidays | LeprechaunController | LeprechaunSpawnChance | NOT_IN_ORIGINAL | 0.75f | 
Postal2Holidays | LeprechaunController | DestReachedRange | NOT_IN_ORIGINAL | 128.0f | 
Postal2Holidays | LeprechaunController | PotofGoldReachedRange | NOT_IN_ORIGINAL | 512.0f | 
Postal2Holidays | LeprechaunController | IdleThinkInterval | NOT_IN_ORIGINAL | 0.1f | 
Postal2Holidays | LeprechaunController | WanderThinkInterval | NOT_IN_ORIGINAL | 0.1f | 
Postal2Holidays | LeprechaunController | RunToPotThinkInterval | NOT_IN_ORIGINAL | 0.1f | 
Postal2Holidays | LeprechaunController | RunTauntInterval | NOT_IN_ORIGINAL | 3.0f | 
Postal2Holidays | LeprechaunController | FallAnim | NOT_IN_ORIGINAL | (Anim="s_explosion_fore_inplace",Rate=1.0f,AnimTime=1.46f) | 
Postal2Holidays | LeprechaunController | ScreamAnim | NOT_IN_ORIGINAL | (Anim="s_scream",Rate=1.0f,AnimTime=4.03f) | 
Postal2Holidays | LeprechaunController | DiveAnim | NOT_IN_ORIGINAL | (Anim="gary_pot_dive_inplace",Rate=0.35f,AnimTime=1.1f) | 
Postal2Holidays | LeprechaunController | ScreamSound | NOT_IN_ORIGINAL | sound'GaryDialog.gary_firescream' | 
Postal2Holidays | LeprechaunController | WalkSpeed | NOT_IN_ORIGINAL | 112.0f | 
Postal2Holidays | LeprechaunController | RunSpeed | NOT_IN_ORIGINAL | 550.0f | 
Postal2Holidays | LeprechaunController | GaryAnimHeightScale | NOT_IN_ORIGINAL | 0.66f | 
Postal2Holidays | LeprechaunController | RunAnimScale | NOT_IN_ORIGINAL | 0.5f | 
Postal2Holidays | LeprechaunController | PotOfGoldJumpTime | NOT_IN_ORIGINAL | 2.0f | 
Postal2Holidays | LeprechaunController | PotOfGoldJumpHeight | NOT_IN_ORIGINAL | 384.0f | 
Postal2Holidays | LeprechaunController | VisionFOV | NOT_IN_ORIGINAL | 90.0f | 
Postal2Holidays | LeprechaunController | VisionRange | NOT_IN_ORIGINAL | 2048.0f | 
Postal2Holidays | LeprechaunExplosion | ExplosionRadius | NOT_IN_ORIGINAL | 0.0f | 
Postal2Holidays | LeprechaunExplosion | ExplosionDamage | NOT_IN_ORIGINAL | 0.0f | 
Postal2Holidays | LeprechaunGary | ActorID | NOT_IN_ORIGINAL | "Leprechaun" | 
Postal2Holidays | LeprechaunGary | LeprechaunCashDropCount | NOT_IN_ORIGINAL | 25 | 
Postal2Holidays | LeprechaunGary | LeprechaunCashAmount | NOT_IN_ORIGINAL | 250 | 
Postal2Holidays | LeprechaunGary | LeprechaunCashDropVel | NOT_IN_ORIGINAL | 512.0f | 
Postal2Holidays | LeprechaunGary | LeprechaunDeathCurlHealthtPct | NOT_IN_ORIGINAL | 0.5f | 
Postal2Holidays | LeprechaunGary | ControllerClass | NOT_IN_ORIGINAL | class'LeprechaunController' | 
Postal2Holidays | LeprechaunGary | HealthMax | NOT_IN_ORIGINAL | 550.0f | 
Postal2Holidays | LeprechaunGary | DrawScale | NOT_IN_ORIGINAL | 0.75f | 
Postal2Holidays | LeprechaunGary | HeadScale | NOT_IN_ORIGINAL | (X=0.75f,Y=0.75f,Z=0.75f) | 
Postal2Holidays | LeprechaunGary | CollisionHeight | NOT_IN_ORIGINAL | 54.0f | 
Postal2Holidays | LeprechaunGary | CollisionRadius | NOT_IN_ORIGINAL | 21.0f | 
Postal2Holidays | LeprechaunGary | VoicePitch | NOT_IN_ORIGINAL | 1.5f | 
Postal2Holidays | LeprechaunGary | HeadSkin | NOT_IN_ORIGINAL | texture'MRT_Stpatricks.Gary_StPatrick2' | 
Postal2Holidays | LeprechaunGary | Group | NOT_IN_ORIGINAL | "SeasonalStPatricks" | 
Postal2Holidays | LeprechaunGary | TakesShotgunHeadShot | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | LeprechaunGary | TakesRifleHeadShot | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | LeprechaunGary | TakesOnFireDamage | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | LeprechaunGary | TakesAnthraxDamage | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | LeprechaunGary | TakesShockerDamage | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | LeprechaunGary | TakesPistolHeadShot | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | LeprechaunGary | TakesChemDamage | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | LeprechaunGary | TakesSledgeDamage | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | LeprechaunGary | TakesMacheteDamage | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | LeprechaunGary | TakesScytheDamage | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | LeprechaunGaryInteraction | WishButtonFont | NOT_IN_ORIGINAL | Font'P2Fonts.Fancy48' | 
Postal2Holidays | LeprechaunGaryInteraction | ButtonTexture | NOT_IN_ORIGINAL | texture'P2ETextures.VendingMachine.button_bg' | 
Postal2Holidays | LeprechaunGaryInv | WishType | NOT_IN_ORIGINAL | WT_None | 
Postal2Holidays | LeprechaunGaryInv | DickGrowTime | VALUE_DIFF | 4.0f | 4.000000
Postal2Holidays | LeprechaunGaryInv | DickGrowSize | VALUE_DIFF | 0.5f | 0.500000
Postal2Holidays | LeprechaunGaryInv | InfernoDuration | VALUE_DIFF | 45.0f | 45.000000
Postal2Holidays | LeprechaunGaryInv | InfernoExplosionInterval | VALUE_DIFF | 0.25f | 0.250000
Postal2Holidays | LeprechaunGaryInv | HotBitchesAttackDelay | VALUE_DIFF | 0.1f | 0.100000
Postal2Holidays | LeprechaunGaryInv | MiniDudeThirdPersonViewTime | VALUE_DIFF | 5.0f | 5.000000
Postal2Holidays | OnTopVolume | BrushColor | VALUE_DIFF | (A=255,B=238,G=0,R=238) | (B=238,R=238,A=255)
Postal2Holidays | PotOfGold | PotOfGoldCashDropVel | VALUE_DIFF | 768.0f | 768
Postal2Holidays | PotOfGold | PotOfGoldCashOffset | VALUE_DIFF | 96.0f | 96.000000
Postal2Holidays | PotOfGold | PotOfGoldCashDropTime | VALUE_DIFF | 5.0f | 5.000000
Postal2Holidays | PotOfGold | PotOfGoldBeaconOffset | VALUE_DIFF | 64.0f | 64.000000
Postal2Holidays | PotOfGold | CollisionHeight | VALUE_DIFF | 80.0f | 80.000000
Postal2Holidays | PotOfGold | CollisionRadius | VALUE_DIFF | 48.0f | 48.000000
Postal2Holidays | PotOfGoldBeacon | RainbowInitTime | VALUE_DIFF | 2.0f | 2.000000
Postal2Holidays | PotOfGoldBeacon | RainbowGrowRadius | VALUE_DIFF | 1024.0f | 1024.000000
Postal2Holidays | PotOfGoldBeacon | RainbowGrowRatio | VALUE_DIFF | 1024.0f | 1024.000000
Postal2Holidays | PotOfGoldBeacon | DrawScale3D | VALUE_DIFF | (Z=4.0f) | (X=1.000000,Y=1.000000,Z=4.000000)
Postal2Holidays | PotOfGoldNode | PotOfGoldGroundOffset | NOT_IN_ORIGINAL | 0.0f | 
Postal2Holidays | SkeletonBase | ActorID | NOT_IN_ORIGINAL | "Skeleton" | 
Postal2Holidays | SkeletonBase | ControllerClass | NOT_IN_ORIGINAL | class'ZombieController' | 
Postal2Holidays | SkeletonBase | Mesh | NOT_IN_ORIGINAL | SkeletalMesh'Halloweeen_Anims.DirtyHarry' | 
Postal2Holidays | SkeletonBase | HeadMesh | NOT_IN_ORIGINAL | SkeletalMesh'Halloweeen_Anims.Skull' | 
Postal2Holidays | SkeletonBase | HeadSkin | NOT_IN_ORIGINAL | Texture'Halloweeen_Tex.skull_diff' | 
Postal2Holidays | SkeletonBase | HeadClass | NOT_IN_ORIGINAL | class'SkeletonHead' | 
Postal2Holidays | SkeletonBase | Gang | NOT_IN_ORIGINAL | "Skeletons" | 
Postal2Holidays | SkeletonBase | GibsClass | NOT_IN_ORIGINAL | class'SkeletonExplosion' | 
Postal2Holidays | SkeletonBase | FleshHit | NOT_IN_ORIGINAL | Sound'AWSoundFX.Machete.machetehitwall' | 
Postal2Holidays | SkeletonBase | CutLimbSound | NOT_IN_ORIGINAL | Sound'AWSoundFX.Machete.machetehitwall' | 
Postal2Holidays | SkeletonBase | CutInHalfSound | NOT_IN_ORIGINAL | Sound'AWSoundFX.Scythe.scythehitwall' | 
Postal2Holidays | SkeletonBase | BladeCleaveNeckSound | NOT_IN_ORIGINAL | Sound'AWSoundFX.Machete.machetehitwall' | 
Postal2Holidays | SkeletonBase | HealthMax | NOT_IN_ORIGINAL | 120 | 
Postal2Holidays | SkeletonBase | GenDifficultyMod | NOT_IN_ORIGINAL | 3 | 
Postal2Holidays | SkeletonBase | ChargeFreq | NOT_IN_ORIGINAL | 0.450000 | 
Postal2Holidays | SkeletonBase | VomitFreq | NOT_IN_ORIGINAL | 0.500000 | 
Postal2Holidays | SkeletonBase | SpitSpeedMin | NOT_IN_ORIGINAL | 600.000000 | 
Postal2Holidays | SkeletonBase | SpitSpeedMax | NOT_IN_ORIGINAL | 1000.000000 | 
Postal2Holidays | SkeletonBase | WalkAttackTimeHalf | NOT_IN_ORIGINAL | 1.000000 | 
Postal2Holidays | SkeletonBase | ChargeAttackTimeHalf | NOT_IN_ORIGINAL | 0.500000 | 
Postal2Holidays | SkeletonBase | CrawlAttackTimeHalf | NOT_IN_ORIGINAL | 1.500000 | 
Postal2Holidays | SkeletonBase | PreSledgeChargeFreq | NOT_IN_ORIGINAL | 0.700000 | 
Postal2Holidays | SkeletonBase | PreSledgeAttackFreq | NOT_IN_ORIGINAL | 0.700000 | 
Postal2Holidays | SkeletonBase | PreSledgeFleeFreq | NOT_IN_ORIGINAL | 0.900000 | 
Postal2Holidays | SkeletonBase | AttackChanceSmash | NOT_IN_ORIGINAL | 0.5 | 
Postal2Holidays | SkeletonBase | bVomitLeadsTarget | NOT_IN_ORIGINAL | true | 
Postal2Holidays | SkeletonBase | VomitClass | NOT_IN_ORIGINAL | class'SkeletonProjectileZombie' | 
Postal2Holidays | SkeletonBase | VomitDamage | NOT_IN_ORIGINAL | 50 | 
Postal2Holidays | SkeletonBase | ZWalkPct | NOT_IN_ORIGINAL | 0.35 | 
Postal2Holidays | SkeletonBase | SwipeDamage | NOT_IN_ORIGINAL | 20 | 
Postal2Holidays | SkeletonBase | SmashDamage | NOT_IN_ORIGINAL | 50 | 
Postal2Holidays | SkeletonBase | BaseMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'Halloweeen_Anims.animAvg' | 
Postal2Holidays | SkeletonController | IdleWaitTime | VALUE_DIFF | (Min=2,Max=3) | (Min=0.000000,Max=0.000000)
Postal2Holidays | SkeletonController | RiseFromGraveAnim | VALUE_DIFF | (Anim="s_getsummon",AnimTime=2.36) | (Anim="Anim",Rate=0.000000,AnimTime=0.000000)
Postal2Holidays | SkeletonExplosion | StaticMesh | NOT_IN_ORIGINAL | StaticMesh'Timb_mesh.Champ.champ_bone_timb' | 
Postal2Holidays | SkeletonExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-800) | 
Postal2Holidays | SkeletonExplosion | MaxParticles | NOT_IN_ORIGINAL | 8 | 
Postal2Holidays | SkeletonExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-10,Max=10),Y=(Min=-10,Max=10),Z=(Min=-30,Max=30)) | 
Postal2Holidays | SkeletonExplosion | UseCollision | NOT_IN_ORIGINAL | true | 
Postal2Holidays | SkeletonExplosion | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.5,Max=0.5),Y=(Min=0.5,Max=0.5),Z=(Min=0.5,Max=0.5)) | 
Postal2Holidays | SkeletonExplosion | SpinParticles | NOT_IN_ORIGINAL | true | 
Postal2Holidays | SkeletonExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.1)) | 
Postal2Holidays | SkeletonExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1)) | 
Postal2Holidays | SkeletonExplosion | UseSizeScale | NOT_IN_ORIGINAL | true | 
Postal2Holidays | SkeletonExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=100,Max=150)) | 
Postal2Holidays | SkeletonExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 300 | 
Postal2Holidays | SkeletonExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=4,Max=5) | 
Postal2Holidays | SkeletonExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-400,Max=400),Y=(Min=-400,Max=400),Z=(Max=300)) | 
Postal2Holidays | SkeletonExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter0" | 
Postal2Holidays | SkeletonExplosion | UseColorScale | NOT_IN_ORIGINAL | true | 
Postal2Holidays | SkeletonExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
Postal2Holidays | SkeletonExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
Postal2Holidays | SkeletonExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Holidays | SkeletonExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
Postal2Holidays | SkeletonExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | true | 
Postal2Holidays | SkeletonHeadEffects | Acceleration | NOT_IN_ORIGINAL | (Z=-1000.000000) | 
Postal2Holidays | SkeletonHeadEffects | UseCollision | NOT_IN_ORIGINAL | True | 
Postal2Holidays | SkeletonHeadEffects | DampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.500000,Max=0.500000),Y=(Min=0.500000,Max=0.500000),Z=(Max=0.300000)) | 
Postal2Holidays | SkeletonHeadEffects | UseColorScale | NOT_IN_ORIGINAL | True | 
Postal2Holidays | SkeletonHeadEffects | MaxParticles | NOT_IN_ORIGINAL | 4 | 
Postal2Holidays | SkeletonHeadEffects | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-5.000000,Max=5.000000),Y=(Min=-5.000000,Max=5.000000),Z=(Min=-5.000000,Max=5.000000)) | 
Postal2Holidays | SkeletonHeadEffects | SpinParticles | NOT_IN_ORIGINAL | True | 
Postal2Holidays | SkeletonHeadEffects | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=0.100000)) | 
Postal2Holidays | SkeletonHeadEffects | DampRotation | NOT_IN_ORIGINAL | True | 
Postal2Holidays | SkeletonHeadEffects | RotationDampingFactorRange | NOT_IN_ORIGINAL | (X=(Min=0.100000,Max=0.300000)) | 
Postal2Holidays | SkeletonHeadEffects | UseSizeScale | NOT_IN_ORIGINAL | True | 
Postal2Holidays | SkeletonHeadEffects | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=40.000000,Max=90.000000)) | 
Postal2Holidays | SkeletonHeadEffects | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 300.000000 | 
Postal2Holidays | SkeletonHeadEffects | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
Postal2Holidays | SkeletonHeadEffects | Texture | VALUE_DIFF | Texture'nathans.Skins.smoke5' | Texture'Engine.S_Emitter'
Postal2Holidays | SkeletonHeadEffects | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Holidays | SkeletonHeadEffects | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
Postal2Holidays | SkeletonHeadEffects | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
Postal2Holidays | SkeletonHeadEffects | LifetimeRange | NOT_IN_ORIGINAL | (Min=2.000000,Max=3.000000) | 
Postal2Holidays | SkeletonHeadEffects | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-120.000000,Max=120.000000),Y=(Min=-120.000000,Max=120.000000),Z=(Max=240.000000)) | 
Postal2Holidays | SkeletonHeadEffects | Name | NOT_IN_ORIGINAL | "SpriteEmitter59" | 
Postal2Holidays | SkeletonHeadEffects | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Forward | 
Postal2Holidays | SkeletonHeadEffects | UniformSize | NOT_IN_ORIGINAL | True | 
Postal2Holidays | SkeletonHeadEffects | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
Postal2Holidays | SkeletonHeadEffects | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
Postal2Holidays | SkeletonKamikaze | CoreMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'AWCharacters.animAvg_AW' | 
Postal2Holidays | SkeletonKamikaze | ExplosionEmitterClass | NOT_IN_ORIGINAL | class'SkeletonKamikazeExplosion' | 
Postal2Holidays | SkeletonKamikaze | BombBeepMarker | NOT_IN_ORIGINAL | class'GunfireMarker' | 
Postal2Holidays | SkeletonKamikaze | SuicideSound | NOT_IN_ORIGINAL | sound'HabibDialog.habib_ailili' | 
Postal2Holidays | SkeletonKamikaze | Health | NOT_IN_ORIGINAL | 50 | 
Postal2Holidays | SkeletonKamikaze | ZWalkPct | NOT_IN_ORIGINAL | 0.15 | 
Postal2Holidays | SkeletonKamikaze | ControllerClass | NOT_IN_ORIGINAL | class'SkeletonKamikazeController' | 
Postal2Holidays | SkeletonKamikazeController | SkeletonIdleAnim | VALUE_DIFF | (Anim="z_idle_stand",Rate=1,AnimTime=1.93) | (Anim="Anim",Rate=0.000000,AnimTime=-0.000000)
Postal2Holidays | SkeletonKamikazeController | SkeletonWalkAnim | VALUE_DIFF | (Anim="z_walk2",Rate=1,AnimTime=1.93) | (Anim="Anim",Rate=0.000000,AnimTime=-0.000000)
Postal2Holidays | SkeletonKamikazeController | SkeletonRunAnim | VALUE_DIFF | (Anim="z_charge",Rate=1,AnimTime=1.66) | (Anim="Anim",Rate=0.000000,AnimTime=-0.000000)
Postal2Holidays | SkeletonKamikazeController | FinalWordsAnim | VALUE_DIFF | (Anim="s_midfinger",AnimTime=2.13) | (Anim="Anim",Rate=0.000000,AnimTime=0.000000)
Postal2Holidays | SkeletonKamikazeExplosion | MaxParticles | NOT_IN_ORIGINAL | 25 | 
Postal2Holidays | SkeletonKamikazeExplosion | StartLocationRange | NOT_IN_ORIGINAL | (X=(Min=-3.000000,Max=3.000000),Y=(Min=-3.000000,Max=3.000000),Z=(Min=-3.000000,Max=3.000000)) | 
Postal2Holidays | SkeletonKamikazeExplosion | SpinParticles | NOT_IN_ORIGINAL | True | 
Postal2Holidays | SkeletonKamikazeExplosion | SpinsPerSecondRange | NOT_IN_ORIGINAL | (X=(Max=2.000000)) | 
Postal2Holidays | SkeletonKamikazeExplosion | StartSpinRange | NOT_IN_ORIGINAL | (X=(Max=1.000000)) | 
Postal2Holidays | SkeletonKamikazeExplosion | UseSizeScale | NOT_IN_ORIGINAL | True | 
Postal2Holidays | SkeletonKamikazeExplosion | StartSizeRange | NOT_IN_ORIGINAL | (X=(Min=5.000000,Max=35.000000)) | 
Postal2Holidays | SkeletonKamikazeExplosion | InitialParticlesPerSecond | NOT_IN_ORIGINAL | 300.000000 | 
Postal2Holidays | SkeletonKamikazeExplosion | DrawStyle | NOT_IN_ORIGINAL | PTDS_AlphaBlend | 
Postal2Holidays | SkeletonKamikazeExplosion | Texture | VALUE_DIFF | Texture'nathans.Skins.bloodchunks1' | Texture'Engine.S_Emitter'
Postal2Holidays | SkeletonKamikazeExplosion | TextureUSubdivisions | NOT_IN_ORIGINAL | 1 | 
Postal2Holidays | SkeletonKamikazeExplosion | TextureVSubdivisions | NOT_IN_ORIGINAL | 4 | 
Postal2Holidays | SkeletonKamikazeExplosion | BlendBetweenSubdivisions | NOT_IN_ORIGINAL | True | 
Postal2Holidays | SkeletonKamikazeExplosion | LifetimeRange | NOT_IN_ORIGINAL | (Min=1.000000,Max=1.000000) | 
Postal2Holidays | SkeletonKamikazeExplosion | StartVelocityRange | NOT_IN_ORIGINAL | (X=(Min=-300.000000,Max=300.000000),Y=(Min=-300.000000,Max=300.000000),Z=(Max=500.000000)) | 
Postal2Holidays | SkeletonKamikazeExplosion | VelocityLossRange | NOT_IN_ORIGINAL | (X=(Min=1.500000,Max=1.500000),Y=(Min=1.500000,Max=1.500000),Z=(Min=1.500000,Max=1.500000)) | 
Postal2Holidays | SkeletonKamikazeExplosion | Name | NOT_IN_ORIGINAL | "SpriteEmitter15" | 
Postal2Holidays | SkeletonKamikazeExplosion | UseDirectionAs | NOT_IN_ORIGINAL | PTDU_Up | 
Postal2Holidays | SkeletonKamikazeExplosion | FadeOutStartTime | NOT_IN_ORIGINAL | 0.500000 | 
Postal2Holidays | SkeletonKamikazeExplosion | FadeOut | NOT_IN_ORIGINAL | True | 
Postal2Holidays | SkeletonKamikazeExplosion | FadeInEndTime | NOT_IN_ORIGINAL | 0.500000 | 
Postal2Holidays | SkeletonKamikazeExplosion | FadeIn | NOT_IN_ORIGINAL | True | 
Postal2Holidays | SkeletonKamikazeExplosion | StartLocationShape | NOT_IN_ORIGINAL | PTLS_Sphere | 
Postal2Holidays | SkeletonKamikazeExplosion | SphereRadiusRange | NOT_IN_ORIGINAL | (Min=100.000000,Max=300.000000) | 
Postal2Holidays | SkeletonKamikazeExplosion | StartVelocityRadialRange | NOT_IN_ORIGINAL | (Min=900.000000,Max=1000.000000) | 
Postal2Holidays | SkeletonKamikazeExplosion | GetVelocityDirectionFrom | NOT_IN_ORIGINAL | PTVD_AddRadial | 
Postal2Holidays | SkeletonKamikazeExplosion | Acceleration | NOT_IN_ORIGINAL | (Z=-600.000000) | 
Postal2Holidays | SkeletonKamikazeExplosion | Disabled | NOT_IN_ORIGINAL | true | 
Postal2Holidays | SkeletonKamikazeExplosion | UseRandomSubdivision | NOT_IN_ORIGINAL | True | 
Postal2Holidays | SkeletonMace | ControllerClass | NOT_IN_ORIGINAL | class'SkeletonMaceController' | 
Postal2Holidays | SkeletonMace | HealthMax | NOT_IN_ORIGINAL | 300 | 
Postal2Holidays | SkeletonMaceController | SkeletonIdleAnim | VALUE_DIFF | (Anim="s_mace_idle",Rate=1,AnimTime=4.03) | (Anim="Anim",Rate=0.000000,AnimTime=-0.000000)
Postal2Holidays | SkeletonMaceController | SkeletonWalkAnim | VALUE_DIFF | (Anim="s_mace_walk",Rate=1,AnimTime=1.03) | (Anim="Anim",Rate=0.000000,AnimTime=-0.000000)
Postal2Holidays | SkeletonMaceController | SkeletonRunAnim | VALUE_DIFF | (Anim="s_mace_walk",Rate=2.85,AnimTime=1.03) | (Anim="Anim",Rate=0.000000,AnimTime=0.000003)
Postal2Holidays | SkeletonMaceController | HSwingAnim | VALUE_DIFF | (Anim="s_mace_horizontal_swing",AnimTime=2.03) | (Anim="Anim",Rate=0.000000,AnimTime=0.000000)
Postal2Holidays | SkeletonMaceController | VSwingAnim | VALUE_DIFF | (Anim="s_mace_overhead_swing",AnimTime=2.03) | (Anim="Anim",Rate=0.000000,AnimTime=0.000000)
Postal2Holidays | SkeletonMelee | CoreMeshAnim | NOT_IN_ORIGINAL | MeshAnimation'Halloweeen_Anims.animSkeleton' | 
Postal2Holidays | SkeletonSword | ControllerClass | NOT_IN_ORIGINAL | class'SkeletonSwordController' | 
Postal2Holidays | SkeletonSword | HealthMax | NOT_IN_ORIGINAL | 150 | 
Postal2Holidays | SkeletonSwordController | SkeletonIdleAnim | VALUE_DIFF | (Anim="s_sword_idle",Rate=1,AnimTime=10) | (Anim="Anim",Rate=0.000000,AnimTime=-0.000000)
Postal2Holidays | SkeletonSwordController | SkeletonWalkAnim | VALUE_DIFF | (Anim="s_sword_run",Rate=0.35,AnimTime=0.63) | (Anim="Anim",Rate=0.000000,AnimTime=-0.000000)
Postal2Holidays | SkeletonSwordController | SkeletonRunAnim | VALUE_DIFF | (Anim="s_sword_run",Rate=1,AnimTime=0.63) | (Anim="Anim",Rate=0.000000,AnimTime=-0.000000)
Postal2Holidays | SkeletonSwordController | HSwingAnim | VALUE_DIFF | (Anim="s_sword_horizontal_swing",AnimTime=0.63) | (Anim="Anim",Rate=0.000000,AnimTime=0.000000)
Postal2Holidays | SkeletonSwordController | VSwingAnim | VALUE_DIFF | (Anim="s_sword_vertical_swing",AnimTime=0.63) | (Anim="Anim",Rate=0.000000,AnimTime=0.000000)
Postal2Holidays | SkeletonSwordShield | ControllerClass | NOT_IN_ORIGINAL | class'SkeletonSwordShieldController' | 
Postal2Holidays | SkeletonSwordShield | ShieldStaticMesh | NOT_IN_ORIGINAL | StaticMesh'MRT_Holidays.shield_bolton' | 
Postal2Holidays | SkeletonSwordShieldController | SkeletonShieldWalkAnim | VALUE_DIFF | (Anim="s_walk_shield",Rate=1,AnimTime=1.03) | (Anim="Anim",Rate=0.000000,AnimTime=-0.000000)
Postal2Holidays | SkeletonZombie | ControllerClass | NOT_IN_ORIGINAL | class'SkeletonControllerZombie' | 
Shell | CameraText | OverlayColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Shell | CameraText | OverlayShadowColor | VALUE_DIFF | (R=70,G=10,B=10,A=255) | (B=10,G=10,R=70,A=255)
Shell | CameraTitle | OverlayColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Shell | CameraTitle | OverlayStyle | NOT_IN_ORIGINAL | 5 | 
Shell | DLCListCW | Title | NOT_IN_ORIGINAL | "Champ Armor ($2.50)" | 
Shell | DLCListCW | Description | NOT_IN_ORIGINAL | "Paradise is a dangerous place. Protect your dog from danger with this beautiful and resilient armor." | 
Shell | DLCListCW | DecoTextName | NOT_IN_ORIGINAL | "AprilTex.dlc_y1" | 
Shell | DLCListCW | DLCItems[0] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummaryElite',DLCPrice=9.99) | (DLCSummary=ObjectProperty'Shell.MenuCheats.CheatsChoice',DLCPrice=3543109.250000)
Shell | DLCListCW | DLCItems[1] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummaryGoldenShower',DLCPrice=9.99) | (DLCSummary=IntProperty'Shell.ShellMenuCW.ItemFont',DLCPrice=0.000000)
Shell | DLCListCW | DLCItems[2] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummaryHolidays',DLCPrice=4.99) | (DLCSummary=IntProperty'Shell.ShellMenuCW.ItemFont',DLCPrice=49515400929973214789723970683235467264.000000)
Shell | DLCListCW | DLCItems[3] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummaryRegen',DLCPrice=4.99) | (DLCSummary=Function'Shell.MenuControlsEdit.execMenuButton',DLCPrice=-151887240232960.000000)
Shell | DLCListCW | DLCItems[4] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummarySupply',DLCPrice=0.99) | (DLCSummary=Class'Shell.ShellInputIcon',DLCPrice=0.000000)
Shell | DLCListCW | DLCItems[5] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummaryInvin',DLCPrice=4.99) | (DLCSummary=ArrayProperty'Shell.ShellMenuCW.aDefaultPaths',DLCPrice=0.000000)
Shell | DLCListCW | DLCItems[6] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummaryParkour',DLCPrice=7.99) | (DLCSummary=ObjectProperty'Shell.ShellLookAndFeel.Checkbox_SetupSizes.W',DLCPrice=4.990000)
Shell | DLCListCW | DLCItems[7] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummaryLensFlare',DLCPrice=3.99) | (DLCPrice=198061603719892859158895882732941869056.000000)
Shell | DLCListCW | DLCItems[8] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummaryCompanion',DLCPrice=4.99) | (DLCSummary=Function'Shell.MenuControlsEdit.execMenuButton',DLCPrice=-0.000000)
Shell | DLCListCW | DLCItems[9] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummaryPigeons',DLCPrice=59.99) | (DLCSummary=FloatProperty'UWindow.UWindowWindow.WinWidth',DLCPrice=0.000000)
Shell | DLCListCW | DLCItems[10] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummaryChampArmor',DLCPrice=2.50) | (DLCSummary=ArrayProperty'Shell.ShellMenuCW.aDefaultPaths',DLCPrice=0.000000)
Shell | DLCListCW | DLCItems[11] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummaryGaryLove',DLCPrice=6.99) | (DLCSummary=ObjectProperty'Shell.ShellLookAndFeel.Checkbox_SetupSizes.W',DLCPrice=0.990000)
Shell | DLCListCW | DLCItems[12] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummaryWilly',DLCPrice=69.99) | (DLCPrice=37.251247)
Shell | DLCListCW | DLCItems[13] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummaryIncognito',DLCPrice=1.99) | (DLCSummary=StrProperty'Shell.MenuVideo.VSyncText',DLCPrice=-0.000000)
Shell | DLCListCW | DLCItems[14] | VALUE_DIFF | (DLCSummary=LevelSummary'DLCSummaryFemDude',DLCPrice=4.50) | (DLCSummary=FloatProperty'UWindow.UWindowWindow.WinWidth',DLCPrice=0.000000)
Shell | DLCTabCW | Newscolor | NOT_IN_ORIGINAL | (R=0,G=0,B=0) | 
Shell | MenuAchievementList | LockedColor | VALUE_DIFF | (R=64,G=64,B=64,A=255) | (B=64,G=64,R=64,A=255)
Shell | MenuAdmin | NextText | VALUE_DIFF | "Next Map" | "Next"
Shell | MenuCheatsEvenMore | CheatsHelp[1] | VALUE_DIFF | "Gives you Paradise Lost weapons. \\n\\nNOTE: In order for this cheat to work you need to launch POSTAL 2 game mode via Paradise Lost game." | "Gives you Paradise Lost weapons. \n\nNOTE: In order for this cheat to work you need to launch POSTAL 2 game mode via Paradise Lost game."
Shell | MenuControlsEdit | ItemHeight | NOT_IN_ORIGINAL | 48 | 
Shell | MenuControlsEdit | ItemSpacingY | NOT_IN_ORIGINAL | 2 | 
Shell | MenuControlsEdit | MenuWidth | NOT_IN_ORIGINAL | 640 | 
Shell | MenuControlsEdit | HintLines | NOT_IN_ORIGINAL | 3 | 
Shell | MenuControlsEdit | BorderLeft | NOT_IN_ORIGINAL | 5 | 
Shell | MenuControlsEdit | BorderRight | NOT_IN_ORIGINAL | 5 | 
Shell | MenuControlsEdit | TitleSpacingY | NOT_IN_ORIGINAL | 21 | 
Shell | MenuControlsEdit | bBlockConsole | NOT_IN_ORIGINAL | true | 
Shell | MenuControlsEdit | InputHelpPrefix | NOT_IN_ORIGINAL | "Inputs mapped to " | 
Shell | MenuControlsEdit | InputHelpPostfix | NOT_IN_ORIGINAL | ".  Left Mouse/Confirm to add an input; Right Mouse/Menu to clear." | 
Shell | MenuControlsEdit | aActionControls[0] | NOT_IN_ORIGINAL | (strAlias="ToggleToHands") | 
Shell | MenuControlsEdit | aActionControls[1] | NOT_IN_ORIGINAL | (strAlias="Duck") | 
Shell | MenuControlsEdit | aActionControls[2] | NOT_IN_ORIGINAL | (strAlias="Jump") | 
Shell | MenuControlsEdit | aActionControls[3] | NOT_IN_ORIGINAL | (strAlias="DoKick") | 
Shell | MenuControlsEdit | aActionControls[4] | NOT_IN_ORIGINAL | (strAlias="UseZipper") | 
Shell | MenuControlsEdit | aActionControls[5] | NOT_IN_ORIGINAL | (strAlias="Suicide") | 
Shell | MenuControlsEdit | aActionControls[6] | NOT_IN_ORIGINAL | (strAlias="GetDown") | 
Shell | MenuControlsEdit | aActionControls[7] | NOT_IN_ORIGINAL | (strAlias="MiddleFinger") | 
Shell | MenuControlsEdit | aActionControlsLabel[0] | NOT_IN_ORIGINAL | "Empty Hands" | 
Shell | MenuControlsEdit | aActionControlsLabel[1] | NOT_IN_ORIGINAL | "Crouch" | 
Shell | MenuControlsEdit | aActionControlsLabel[2] | NOT_IN_ORIGINAL | "Jump" | 
Shell | MenuControlsEdit | aActionControlsLabel[3] | NOT_IN_ORIGINAL | "Kick" | 
Shell | MenuControlsEdit | aActionControlsLabel[4] | NOT_IN_ORIGINAL | "Unzip/Zip Pants" | 
Shell | MenuControlsEdit | aActionControlsLabel[5] | NOT_IN_ORIGINAL | "Commit Suicide" | 
Shell | MenuControlsEdit | aActionControlsLabel[6] | NOT_IN_ORIGINAL | "Yell 'Get Down'" | 
Shell | MenuControlsEdit | aActionControlsLabel[7] | NOT_IN_ORIGINAL | "Flip the Bird" | 
Shell | MenuControlsEdit | aDisplayControls[0] | NOT_IN_ORIGINAL | (strAlias="GammaUp") | 
Shell | MenuControlsEdit | aDisplayControls[1] | NOT_IN_ORIGINAL | (strAlias="BrightnessUp") | 
Shell | MenuControlsEdit | aDisplayControls[2] | NOT_IN_ORIGINAL | (strAlias="GrowHUD") | 
Shell | MenuControlsEdit | aDisplayControls[3] | NOT_IN_ORIGINAL | (strAlias="ShrinkHUD") | 
Shell | MenuControlsEdit | aDisplayControls[4] | NOT_IN_ORIGINAL | (strAlias="ToggleInvHints") | 
Shell | MenuControlsEdit | aDisplayControlsLabel[0] | NOT_IN_ORIGINAL | "Gamma" | 
Shell | MenuControlsEdit | aDisplayControlsLabel[1] | NOT_IN_ORIGINAL | "Brightness" | 
Shell | MenuControlsEdit | aDisplayControlsLabel[2] | NOT_IN_ORIGINAL | "More HUD" | 
Shell | MenuControlsEdit | aDisplayControlsLabel[3] | NOT_IN_ORIGINAL | "Less HUD" | 
Shell | MenuControlsEdit | aDisplayControlsLabel[4] | NOT_IN_ORIGINAL | "Toggle Weapon/Inv Hints" | 
Shell | MenuControlsEdit | aInvControls[0] | NOT_IN_ORIGINAL | (strAlias="InventoryActivate") | 
Shell | MenuControlsEdit | aInvControls[1] | NOT_IN_ORIGINAL | (strAlias="ThrowPowerup") | 
Shell | MenuControlsEdit | aInvControls[2] | NOT_IN_ORIGINAL | (strAlias="InventoryNext") | 
Shell | MenuControlsEdit | aInvControls[3] | NOT_IN_ORIGINAL | (strAlias="InventoryPrevious") | 
Shell | MenuControlsEdit | aInvControls[4] | NOT_IN_ORIGINAL | (strAlias="QuickUseMap") | 
Shell | MenuControlsEdit | aInvControls[5] | NOT_IN_ORIGINAL | (strAlias="QuickHealth") | 
Shell | MenuControlsEdit | aInvControls[6] | NOT_IN_ORIGINAL | (strAlias="InventoryMenu") | 
Shell | MenuControlsEdit | aInvControlsLabel[0] | NOT_IN_ORIGINAL | "Use Item" | 
Shell | MenuControlsEdit | aInvControlsLabel[1] | NOT_IN_ORIGINAL | "Drop Item" | 
Shell | MenuControlsEdit | aInvControlsLabel[2] | NOT_IN_ORIGINAL | "Next Item" | 
Shell | MenuControlsEdit | aInvControlsLabel[3] | NOT_IN_ORIGINAL | "Previous Item" | 
Shell | MenuControlsEdit | aInvControlsLabel[4] | NOT_IN_ORIGINAL | "Show Map" | 
Shell | MenuControlsEdit | aInvControlsLabel[5] | NOT_IN_ORIGINAL | "Quick Health" | 
Shell | MenuControlsEdit | aInvControlsLabel[6] | NOT_IN_ORIGINAL | "Inventory Menu" | 
Shell | MenuControlsEdit | aMiscControls[0] | NOT_IN_ORIGINAL | (strAlias="QuickSave") | 
Shell | MenuControlsEdit | aMiscControls[1] | NOT_IN_ORIGINAL | (strAlias="QuickLoad") | 
Shell | MenuControlsEdit | aMiscControls[2] | NOT_IN_ORIGINAL | (strAlias="WantsToSkip",bNoClear=true) | 
Shell | MenuControlsEdit | aMiscControls[3] | NOT_IN_ORIGINAL | (strAlias="GameOverRestart",bNoClear=true) | 
Shell | MenuControlsEdit | aMiscControls[4] | NOT_IN_ORIGINAL | (strAlias="Pause") | 
Shell | MenuControlsEdit | aMiscControls[5] | NOT_IN_ORIGINAL | (strAlias="ShrinkHUD") | 
Shell | MenuControlsEdit | aMiscControls[6] | NOT_IN_ORIGINAL | (strAlias="GrowHUD") | 
Shell | MenuControlsEdit | aMiscControls[7] | NOT_IN_ORIGINAL | (strAlias="Type") | 
Shell | MenuControlsEdit | aMiscControls[8] | NOT_IN_ORIGINAL | (strAlias="ConsoleToggle") | 
Shell | MenuControlsEdit | aMiscControls[9] | NOT_IN_ORIGINAL | (strAlias="ToggleInvHints") | 
Shell | MenuControlsEdit | aMiscControlsLabel[0] | NOT_IN_ORIGINAL | "Quick Save" | 
Shell | MenuControlsEdit | aMiscControlsLabel[1] | NOT_IN_ORIGINAL | "Quick Load" | 
Shell | MenuControlsEdit | aMiscControlsLabel[2] | NOT_IN_ORIGINAL | "Skip Cutscene" | 
Shell | MenuControlsEdit | aMiscControlsLabel[3] | NOT_IN_ORIGINAL | "Restart" | 
Shell | MenuControlsEdit | aMiscControlsLabel[4] | NOT_IN_ORIGINAL | "Pause" | 
Shell | MenuControlsEdit | aMiscControlsLabel[5] | NOT_IN_ORIGINAL | "Shrink HUD" | 
Shell | MenuControlsEdit | aMiscControlsLabel[6] | NOT_IN_ORIGINAL | "Grow HUD" | 
Shell | MenuControlsEdit | aMiscControlsLabel[7] | NOT_IN_ORIGINAL | "Console Command" | 
Shell | MenuControlsEdit | aMiscControlsLabel[8] | NOT_IN_ORIGINAL | "Dev Console" | 
Shell | MenuControlsEdit | aMiscControlsLabel[9] | NOT_IN_ORIGINAL | "Toggle Weapon/Inv Hints" | 
Shell | MenuControlsEdit | aMultiControls[0] | NOT_IN_ORIGINAL | (strAlias="Talk") | 
Shell | MenuControlsEdit | aMultiControls[1] | NOT_IN_ORIGINAL | (strAlias="TeamTalk") | 
Shell | MenuControlsEdit | aMultiControls[2] | NOT_IN_ORIGINAL | (strAlias="ShowScores") | 
Shell | MenuControlsEdit | aMultiControlsLabel[0] | NOT_IN_ORIGINAL | "Talk (Say)" | 
Shell | MenuControlsEdit | aMultiControlsLabel[1] | NOT_IN_ORIGINAL | "Team Talk (Team Say)" | 
Shell | MenuControlsEdit | aMultiControlsLabel[2] | NOT_IN_ORIGINAL | "Scoreboard" | 
Shell | MenuControlsEdit | aMovementControls[0] | NOT_IN_ORIGINAL | (strAlias="MoveForward") | 
Shell | MenuControlsEdit | aMovementControls[1] | NOT_IN_ORIGINAL | (strAlias="MoveBackward") | 
Shell | MenuControlsEdit | aMovementControls[2] | NOT_IN_ORIGINAL | (strAlias="StrafeLeft") | 
Shell | MenuControlsEdit | aMovementControls[3] | NOT_IN_ORIGINAL | (strAlias="StrafeRight") | 
Shell | MenuControlsEdit | aMovementControls[4] | NOT_IN_ORIGINAL | (strAlias="Walking") | 
Shell | MenuControlsEdit | aMovementControls[5] | NOT_IN_ORIGINAL | (strAlias="Strafe") | 
Shell | MenuControlsEdit | aMovementControls[6] | NOT_IN_ORIGINAL | (strAlias="TurnRight") | 
Shell | MenuControlsEdit | aMovementControls[7] | NOT_IN_ORIGINAL | (strAlias="TurnLeft") | 
Shell | MenuControlsEdit | aMovementControls[8] | NOT_IN_ORIGINAL | (strAlias="LookUp") | 
Shell | MenuControlsEdit | aMovementControls[9] | NOT_IN_ORIGINAL | (strAlias="LookDown") | 
Shell | MenuControlsEdit | aMovementControls[10] | NOT_IN_ORIGINAL | (strAlias="CenterView") | 
Shell | MenuControlsEdit | aMovementControlsLabel[0] | NOT_IN_ORIGINAL | "Forward" | 
Shell | MenuControlsEdit | aMovementControlsLabel[1] | NOT_IN_ORIGINAL | "Backward" | 
Shell | MenuControlsEdit | aMovementControlsLabel[2] | NOT_IN_ORIGINAL | "Strafe Left" | 
Shell | MenuControlsEdit | aMovementControlsLabel[3] | NOT_IN_ORIGINAL | "Strafe Right" | 
Shell | MenuControlsEdit | aMovementControlsLabel[4] | NOT_IN_ORIGINAL | "Walk" | 
Shell | MenuControlsEdit | aMovementControlsLabel[5] | NOT_IN_ORIGINAL | "Strafe Toggle" | 
Shell | MenuControlsEdit | aMovementControlsLabel[6] | NOT_IN_ORIGINAL | "Turn Right" | 
Shell | MenuControlsEdit | aMovementControlsLabel[7] | NOT_IN_ORIGINAL | "Turn Left" | 
Shell | MenuControlsEdit | aMovementControlsLabel[8] | NOT_IN_ORIGINAL | "Look Up" | 
Shell | MenuControlsEdit | aMovementControlsLabel[9] | NOT_IN_ORIGINAL | "Look Down" | 
Shell | MenuControlsEdit | aMovementControlsLabel[10] | NOT_IN_ORIGINAL | "Center View" | 
Shell | MenuControlsEdit | aWeaponControls[0] | NOT_IN_ORIGINAL | (strAlias="Fire") | 
Shell | MenuControlsEdit | aWeaponControls[1] | NOT_IN_ORIGINAL | (strAlias="AltFire") | 
Shell | MenuControlsEdit | aWeaponControls[2] | NOT_IN_ORIGINAL | (strAlias="PrevWeapon") | 
Shell | MenuControlsEdit | aWeaponControls[3] | NOT_IN_ORIGINAL | (strAlias="NextWeapon") | 
Shell | MenuControlsEdit | aWeaponControls[4] | NOT_IN_ORIGINAL | (strAlias="ThrowWeapon") | 
Shell | MenuControlsEdit | aWeaponControls[5] | NOT_IN_ORIGINAL | (strAlias="WeaponZoomIn",bNoClear=True) | 
Shell | MenuControlsEdit | aWeaponControls[6] | NOT_IN_ORIGINAL | (strAlias="WeaponZoomOut",bNoClear=True) | 
Shell | MenuControlsEdit | aWeaponControls[7] | NOT_IN_ORIGINAL | (strAlias="Reload") | 
Shell | MenuControlsEdit | aWeaponControlsLabel[0] | NOT_IN_ORIGINAL | "Primary Fire" | 
Shell | MenuControlsEdit | aWeaponControlsLabel[1] | NOT_IN_ORIGINAL | "Secondary Fire" | 
Shell | MenuControlsEdit | aWeaponControlsLabel[2] | NOT_IN_ORIGINAL | "Previous Weapon" | 
Shell | MenuControlsEdit | aWeaponControlsLabel[3] | NOT_IN_ORIGINAL | "Next Weapon" | 
Shell | MenuControlsEdit | aWeaponControlsLabel[4] | NOT_IN_ORIGINAL | "Drop Weapon" | 
Shell | MenuControlsEdit | aWeaponControlsLabel[5] | NOT_IN_ORIGINAL | "Rifle Zoom In" | 
Shell | MenuControlsEdit | aWeaponControlsLabel[6] | NOT_IN_ORIGINAL | "Rifle Zoom Out" | 
Shell | MenuControlsEdit | aWeaponControlsLabel[7] | NOT_IN_ORIGINAL | "Reload (Mod Weapons)" | 
Shell | MenuControlsEdit | aWeaponControls2[0] | NOT_IN_ORIGINAL | (strAlias="SwitchWeapon 1") | 
Shell | MenuControlsEdit | aWeaponControls2[1] | NOT_IN_ORIGINAL | (strAlias="SwitchWeapon 2") | 
Shell | MenuControlsEdit | aWeaponControls2[2] | NOT_IN_ORIGINAL | (strAlias="SwitchWeapon 3") | 
Shell | MenuControlsEdit | aWeaponControls2[3] | NOT_IN_ORIGINAL | (strAlias="SwitchWeapon 4") | 
Shell | MenuControlsEdit | aWeaponControls2[4] | NOT_IN_ORIGINAL | (strAlias="SwitchWeapon 5") | 
Shell | MenuControlsEdit | aWeaponControls2[5] | NOT_IN_ORIGINAL | (strAlias="SwitchWeapon 6") | 
Shell | MenuControlsEdit | aWeaponControls2[6] | NOT_IN_ORIGINAL | (strAlias="SwitchWeapon 7") | 
Shell | MenuControlsEdit | aWeaponControls2[7] | NOT_IN_ORIGINAL | (strAlias="SwitchWeapon 8") | 
Shell | MenuControlsEdit | aWeaponControls2[8] | NOT_IN_ORIGINAL | (strAlias="SwitchWeapon 9") | 
Shell | MenuControlsEdit | aWeaponControls2[9] | NOT_IN_ORIGINAL | (strAlias="SwitchWeapon 10") | 
Shell | MenuControlsEdit | aWeaponControls2Label[0] | NOT_IN_ORIGINAL | "Melee Weapons" | 
Shell | MenuControlsEdit | aWeaponControls2Label[1] | NOT_IN_ORIGINAL | "Pistols" | 
Shell | MenuControlsEdit | aWeaponControls2Label[2] | NOT_IN_ORIGINAL | "Shotguns" | 
Shell | MenuControlsEdit | aWeaponControls2Label[3] | NOT_IN_ORIGINAL | "Small Rifles" | 
Shell | MenuControlsEdit | aWeaponControls2Label[4] | NOT_IN_ORIGINAL | "Gas & Fire" | 
Shell | MenuControlsEdit | aWeaponControls2Label[5] | NOT_IN_ORIGINAL | "Throwables" | 
Shell | MenuControlsEdit | aWeaponControls2Label[6] | NOT_IN_ORIGINAL | "Large Throwables" | 
Shell | MenuControlsEdit | aWeaponControls2Label[7] | NOT_IN_ORIGINAL | "Large Rifles" | 
Shell | MenuControlsEdit | aWeaponControls2Label[8] | NOT_IN_ORIGINAL | "Launchers" | 
Shell | MenuControlsEdit | aWeaponControls2Label[9] | NOT_IN_ORIGINAL | "Napalm" | 
Shell | MenuControlsEdit | aSayControls[0] | NOT_IN_ORIGINAL | (strAlias="ExtraSay 1") | 
Shell | MenuControlsEdit | aSayControls[1] | NOT_IN_ORIGINAL | (strAlias="ExtraSay 2") | 
Shell | MenuControlsEdit | aSayControls[2] | NOT_IN_ORIGINAL | (strAlias="ExtraSay 3") | 
Shell | MenuControlsEdit | aSayControls[3] | NOT_IN_ORIGINAL | (strAlias="ExtraSay 4") | 
Shell | MenuControlsEdit | aSayControls[4] | NOT_IN_ORIGINAL | (strAlias="ExtraSay 5") | 
Shell | MenuControlsEdit | aSayControls[5] | NOT_IN_ORIGINAL | (strAlias="ExtraSay 6") | 
Shell | MenuControlsEdit | aSayControls[6] | NOT_IN_ORIGINAL | (strAlias="ExtraSay 7") | 
Shell | MenuControlsEdit | aSayControls[7] | NOT_IN_ORIGINAL | (strAlias="ExtraSay 8") | 
Shell | MenuControlsEdit | aSayControlsLabel[0] | NOT_IN_ORIGINAL | "Pre-set Say 1" | 
Shell | MenuControlsEdit | aSayControlsLabel[1] | NOT_IN_ORIGINAL | "Pre-set Say 2" | 
Shell | MenuControlsEdit | aSayControlsLabel[2] | NOT_IN_ORIGINAL | "Pre-set Say 3" | 
Shell | MenuControlsEdit | aSayControlsLabel[3] | NOT_IN_ORIGINAL | "Pre-set Say 4" | 
Shell | MenuControlsEdit | aSayControlsLabel[4] | NOT_IN_ORIGINAL | "Pre-set Say 5" | 
Shell | MenuControlsEdit | aSayControlsLabel[5] | NOT_IN_ORIGINAL | "Pre-set Say 6" | 
Shell | MenuControlsEdit | aSayControlsLabel[6] | NOT_IN_ORIGINAL | "Pre-set Say 7" | 
Shell | MenuControlsEdit | aSayControlsLabel[7] | NOT_IN_ORIGINAL | "Pre-set Say 8" | 
Shell | MenuControlsEdit | aTeamSayControls[0] | NOT_IN_ORIGINAL | (strAlias="ExtraTeamSay 1") | 
Shell | MenuControlsEdit | aTeamSayControls[1] | NOT_IN_ORIGINAL | (strAlias="ExtraTeamSay 2") | 
Shell | MenuControlsEdit | aTeamSayControls[2] | NOT_IN_ORIGINAL | (strAlias="ExtraTeamSay 3") | 
Shell | MenuControlsEdit | aTeamSayControls[3] | NOT_IN_ORIGINAL | (strAlias="ExtraTeamSay 4") | 
Shell | MenuControlsEdit | aTeamSayControls[4] | NOT_IN_ORIGINAL | (strAlias="ExtraTeamSay 5") | 
Shell | MenuControlsEdit | aTeamSayControls[5] | NOT_IN_ORIGINAL | (strAlias="ExtraTeamSay 6") | 
Shell | MenuControlsEdit | aTeamSayControls[6] | NOT_IN_ORIGINAL | (strAlias="ExtraTeamSay 7") | 
Shell | MenuControlsEdit | aTeamSayControls[7] | NOT_IN_ORIGINAL | (strAlias="ExtraTeamSay 8") | 
Shell | MenuControlsEdit | aTeamSayControlsLabel[0] | NOT_IN_ORIGINAL | "Pre-set TeamSay 1" | 
Shell | MenuControlsEdit | aTeamSayControlsLabel[1] | NOT_IN_ORIGINAL | "Pre-set TeamSay 2" | 
Shell | MenuControlsEdit | aTeamSayControlsLabel[2] | NOT_IN_ORIGINAL | "Pre-set TeamSay 3" | 
Shell | MenuControlsEdit | aTeamSayControlsLabel[3] | NOT_IN_ORIGINAL | "Pre-set TeamSay 4" | 
Shell | MenuControlsEdit | aTeamSayControlsLabel[4] | NOT_IN_ORIGINAL | "Pre-set TeamSay 5" | 
Shell | MenuControlsEdit | aTeamSayControlsLabel[5] | NOT_IN_ORIGINAL | "Pre-set TeamSay 6" | 
Shell | MenuControlsEdit | aTeamSayControlsLabel[6] | NOT_IN_ORIGINAL | "Pre-set TeamSay 7" | 
Shell | MenuControlsEdit | aTeamSayControlsLabel[7] | NOT_IN_ORIGINAL | "Pre-set TeamSay 8" | 
Shell | MenuControlsEdit | aGamePadControls[0] | NOT_IN_ORIGINAL | (strAlias="MenuButton",bNoClear=True) | 
Shell | MenuControlsEdit | aGamePadControls[1] | NOT_IN_ORIGINAL | (strAlias="ConfirmButton",bNoClear=True) | 
Shell | MenuControlsEdit | aGamePadControls[2] | NOT_IN_ORIGINAL | (strAlias="BackButton",bNoClear=True) | 
Shell | MenuControlsEdit | aGamePadControls[3] | NOT_IN_ORIGINAL | (strAlias="MenuUpButton",bNoClear=True) | 
Shell | MenuControlsEdit | aGamePadControls[4] | NOT_IN_ORIGINAL | (strAlias="MenuDownButton",bNoClear=True) | 
Shell | MenuControlsEdit | aGamePadControls[5] | NOT_IN_ORIGINAL | (strAlias="MenuLeftButton",bNoClear=True) | 
Shell | MenuControlsEdit | aGamePadControls[6] | NOT_IN_ORIGINAL | (strAlias="MenuRightButton",bNoClear=True) | 
Shell | MenuControlsEdit | aGamePadControls[7] | NOT_IN_ORIGINAL | (strAlias="MenuMouseY",bNoClear=True) | 
Shell | MenuControlsEdit | aGamePadControls[8] | NOT_IN_ORIGINAL | (strAlias="MenuMouseX",bNoClear=True) | 
Shell | MenuControlsEdit | aGamePadControlsLabel[0] | NOT_IN_ORIGINAL | "Show Menu" | 
Shell | MenuControlsEdit | aGamePadControlsLabel[1] | NOT_IN_ORIGINAL | "Confirm" | 
Shell | MenuControlsEdit | aGamePadControlsLabel[2] | NOT_IN_ORIGINAL | "Back" | 
Shell | MenuControlsEdit | aGamePadControlsLabel[3] | NOT_IN_ORIGINAL | "Menu Up" | 
Shell | MenuControlsEdit | aGamePadControlsLabel[4] | NOT_IN_ORIGINAL | "Menu Down" | 
Shell | MenuControlsEdit | aGamePadControlsLabel[5] | NOT_IN_ORIGINAL | "Menu Left" | 
Shell | MenuControlsEdit | aGamePadControlsLabel[6] | NOT_IN_ORIGINAL | "Menu Right" | 
Shell | MenuControlsEdit | aGamePadControlsLabel[7] | NOT_IN_ORIGINAL | "Cursor Up/Down" | 
Shell | MenuControlsEdit | aGamePadControlsLabel[8] | NOT_IN_ORIGINAL | "Cursor Left/Right" | 
Shell | MenuControlsEdit | aGamePadControls2[0] | NOT_IN_ORIGINAL | (strAlias="aBaseY",bIsAxis=True) | 
Shell | MenuControlsEdit | aGamePadControls2[1] | NOT_IN_ORIGINAL | (strAlias="aStrafe",bIsAxis=True) | 
Shell | MenuControlsEdit | aGamePadControls2[2] | NOT_IN_ORIGINAL | (strAlias="aLookUp",bIsAxis=True) | 
Shell | MenuControlsEdit | aGamePadControls2[3] | NOT_IN_ORIGINAL | (strAlias="aBaseX",bIsAxis=True) | 
Shell | MenuControlsEdit | aGamePadControls2Label[0] | NOT_IN_ORIGINAL | "Move Forward/Back" | 
Shell | MenuControlsEdit | aGamePadControls2Label[1] | NOT_IN_ORIGINAL | "Strafe Left/Right" | 
Shell | MenuControlsEdit | aGamePadControls2Label[2] | NOT_IN_ORIGINAL | "Look Up/Down" | 
Shell | MenuControlsEdit | aGamePadControls2Label[3] | NOT_IN_ORIGINAL | "Look Left/Right" | 
Shell | MenuControlsEdit | Blank | NOT_IN_ORIGINAL | Texture'ButtonIcons.blank' | 
Shell | MenuControlsEdit | Categories[0] | NOT_IN_ORIGINAL | "Keys" | 
Shell | MenuControlsEdit | Categories[1] | NOT_IN_ORIGINAL | "Pad" | 
Shell | MenuControlsEdit | Categories[2] | NOT_IN_ORIGINAL | "Old" | 
Shell | MenuControlsEdit | Defaults[00] | NOT_IN_ORIGINAL | (alias="Fire",key="LeftMouse",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[01] | NOT_IN_ORIGINAL | (alias="AltFire",key="RightMouse",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[02] | NOT_IN_ORIGINAL | (alias="PrevWeapon",key="MouseWheelDown",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[03] | NOT_IN_ORIGINAL | (alias="WeaponZoomOut",key="MouseWheelDown",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[04] | NOT_IN_ORIGINAL | (alias="NextWeapon",key="MouseWheelUp",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[05] | NOT_IN_ORIGINAL | (alias="WeaponZoomIn",key="MouseWheelUp",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[06] | NOT_IN_ORIGINAL | (alias="ShowScores",key="F1",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[07] | NOT_IN_ORIGINAL | (alias="QuickSave",key="F5",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[08] | NOT_IN_ORIGINAL | (alias="QuickLoad",key="F8",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[09] | NOT_IN_ORIGINAL | (alias="SwitchWeapon 10",key="0",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[10] | NOT_IN_ORIGINAL | (alias="SwitchWeapon 9",key="9",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[11] | NOT_IN_ORIGINAL | (alias="SwitchWeapon 8",key="8",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[12] | NOT_IN_ORIGINAL | (alias="SwitchWeapon 7",key="7",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[13] | NOT_IN_ORIGINAL | (alias="SwitchWeapon 6",key="6",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[14] | NOT_IN_ORIGINAL | (alias="SwitchWeapon 5",key="5",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[15] | NOT_IN_ORIGINAL | (alias="SwitchWeapon 4",key="4",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[16] | NOT_IN_ORIGINAL | (alias="SwitchWeapon 3",key="3",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[17] | NOT_IN_ORIGINAL | (alias="SwitchWeapon 2",key="2",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[18] | NOT_IN_ORIGINAL | (alias="SwitchWeapon 1",key="1",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[19] | NOT_IN_ORIGINAL | (alias="StrafeLeft",key="A",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[20] | NOT_IN_ORIGINAL | (alias="Talk",key="B",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[21] | NOT_IN_ORIGINAL | (alias="Duck",key="C",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[22] | NOT_IN_ORIGINAL | (alias="StrafeRight",key="D",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[23] | NOT_IN_ORIGINAL | (alias="InventoryActivate",key="E",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[24] | NOT_IN_ORIGINAL | (alias="ToggleToHands",key="F",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[25] | NOT_IN_ORIGINAL | (alias="MiddleFinger",key="G",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[26] | NOT_IN_ORIGINAL | (alias="Suicide",key="K",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[27] | NOT_IN_ORIGINAL | (alias="ToggleInvHints",key="L",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[28] | NOT_IN_ORIGINAL | (alias="QuickUseMap",key="M",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[29] | NOT_IN_ORIGINAL | (alias="DoKick",key="Q",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[30] | NOT_IN_ORIGINAL | (alias="UseZipper",key="R",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[31] | NOT_IN_ORIGINAL | (alias="MoveBackward",key="S",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[32] | NOT_IN_ORIGINAL | (alias="QuickHealth",key="T",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[33] | NOT_IN_ORIGINAL | (alias="MoveForward",key="W",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[34] | NOT_IN_ORIGINAL | (alias="ThrowPowerup",key="X",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[35] | NOT_IN_ORIGINAL | (alias="GetDown",key="Y",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[36] | NOT_IN_ORIGINAL | (alias="ThrowWeapon",key="Z",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[37] | NOT_IN_ORIGINAL | (alias="Duck",key="Ctrl",cat="Old") | 
Shell | MenuControlsEdit | Defaults[38] | NOT_IN_ORIGINAL | (alias="InventoryActivate",key="Enter",cat="Old") | 
Shell | MenuControlsEdit | Defaults[39] | NOT_IN_ORIGINAL | (alias="WantsToSkip",key="Enter",cat="Old") | 
Shell | MenuControlsEdit | Defaults[40] | NOT_IN_ORIGINAL | (alias="InventoryPrevious",key="LeftBracket",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[41] | NOT_IN_ORIGINAL | (alias="Pause",key="Pause",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[42] | NOT_IN_ORIGINAL | (alias="InventoryNext",key="RightBracket",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[43] | NOT_IN_ORIGINAL | (alias="Walking",key="Shift",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[44] | NOT_IN_ORIGINAL | (alias="Jump",key="Space",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[45] | NOT_IN_ORIGINAL | (alias="GameOverRestart",key="Space",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[46] | NOT_IN_ORIGINAL | (alias="WantsToSkip",key="Space",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[47] | NOT_IN_ORIGINAL | (alias="ConsoleToggle",key="Tilde",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[48] | NOT_IN_ORIGINAL | (alias="ToggleToHands",key="Joy16",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[49] | NOT_IN_ORIGINAL | (alias="InventoryActivate",key="Joy15",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[50] | NOT_IN_ORIGINAL | (alias="UseZipper",key="Joy14",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[51] | NOT_IN_ORIGINAL | (alias="BackButton",key="Joy14",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[52] | NOT_IN_ORIGINAL | (alias="ConfirmButton",key="Joy13",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[53] | NOT_IN_ORIGINAL | (alias="GameOverRestart",key="Joy13",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[54] | NOT_IN_ORIGINAL | (alias="WantsToSkip",key="Joy13",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[55] | NOT_IN_ORIGINAL | (alias="Jump",key="Joy13",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[56] | NOT_IN_ORIGINAL | (alias="AltFire",key="Joy11",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[57] | NOT_IN_ORIGINAL | (alias="Fire",key="Joy12",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[58] | NOT_IN_ORIGINAL | (alias="NextWeapon",key="Joy10",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[59] | NOT_IN_ORIGINAL | (alias="WeaponZoomOut",key="Joy10",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[60] | NOT_IN_ORIGINAL | (alias="WeaponZoomIn",key="Joy9",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[61] | NOT_IN_ORIGINAL | (alias="PrevWeapon",key="Joy9",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[62] | NOT_IN_ORIGINAL | (alias="DoKick",key="Joy8",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[63] | NOT_IN_ORIGINAL | (alias="Duck",key="Joy7",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[64] | NOT_IN_ORIGINAL | (alias="QuickUseMap",key="Joy6",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[65] | NOT_IN_ORIGINAL | (alias="MenuButton",key="Joy5",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[66] | NOT_IN_ORIGINAL | (alias="InventoryMenu",key="Joy4",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[67] | NOT_IN_ORIGINAL | (alias="MenuRightButton",key="Joy4",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[68] | NOT_IN_ORIGINAL | (alias="InventoryMenu",key="Joy3",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[69] | NOT_IN_ORIGINAL | (alias="MenuLeftButton",key="Joy3",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[70] | NOT_IN_ORIGINAL | (alias="ThrowWeapon",key="Joy2",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[71] | NOT_IN_ORIGINAL | (alias="MenuDownButton",key="Joy2",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[72] | NOT_IN_ORIGINAL | (alias="ThrowPowerup",key="Joy1",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[73] | NOT_IN_ORIGINAL | (alias="MenuUpButton",key="Joy1",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[74] | NOT_IN_ORIGINAL | (alias="MenuMouseX",key="JoyX",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[75] | NOT_IN_ORIGINAL | (alias="MenuMouseY",key="JoyY",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[76] | NOT_IN_ORIGINAL | (alias="AXIS aStrafe SPEEDBASE=4.00 DEADZONE=0.10",key="JoyX",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[77] | NOT_IN_ORIGINAL | (alias="AXIS aBaseY SPEEDBASE=4.00 DEADZONE=0.10",key="JoyY",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[78] | NOT_IN_ORIGINAL | (alias="AXIS aBaseX SPEEDBASE=5.00 DEADZONE=0.10",key="JoyU",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[79] | NOT_IN_ORIGINAL | (alias="AXIS aLookUp SPEEDBASE=4.00 DEADZONE=0.10",key="JoyV",cat="Pad") | 
Shell | MenuControlsEdit | Defaults[80] | NOT_IN_ORIGINAL | (alias="InventoryMenu",key="Tab",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[81] | NOT_IN_ORIGINAL | (alias="ConfirmButton",key="Enter",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[82] | NOT_IN_ORIGINAL | (alias="BackButton",key="Backspace",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[83] | NOT_IN_ORIGINAL | (alias="MenuUpButton",key="Up",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[84] | NOT_IN_ORIGINAL | (alias="MenuDownButton",key="Down",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[85] | NOT_IN_ORIGINAL | (alias="MenuLeftButton",key="Left",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[86] | NOT_IN_ORIGINAL | (alias="MenuRightButton",key="Right",cat="Keys") | 
Shell | MenuControlsEdit | Defaults[87] | NOT_IN_ORIGINAL | (alias="Reload",key="MiddleMouse",cat="Keys") | 
Shell | MenuControlsEdit | MultiBindWarningTitle | NOT_IN_ORIGINAL | "Information" | 
Shell | MenuControlsEdit | MultiBindWarningText | NOT_IN_ORIGINAL | "You've bound a menu navigation key to another function. You will be unable to use this function while the weapon selector is visible." | 
Shell | MenuControlsEditActions | ControlsTitleText | NOT_IN_ORIGINAL | "Actions" | 
Shell | MenuControlsEditAdvSay | ControlsTitleText | NOT_IN_ORIGINAL | "Pre-set Multiplayer Say Controls" | 
Shell | MenuControlsEditAdvTeamSay | ControlsTitleText | NOT_IN_ORIGINAL | "Pre-set Multiplayer TeamSay Controls" | 
Shell | MenuControlsEditDisplay | ControlsTitleText | NOT_IN_ORIGINAL | "Display" | 
Shell | MenuControlsEditGamepad | ControlsTitleText | NOT_IN_ORIGINAL | "Menu Navigation" | 
Shell | MenuControlsEditGamepad | MouseXSpeedText | NOT_IN_ORIGINAL | "Cursor Left/Right Speed" | 
Shell | MenuControlsEditGamepad | MouseXSpeedHelp | NOT_IN_ORIGINAL | "Adjusts speed of left/right cursor input." | 
Shell | MenuControlsEditGamepad | MouseXInvertText | NOT_IN_ORIGINAL | "Cursor Left/Right Invert" | 
Shell | MenuControlsEditGamepad | MouseXInvertHelp | NOT_IN_ORIGINAL | "Inverts cursor left/right axis." | 
Shell | MenuControlsEditGamepad | MouseYSpeedText | NOT_IN_ORIGINAL | "Cursor Up/Down Speed" | 
Shell | MenuControlsEditGamepad | MouseYSpeedHelp | NOT_IN_ORIGINAL | "Adjusts speed of up/down cursor input." | 
Shell | MenuControlsEditGamepad | MouseYInvertText | NOT_IN_ORIGINAL | "Cursor Up/Down Invert" | 
Shell | MenuControlsEditGamepad | MouseYInvertHelp | NOT_IN_ORIGINAL | "Inverts cursor up/down axis." | 
Shell | MenuControlsEditGamepad | MouseXDeadZoneText | NOT_IN_ORIGINAL | "Cursor Left/Right Dead Zone" | 
Shell | MenuControlsEditGamepad | MouseXDeadZoneHelp | NOT_IN_ORIGINAL | "Adjusts dead zone of left/right cursor input." | 
Shell | MenuControlsEditGamepad | MouseYDeadZoneText | NOT_IN_ORIGINAL | "Cursor Up/Down Dead Zone" | 
Shell | MenuControlsEditGamepad | MouseYDeadZoneHelp | NOT_IN_ORIGINAL | "Adjusts dead zone of up/down cursor input." | 
Shell | MenuControlsEditGamepad | DefXJoyMult | NOT_IN_ORIGINAL | 3.000000 | 
Shell | MenuControlsEditGamepad | DefYJoyMult | NOT_IN_ORIGINAL | 3.000000 | 
Shell | MenuControlsEditGamepad | DefXDeadZone | NOT_IN_ORIGINAL | 1.000000 | 
Shell | MenuControlsEditGamepad | DefYDeadZone | NOT_IN_ORIGINAL | 1.000000 | 
Shell | MenuControlsEditGamepad2 | ControlsTitleText | NOT_IN_ORIGINAL | "Gamepad Movement" | 
Shell | MenuControlsEditGamepad2 | StrafeSpeedText | NOT_IN_ORIGINAL | "Strafe Speed" | 
Shell | MenuControlsEditGamepad2 | StrafeSpeedHelp | NOT_IN_ORIGINAL | "Adjusts speed of strafe left/right input." | 
Shell | MenuControlsEditGamepad2 | StrafeInvertText | NOT_IN_ORIGINAL | "Strafe Invert" | 
Shell | MenuControlsEditGamepad2 | StrafeInvertHelp | NOT_IN_ORIGINAL | "Inverts left/right strafe axis." | 
Shell | MenuControlsEditGamepad2 | MoveSenseText | NOT_IN_ORIGINAL | "Movement Sensitivity" | 
Shell | MenuControlsEditGamepad2 | MoveSenseHelp | NOT_IN_ORIGINAL | "Adjusts sensitivity of movement input (all directions)." | 
Shell | MenuControlsEditGamepad2 | MoveSpeedText | NOT_IN_ORIGINAL | "Movement Speed" | 
Shell | MenuControlsEditGamepad2 | MoveSpeedHelp | NOT_IN_ORIGINAL | "Adjusts speed of forward/backward input." | 
Shell | MenuControlsEditGamepad2 | MoveInvertText | NOT_IN_ORIGINAL | "Forward/Backward Invert" | 
Shell | MenuControlsEditGamepad2 | MoveInvertHelp | NOT_IN_ORIGINAL | "Inverts forward/backward movement axis." | 
Shell | MenuControlsEditGamepad2 | LookXSpeedText | NOT_IN_ORIGINAL | "Look Left/Right Speed" | 
Shell | MenuControlsEditGamepad2 | LookXSpeedHelp | NOT_IN_ORIGINAL | "Adjusts speed of left/right look input." | 
Shell | MenuControlsEditGamepad2 | LookXInvertText | NOT_IN_ORIGINAL | "Look Left/Right Invert" | 
Shell | MenuControlsEditGamepad2 | LookXInvertHelp | NOT_IN_ORIGINAL | "Inverts look left/right axis." | 
Shell | MenuControlsEditGamepad2 | LookYSpeedText | NOT_IN_ORIGINAL | "Look Up/Down Speed" | 
Shell | MenuControlsEditGamepad2 | LookYSpeedHelp | NOT_IN_ORIGINAL | "Adjusts speed of up/down look input." | 
Shell | MenuControlsEditGamepad2 | LookYInvertText | NOT_IN_ORIGINAL | "Look Up/Down Invert" | 
Shell | MenuControlsEditGamepad2 | LookYInvertHelp | NOT_IN_ORIGINAL | "Inverts look up/down axis." | 
Shell | MenuControlsEditGamepad2 | StrafeDeadZoneText | NOT_IN_ORIGINAL | "Strafe Dead Zone" | 
Shell | MenuControlsEditGamepad2 | StrafeDeadZoneHelp | NOT_IN_ORIGINAL | "Adjusts dead zone of strafe left/right input." | 
Shell | MenuControlsEditGamepad2 | MoveDeadZoneText | NOT_IN_ORIGINAL | "Movement Dead Zone" | 
Shell | MenuControlsEditGamepad2 | MoveDeadZoneHelp | NOT_IN_ORIGINAL | "Adjusts dead zone of forward/backward movement input." | 
Shell | MenuControlsEditGamepad2 | LookXDeadZoneText | NOT_IN_ORIGINAL | "Look Left/Right Dead Zone" | 
Shell | MenuControlsEditGamepad2 | LookXDeadZoneHelp | NOT_IN_ORIGINAL | "Adjusts dead zone of left/right look input." | 
Shell | MenuControlsEditGamepad2 | ResponsivenessTextX | NOT_IN_ORIGINAL | "Look Left/Right Responsiveness" | 
Shell | MenuControlsEditGamepad2 | ResponsivenessHelpX | NOT_IN_ORIGINAL | "Adjusts the responsiveness of the left/right look axis. The higher the number, the quicker your look speed will accelerate to the stick position." | 
Shell | MenuControlsEditGamepad2 | LookYDeadZoneText | NOT_IN_ORIGINAL | "Look Up/Down Dead Zone" | 
Shell | MenuControlsEditGamepad2 | LookYDeadZoneHelp | NOT_IN_ORIGINAL | "Adjusts dead zone of up/down look input." | 
Shell | MenuControlsEditGamepad2 | ResponsivenessTextY | NOT_IN_ORIGINAL | "Look Up/Down Responsiveness" | 
Shell | MenuControlsEditGamepad2 | ResponsivenessHelpY | NOT_IN_ORIGINAL | "Adjusts the responsiveness of the left/right look axis. The higher the number, the quicker your look speed will accelerate to the stick position." | 
Shell | MenuControlsEditGamepad2 | DefJoySensitivity | NOT_IN_ORIGINAL | 1.4 | 
Shell | MenuControlsEditGamepad2 | DefLookSensitivityX | NOT_IN_ORIGINAL | 1.4 | 
Shell | MenuControlsEditGamepad2 | DefLookSensitivityY | NOT_IN_ORIGINAL | 1.5 | 
Shell | MenuControlsEditGamepad2 | DefSpeedBase | NOT_IN_ORIGINAL | 4.00 | 
Shell | MenuControlsEditGamepad2 | DefDeadZone | NOT_IN_ORIGINAL | 0.10 | 
Shell | MenuControlsEditInv | ControlsTitleText | NOT_IN_ORIGINAL | "Inventory" | 
Shell | MenuControlsEditMisc | ControlsTitleText | NOT_IN_ORIGINAL | "Miscellaneous" | 
Shell | MenuControlsEditMovement | ControlsTitleText | NOT_IN_ORIGINAL | "Movement" | 
Shell | MenuControlsEditMulti | ControlsTitleText | NOT_IN_ORIGINAL | "Multiplayer Communication" | 
Shell | MenuControlsEditMulti | AdvSayText | NOT_IN_ORIGINAL | "Preset Say Messages..." | 
Shell | MenuControlsEditMulti | AdvSayHelp | NOT_IN_ORIGINAL | "Set keys for preset Say. To set, open console, type SetSay 1 blahblah. Change number for each SetSay 1-8." | 
Shell | MenuControlsEditMulti | AdvTeamSayText | NOT_IN_ORIGINAL | "Preset TeamSay Messages..." | 
Shell | MenuControlsEditMulti | AdvTeamSayHelp | NOT_IN_ORIGINAL | "Set keys for preset TeamSay. To set, open console, type SetTeamSay 1 blahblah. Change number for each SetTeamSay 1-8." | 
Shell | MenuControlsEditWeapons | ControlsTitleText | NOT_IN_ORIGINAL | "Weapons" | 
Shell | MenuControlsEditWeapons2 | ControlsTitleText | NOT_IN_ORIGINAL | "Weapon Groups" | 
Shell | MenuDifficultyPatch | Msg[0] | VALUE_DIFF | "This file was last saved before the update patch was applied.\\n" | "This file was last saved before the update patch was applied.\n"
Shell | MenuDifficultyPatch | Msg[1] | VALUE_DIFF | "\\n" | "\n"
Shell | MenuDifficultyPatch | Msg[3] | VALUE_DIFF | "being saved correctly.  It is now fixed.  You're welcome.\\n" | "being saved correctly.  It is now fixed.  You're welcome.\n"
Shell | MenuDifficultyPatch | Msg[4] | VALUE_DIFF | "\\n" | "\n"
Shell | MenuDisconnectConfirmation | EndGameExplainText | VALUE_DIFF | "You are hosting a game.  Ending this game will affect all players that joined it.\\n\\nAre you sure you want to end this game?" | "You are hosting a game.  Ending this game will affect all players that joined it.\n\nAre you sure you want to end this game?"
Shell | MenuEnhanced | Msg[0] | VALUE_DIFF | "Congratulations on beating the game! The Enhanced Game is now available.\\n" | "Congratulations on beating the game! The Enhanced Game is now available.\n"
Shell | MenuEnhanced | Msg[1] | VALUE_DIFF | "\\n" | "\n"
Shell | MenuEnhanced | Msg[3] | VALUE_DIFF | "some useful inventory items right from the start.\\n" | "some useful inventory items right from the start.\n"
Shell | MenuEnhanced | MsgColor | VALUE_DIFF | (R=245,G=245,B=245,A=245) | (B=245,G=245,R=245,A=245)
Shell | MenuHolidays | Msg[0] | VALUE_DIFF | "Tick the check box of the holiday\\nyou want to enable in-game!" | "Tick the check box of the holiday\nyou want to enable in-game!"
Shell | MenuImageBusted | aregButtons[0] | VALUE_DIFF | (X=530,Y=430,W=120,H=30) | (X=34742808,Y=571604992,W=430,H=7873038)
Shell | MenuImageBusted | aregButtons[1] | VALUE_DIFF | (X=530,Y=450,W=120,H=30) | (X=571408384,Y=30,W=304224256,H=301989890)
Shell | MenuImageBuy | strBuyLink | VALUE_DIFF | "http: | "http://www.gopostal.com/Postal2DemoBuy/"
Shell | MenuImageBuy | aregButtons[0] | VALUE_DIFF | (X=490,Y=150,W=150,H=30) | (X=32121368,Y=571604992,W=150,H=9839118)
Shell | MenuImageBuy | aregButtons[1] | VALUE_DIFF | (X=490,Y=190,W=150,H=30) | (X=571408384,Y=30,W=-366864384,H=301989889)
Shell | MenuImageCredits | aregButtons[0] | VALUE_DIFF | (X=560,Y=450,W=80,H=30) | (X=36708888,Y=571604992,W=450,H=5251598)
Shell | MenuImageDemoDone | aregButtons[0] | VALUE_DIFF | (X=150,Y=430,W=340,H=45) | (X=9839128,Y=571604992,W=430,H=22290958)
Shell | MenuImageDemoExplain | aregButtons[0] | VALUE_DIFF | (X=560,Y=410,W=80,H=30) | (X=36708888,Y=571604992,W=410,H=5251598)
Shell | MenuImageDemoExplain | aregButtons[1] | VALUE_DIFF | (X=560,Y=440,W=80,H=30) | (X=571408384,Y=30,W=807540736,H=301989890)
Shell | MenuImageH2P | aregButtons[0] | VALUE_DIFF | (X=560,Y=410,W=80,H=30) | (X=36708888,Y=571604992,W=410,H=5251598)
Shell | MenuImageH2P | aregButtons[1] | VALUE_DIFF | (X=560,Y=440,W=80,H=30) | (X=571408384,Y=30,W=807540736,H=301989890)
Shell | MenuImagekeys | aregButtons[0] | VALUE_DIFF | (X=560,Y=410,W=80,H=30) | (X=36708888,Y=571604992,W=410,H=5251598)
Shell | MenuImagekeys | aregButtons[1] | VALUE_DIFF | (X=560,Y=440,W=80,H=30) | (X=571408384,Y=30,W=807540736,H=301989890)
Shell | MenuLoadSave | aiSlotOrder[0] | VALUE_DIFF | 20 /*EASY_SLOT_INDEX*/ | 20
Shell | MenuLoadSave | aiSlotOrder[1] | VALUE_DIFF | 21/*AUTO_SLOT_INDEX*/ | 21
Shell | MenuLoadSave | aiSlotOrder[2] | VALUE_DIFF | 19/*CHECKPOINT_SLOT_INDEX*/ | 19
Shell | MenuLoadSave | CheatedColorHighlight | VALUE_DIFF | (R=252,G=235,B=119,A=255) | (B=119,G=235,R=252,A=255)
Shell | MenuLoadSave | strCheatSlotHelp | VALUE_DIFF | "\\nWARNING: Unlocking achievements has been disabled for this save." | "\nWARNING: Unlocking achievements has been disabled for this save."
Shell | MenuLudicrous | Msg[0] | VALUE_DIFF | "A difficulty made by a sado-masochistic psychopath.\\n" | "A difficulty made by a sado-masochistic psychopath.\n"
Shell | MenuLudicrous | Msg[1] | VALUE_DIFF | "\\n" | "\n"
Shell | MenuLudicrous | Msg[5] | VALUE_DIFF | "Special damage like dismemberment and close range shotgun headshots can kill you instantly, and if that all wasn't bad enough, there are also some other surprises along the way...\\n" | "Special damage like dismemberment and close range shotgun headshots can kill you instantly, and if that all wasn't bad enough, there are also some other surprises along the way...\n"
Shell | MenuMain | DLCHighlightTextColor | VALUE_DIFF | (R=75,G=255,B=75,A=255) | (B=75,G=255,R=75,A=255)
Shell | MenuOptions | MyTextColor | VALUE_DIFF | (R=0,G=255,B=0,A=255) | (G=255,A=255)
Shell | MenuOptions | MyHighlightColor | VALUE_DIFF | (R=160,G=255,B=160,A=255) | (B=160,G=255,R=160,A=255)
Shell | MenuPerformanceAdvanced | PerformanceWarningTitle | VALUE_DIFF | "Warning" | "Performance Warning"
Shell | MenuPerformanceAdvanced | PerformanceWarningText | VALUE_DIFF | "Enabling this option could seriously impact performance" | "The change you made may adversely affect your performance."
Shell | MenuPerformanceWizard | Msg[11] | VALUE_DIFF | "only take effect if you exit the game and then start it again.\\n" | "only take effect if you exit the game and then start it again.\n"
Shell | MenuPerformanceWizard | Msg[12] | VALUE_DIFF | "\\n" | "\n"
Shell | MenuPlayer | ConfirmTeamChangeText | VALUE_DIFF | "Some games don't allow switching teams.\\n\\nIf this game allows switching and the game already started then your character will die and you'll lose one point.\\n\\nDo you want to switch teams?" | "Some games don't allow switching teams.\n\nIf this game allows switching and the game already started then your character will die and you'll lose one point.\n\nDo you want to switch teams?"
Shell | MenuReticle | CrosshairGroupHelp | VALUE_DIFF | "Classic - fixed color and size. \\nNew - color and size can be customized." | "Classic - fixed color and size. \nNew - color and size can be customized."
Shell | MenuReticle | ExplainText | VALUE_DIFF | "\\nCustom crosshair is not set up. It can be changed in 'User.ini' file (System folder) under 'CustomReticle'.\\nExample of correctly defined crosshair texture path:  \\n\\nCustomReticle=Texture'xPatchTex.UniqueCrosshair'" | "\nCustom crosshair is not set up. It can be changed in 'User.ini' file (System folder) under 'CustomReticle'.\nExample of correctly defined crosshair texture path:  \n\nCustomReticle=Texture'xPatchTex.UniqueCrosshair'"
Shell | MenuSelectors | SetGroupCellColor[1] | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Shell | MenuSelectors | SetSelectedGroupElementColor[1] | VALUE_DIFF | (R=255,G=255,B=0,A=63) | (G=255,R=255,A=63)
Shell | MenuSelectors | SetSelectedWeaponElementColor[1] | VALUE_DIFF | (R=255,G=255,B=0,A=63) | (G=255,R=255,A=63)
Shell | MenuSelectors | SetAmmoBarBGColor[1] | VALUE_DIFF | (R=63,G=63,B=63,A=255) | (B=63,G=63,R=63,A=255)
Shell | MenuSelectors | SetAmmoBarColor[1] | VALUE_DIFF | (R=160,G=0,B=0,A=255) | (R=160,A=255)
Shell | MenuSelectors | SetGroupCellColor[2] | VALUE_DIFF | (R=1,G=1,B=1,A=255) | (B=1,G=1,R=1,A=255)
Shell | MenuSelectors | SetSelectedGroupElementColor[2] | VALUE_DIFF | (R=0,G=0,B=0,A=100) | (A=100)
Shell | MenuSelectors | SetSelectedWeaponElementColor[2] | VALUE_DIFF | (R=0,G=0,B=0,A=140) | (A=140)
Shell | MenuSelectors | SetAmmoBarBGColor[2] | VALUE_DIFF | (R=33,G=33,B=33,A=255) | (B=33,G=33,R=33,A=255)
Shell | MenuSelectors | SetAmmoBarColor[2] | VALUE_DIFF | (R=200,G=200,B=200,A=255) | (B=200,G=200,R=200,A=255)
Shell | MenuSelectors | SetSelectedColor[1] | VALUE_DIFF | (R=64,G=64,B=64,A=255) | (B=64,G=64,R=64,A=255)
Shell | MenuSelectors | SetBackgroundColor[1] | VALUE_DIFF | (R=255,G=255,B=255,A=175) | (B=255,G=255,R=255,A=175)
Shell | MenuSelectors | SetBorderColor[1] | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Shell | MenuSelectors | SetUnlockedArrowColor[1] | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Shell | MenuSelectors | SetLockedArrowColor[1] | VALUE_DIFF | (R=64,G=64,B=64,A=255) | (B=64,G=64,R=64,A=255)
Shell | MenuSelectors | SetSelectedColor[2] | VALUE_DIFF | (R=255,G=255,B=255,A=20) | (B=255,G=255,R=255,A=20)
Shell | MenuSelectors | SetBackgroundColor[2] | VALUE_DIFF | (R=255,G=255,B=255,A=175) | (B=255,G=255,R=255,A=175)
Shell | MenuSelectors | SetBorderColor[2] | VALUE_DIFF | (R=1,G=1,B=1,A=255) | (B=1,G=1,R=1,A=255)
Shell | MenuSelectors | SetUnlockedArrowColor[2] | VALUE_DIFF | (R=200,G=200,B=200,A=255) | (B=200,G=200,R=200,A=255)
Shell | MenuSelectors | SetLockedArrowColor[2] | VALUE_DIFF | (R=64,G=64,B=64,A=175) | (B=64,G=64,R=64,A=175)
Shell | MenuSelectors | LoadTextures[0] | NOT_IN_ORIGINAL | Texture'xPatchTex.HUD.selector_red"' | 
Shell | MenuStart | EnhancedHelp | VALUE_DIFF | "This mode has more power-ups, several enhanced weapons, and some useful inventory items right from the start.\\nNOTICE: Speedrun achievements cannot be unlocked in this mode." | "This mode has more power-ups, several enhanced weapons, and some useful inventory items right from the start.\nNOTICE: Speedrun achievements cannot be unlocked in this mode."
Shell | MenuStart | DayComboHelp | VALUE_DIFF | "Select day you want to start the game with.\\nNOTICE: Achievements for beating the game in certain ways cannot be unlocked when you don't start from the first day." | "Select day you want to start the game with.\nNOTICE: Achievements for beating the game in certain ways cannot be unlocked when you don't start from the first day."
Shell | MenuStart | UNLOCK_DAYSELECT_ACHIEVEMENT | VALUE_DIFF | SundayComplete | "SundayComplete"
Shell | MenuTheyHateMe | Msg[0] | VALUE_DIFF | "You have selected a challenging difficulty level.\\n" | "You have selected a challenging difficulty level.\n"
Shell | MenuTheyHateMe | Msg[1] | VALUE_DIFF | "\\n" | "\n"
Shell | MenuTheyHateMe | Msg[4] | VALUE_DIFF | "you and even RWS employees will be after you.\\n" | "you and even RWS employees will be after you.\n"
Shell | MenuTheyHateMe | Msg[6] | VALUE_DIFF | "changes the dynamics of interaction in the game--be ready for some pain!\\n" | "changes the dynamics of interaction in the game--be ready for some pain!\n"
Shell | MenuTheyHateMe | MsgColor | VALUE_DIFF | (R=245,G=245,B=245,A=245) | (B=245,G=245,R=245,A=245)
Shell | ShellInputBox | clrBack | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Shell | ShellLookAndFeel | NormalTextColor | VALUE_DIFF | (R=160,G=10,B=10,A=255) | (B=10,G=10,R=160,A=255)
Shell | ShellLookAndFeel | ShadowTextColor | VALUE_DIFF | (R=10,G=10,B=10,A=255) | (B=10,G=10,R=10,A=255)
Shell | ShellLookAndFeel | HighlightTextColor | VALUE_DIFF | (R=255,G=75,B=75,A=255) | (B=75,G=75,R=255,A=255)
Shell | ShellLookAndFeel | TexFrameTL | VALUE_DIFF | (X=0,Y=0,W=2,H=14) | (X=139790,Y=571408384,W=14,H=1511811584)
Shell | ShellLookAndFeel | TexFrameT | VALUE_DIFF | (X=32,Y=0,W=1,H=14) | (X=2105880,Y=571342848,W=1,H=926223)
Shell | ShellLookAndFeel | TexFrameTR | VALUE_DIFF | (X=126,Y=0,W=2,H=14) | (X=8266264,Y=571342848,W=2,H=926223)
Shell | ShellLookAndFeel | TexFrameL | VALUE_DIFF | (X=0,Y=32,W=2,H=1) | (X=2105874,Y=571342848,W=2,H=74255)
Shell | ShellLookAndFeel | TexFrameR | VALUE_DIFF | (X=126,Y=32,W=2,H=1) | (X=8266264,Y=571604992,W=32,H=139790)
Shell | ShellLookAndFeel | TexFrameBL | VALUE_DIFF | (X=0,Y=125,W=2,H=3) | (X=8200722,Y=571342848,W=2,H=205327)
Shell | ShellLookAndFeel | TexFrameB | VALUE_DIFF | (X=32,Y=125,W=1,H=3) | (X=2105880,Y=571604992,W=125,H=74254)
Shell | ShellLookAndFeel | TexFrameBR | VALUE_DIFF | (X=126,Y=125,W=2,H=3) | (X=8266264,Y=571604992,W=125,H=139790)
Shell | ShellLookAndFeel | TexFrameSBL | VALUE_DIFF | (X=0,Y=112,W=2,H=16) | (X=7348754,Y=571342848,W=2,H=1057295)
Shell | ShellLookAndFeel | TexFrameSB | VALUE_DIFF | (X=32,Y=112,W=1,H=16) | (X=2105880,Y=571604992,W=112,H=74254)
Shell | ShellLookAndFeel | TexFrameSBR | VALUE_DIFF | (X=112,Y=112,W=16,H=16) | (X=7348760,Y=571604992,W=112,H=1057294)
Shell | ShellLookAndFeel | FrameTL | VALUE_DIFF | (X=0,Y=0,W=2,H=32) | (X=139790,Y=571408384,W=32,H=1511147776)
Shell | ShellLookAndFeel | FrameT | VALUE_DIFF | (X=32,Y=0,W=1,H=32) | (X=2105880,Y=571342848,W=1,H=2105871)
Shell | ShellLookAndFeel | FrameTR | VALUE_DIFF | (X=126,Y=0,W=2,H=32) | (X=8266264,Y=571342848,W=2,H=2105871)
Shell | ShellLookAndFeel | FrameL | VALUE_DIFF | (X=0,Y=32,W=2,H=1) | (X=2105874,Y=571342848,W=2,H=74255)
Shell | ShellLookAndFeel | FrameR | VALUE_DIFF | (X=126,Y=32,W=2,H=1) | (X=8266264,Y=571604992,W=32,H=139790)
Shell | ShellLookAndFeel | FrameBL | VALUE_DIFF | (X=0,Y=125,W=2,H=3) | (X=8200722,Y=571342848,W=2,H=205327)
Shell | ShellLookAndFeel | FrameB | VALUE_DIFF | (X=32,Y=125,W=1,H=3) | (X=2105880,Y=571604992,W=125,H=74254)
Shell | ShellLookAndFeel | FrameBR | VALUE_DIFF | (X=126,Y=125,W=2,H=3) | (X=8266264,Y=571604992,W=125,H=139790)
Shell | ShellLookAndFeel | FrameSBL | VALUE_DIFF | (X=0,Y=112,W=2,H=16) | (X=7348754,Y=571342848,W=2,H=1057295)
Shell | ShellLookAndFeel | FrameSB | VALUE_DIFF | (X=32,Y=112,W=1,H=16) | (X=2105880,Y=571604992,W=112,H=74254)
Shell | ShellLookAndFeel | FrameSBR | VALUE_DIFF | (X=112,Y=112,W=16,H=16) | (X=7348760,Y=571604992,W=112,H=1057294)
Shell | ShellLookAndFeel | FrameActiveTitleColor | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
Shell | ShellLookAndFeel | FrameInactiveTitleColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Shell | ShellLookAndFeel | HeadingActiveTitleColor | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
Shell | ShellLookAndFeel | HeadingInActiveTitleColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
Shell | ShellLookAndFeel | CloseBoxUp | VALUE_DIFF | (X=4,Y=32,W=11,H=11) | (X=270872,Y=571604992,W=32,H=729614)
Shell | ShellLookAndFeel | CloseBoxDown | VALUE_DIFF | (X=4,Y=43,W=11,H=11) | (X=270872,Y=571604992,W=43,H=729614)
Shell | ShellLookAndFeel | ComboBtnUp | VALUE_DIFF | (X=20,Y=60,W=12,H=12) | (X=1319448,Y=571604992,W=60,H=795150)
Shell | ShellLookAndFeel | ComboBtnDown | VALUE_DIFF | (X=32,Y=60,W=12,H=12) | (X=2105880,Y=571604992,W=60,H=795150)
Shell | ShellLookAndFeel | ComboBtnDisabled | VALUE_DIFF | (X=44,Y=60,W=12,H=12) | (X=2892312,Y=571604992,W=60,H=795150)
Shell | ShellLookAndFeel | EditBoxTextColor | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
Shell | ShellLookAndFeel | TabSelectedL | VALUE_DIFF | (X=4,Y=80,W=3,H=17) | (X=270872,Y=571604992,W=80,H=205326)
Shell | ShellLookAndFeel | TabSelectedM | VALUE_DIFF | (X=7,Y=80,W=1,H=17) | (X=467480,Y=571604992,W=80,H=74254)
Shell | ShellLookAndFeel | TabSelectedR | VALUE_DIFF | (X=54,Y=80,W=3,H=17) | (X=3547672,Y=571604992,W=80,H=205326)
Shell | ShellLookAndFeel | TabBackground | VALUE_DIFF | (X=4,Y=79,W=1,H=1) | (X=270872,Y=571604992,W=79,H=74254)
Shell | ShellLookAndFeel | SBUpUp | VALUE_DIFF | (X=20,Y=16,W=12,H=10) | (X=1319448,Y=571604992,W=16,H=795150)
Shell | ShellLookAndFeel | SBUpDown | VALUE_DIFF | (X=32,Y=16,W=12,H=10) | (X=2105880,Y=571604992,W=16,H=795150)
Shell | ShellLookAndFeel | SBUpDisabled | VALUE_DIFF | (X=44,Y=16,W=12,H=10) | (X=2892312,Y=571604992,W=16,H=795150)
Shell | ShellLookAndFeel | SBDownUp | VALUE_DIFF | (X=20,Y=26,W=12,H=10) | (X=1319448,Y=571604992,W=26,H=795150)
Shell | ShellLookAndFeel | SBDownDown | VALUE_DIFF | (X=32,Y=26,W=12,H=10) | (X=2105880,Y=571604992,W=26,H=795150)
Shell | ShellLookAndFeel | SBDownDisabled | VALUE_DIFF | (X=44,Y=26,W=12,H=10) | (X=2892312,Y=571604992,W=26,H=795150)
Shell | ShellLookAndFeel | SBLeftUp | VALUE_DIFF | (X=20,Y=48,W=10,H=12) | (X=1319448,Y=571604992,W=48,H=664078)
Shell | ShellLookAndFeel | SBLeftDown | VALUE_DIFF | (X=30,Y=48,W=10,H=12) | (X=1974808,Y=571604992,W=48,H=664078)
Shell | ShellLookAndFeel | SBLeftDisabled | VALUE_DIFF | (X=40,Y=48,W=10,H=12) | (X=2630168,Y=571604992,W=48,H=664078)
Shell | ShellLookAndFeel | SBRightUp | VALUE_DIFF | (X=20,Y=36,W=10,H=12) | (X=1319448,Y=571604992,W=36,H=664078)
Shell | ShellLookAndFeel | SBRightDown | VALUE_DIFF | (X=30,Y=36,W=10,H=12) | (X=1974808,Y=571604992,W=36,H=664078)
Shell | ShellLookAndFeel | SBRightDisabled | VALUE_DIFF | (X=40,Y=36,W=10,H=12) | (X=2630168,Y=571604992,W=36,H=664078)
Shell | ShellLookAndFeel | SBBackground | VALUE_DIFF | (X=4,Y=79,W=1,H=1) | (X=270872,Y=571604992,W=79,H=74254)
Shell | ShellLookAndFeel | BevelUpTL | VALUE_DIFF | (X=4,Y=16,W=2,H=2) | (X=270872,Y=571604992,W=16,H=139790)
Shell | ShellLookAndFeel | BevelUpT | VALUE_DIFF | (X=10,Y=16,W=1,H=2) | (X=664088,Y=571604992,W=16,H=74254)
Shell | ShellLookAndFeel | BevelUpTR | VALUE_DIFF | (X=18,Y=16,W=2,H=2) | (X=1188376,Y=571604992,W=16,H=139790)
Shell | ShellLookAndFeel | BevelUpL | VALUE_DIFF | (X=4,Y=20,W=2,H=1) | (X=270872,Y=571604992,W=20,H=139790)
Shell | ShellLookAndFeel | BevelUpR | VALUE_DIFF | (X=18,Y=20,W=2,H=1) | (X=1188376,Y=571604992,W=20,H=139790)
Shell | ShellLookAndFeel | BevelUpBL | VALUE_DIFF | (X=4,Y=30,W=2,H=2) | (X=270872,Y=571604992,W=30,H=139790)
Shell | ShellLookAndFeel | BevelUpB | VALUE_DIFF | (X=10,Y=30,W=1,H=2) | (X=664088,Y=571604992,W=30,H=74254)
Shell | ShellLookAndFeel | BevelUpBR | VALUE_DIFF | (X=18,Y=30,W=2,H=2) | (X=1188376,Y=571604992,W=30,H=139790)
Shell | ShellLookAndFeel | BevelUpArea | VALUE_DIFF | (X=8,Y=20,W=1,H=1) | (X=533016,Y=571604992,W=20,H=74254)
Shell | ShellLookAndFeel | HLine | VALUE_DIFF | (X=5,Y=78,W=1,H=2) | (X=336408,Y=571604992,W=78,H=74254)
Shell | ShellLookAndFeel | TabUnselectedL | VALUE_DIFF | (X=57,Y=80,W=3,H=15) | (X=3744280,Y=571604992,W=80,H=205326)
Shell | ShellLookAndFeel | TabUnselectedM | VALUE_DIFF | (X=60,Y=80,W=1,H=15) | (X=3940888,Y=571604992,W=80,H=74254)
Shell | ShellLookAndFeel | TabUnselectedR | VALUE_DIFF | (X=108,Y=80,W=3,H=15) | (X=7086616,Y=571604992,W=80,H=205326)
Shell | ShellLookAndFeel | NormalBackgroundColor | VALUE_DIFF | (R=255,G=255,B=255) | (B=255,G=255,R=255)
Shell | ShellMenuCW | OpenHelp | VALUE_DIFF | "Connect to a server using its IP Address or postal2: | "Connect to a server using its IP Address or postal2:// URL"
Shell | ShellMenuCW | HintColor | VALUE_DIFF | (R=192,G=192,B=192,A=255) | (B=192,G=192,R=192,A=255)
Shell | ShellMenuCW | SliderValColor | VALUE_DIFF | (R=160,G=160,B=160,A=255) | (B=160,G=160,R=160,A=255)
Shell | SubActionSceneProps | Icon | VALUE_DIFF | SubActionTrigger | Texture'Engine.SubActionTrigger'
Shell | SubActionTitle | Icon | VALUE_DIFF | SubActionFade | Texture'Engine.SubActionFade'
Shell | WorkshopStartMatchCW | GameTypeText | VALUE_DIFF | "Game Mode" | "Game Type"
Shell | WorkshopStartMatchCW | MapDescriptionMissingText | VALUE_DIFF | "No description has been provided for this map." | "No description."
Shell | xPatchMenuBase | CustomColor | VALUE_DIFF | (R=245,G=245,B=245,A=245) | (B=245,G=245,R=245,A=245)
Shell | xPatchMenuBase | PerformanceText | VALUE_DIFF | "Enabling this option may adversely affect performance." | "Performance"
Shell | xPatchMenuViewmodels | WeaponFOVSliderHelp | VALUE_DIFF | "Additional value to the default field of view of the weapon viewmodel.\\nNOTE: Camera FOV can be changed in performance options." | "Additional value to the default field of view of the weapon viewmodel.\nNOTE: Camera FOV can be changed in performance options."
Shell | xPatchMenuWeapons | DynamicLightsText | VALUE_DIFF | "Dynamic Lights" | "Dynamic Weapon Lights"
Shell | xPatchMenuWeapons | DynamicLightsHelp | VALUE_DIFF | "Enables muzzle flash dynamic lighting." | "Guns use dynamic lighting when shooting"
Shell | xPatchMenuWelcome | MsgColor | VALUE_DIFF | (R=245,G=245,B=245,A=245) | (B=245,G=245,R=245,A=245)
Shell | xPatchPageBase | TextColor | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
Shell | xPatchPageBase | LabelColor | VALUE_DIFF | (R=200,G=200,B=200,A=255) | (B=200,G=200,R=200,A=255)
Shell | xPatchPageBase | HelpColor | VALUE_DIFF | (R=225,G=40,B=40,A=255) | (B=40,G=40,R=225,A=255)
Shell | xPatchPageClassic | PageHeaderText | NOT_IN_ORIGINAL | "NOTE: Some settings will apply after level transition." | 
Shell | xPatchPageClassic | ControlWidthPercent | NOT_IN_ORIGINAL | 0.75 | 
Shell | xPatchPageClassic | ClassicGameText | NOT_IN_ORIGINAL | "Classic Mode" | 
Shell | xPatchPageClassic | RegularGameText | NOT_IN_ORIGINAL | "Regular Game" | 
Shell | xPatchPageClassic | RadioHeight | NOT_IN_ORIGINAL | 18 | 
Shell | xPatchPageClassic | RadioOffset | NOT_IN_ORIGINAL | 75 | 
Shell | xPatchPageClassic | ClassicModes[0] | NOT_IN_ORIGINAL | "Classic Mode" | 
Shell | xPatchPageClassic | ClassicModes[1] | NOT_IN_ORIGINAL | "Regular Game" | 
Shell | xPatchPageClassic | ClassicComboText | NOT_IN_ORIGINAL | "Apply options below to..." | 
Shell | xPatchPageClassic | ClassicComboHelp | NOT_IN_ORIGINAL | "Select the game mode you want to adjust the settings below for." | 
Shell | xPatchPageClassic | ClassicModeText | NOT_IN_ORIGINAL | "Classic Mode" | 
Shell | xPatchPageClassic | ClassicModeHelp | NOT_IN_ORIGINAL | "Toggle Classic Mode for current game." | 
Shell | xPatchPageClassic | ClassicModeOffHelp | NOT_IN_ORIGINAL | "Can't be toggled in Main Menu." | 
Shell | xPatchPageClassic | DisableText | NOT_IN_ORIGINAL | "Disable Classic Mode" | 
Shell | xPatchPageClassic | DisableHelp | NOT_IN_ORIGINAL | "Disables Classic Mode for the current game." | 
Shell | xPatchPageClassic | DisableConfirmText | NOT_IN_ORIGINAL | "Are you sure you want to disable Classic Mode? You won't be able to enable it again for this game." | 
Shell | xPatchPageClassic | ClassicLoadText | NOT_IN_ORIGINAL | "Classic Loading Screens" | 
Shell | xPatchPageClassic | ClassicLoadHelp | NOT_IN_ORIGINAL | "Toggles original day loading screens. This feature is always enabled in Classic Mode." | 
Shell | xPatchPageClassic | ClassicAnimsText | NOT_IN_ORIGINAL | "Classic NPC Animations" | 
Shell | xPatchPageClassic | ClassicAnimsHelp | NOT_IN_ORIGINAL | "Toggles old variations of a few character animations." | 
Shell | xPatchPageClassic | ClassicZombiesText | NOT_IN_ORIGINAL | "Classic Zombies" | 
Shell | xPatchPageClassic | ClassicZombiesHelp | NOT_IN_ORIGINAL | "Toggles old variations of Apocalypse Weekend zombies skins and their animations." | 
Shell | xPatchPageClassic | ClassicHandsText | NOT_IN_ORIGINAL | "Oldskool Hands" | 
Shell | xPatchPageClassic | ClassicHandsHelp | NOT_IN_ORIGINAL | "Toggles old pre-Share The Pain viewmodels. Works only with original POSTAL 2 weapons." | 
Shell | xPatchPageClassic | OldskoolCrapText | NOT_IN_ORIGINAL | "You have some of the new weapons allowed in the current game. Note that old models will only be applied to the original POSTAL 2 weapons." | 
Shell | xPatchPageClassic | NoAWWeaponsText | NOT_IN_ORIGINAL | "Allow AW Weapons" | 
Shell | xPatchPageClassic | NoAWWeaponsHelp | NOT_IN_ORIGINAL | "Allows Apocalypse Weekend weapons (Machete, Sledge, Scythe) to appear during Monday-Friday in Classic Mode. (AW weapons will still be always present during the weekend, regardless of this setting)." | 
Shell | xPatchPageClassic | AllowExceptionsText | NOT_IN_ORIGINAL | "Allow Exceptions" | 
Shell | xPatchPageClassic | AllowExceptionsHelp | NOT_IN_ORIGINAL | "Allows weapons from your exceptions list to not be removed in Classic Mode." | 
Shell | xPatchPageClassic | MeleeBloodText | NOT_IN_ORIGINAL | "Classic Melee" | 
Shell | xPatchPageClassic | MeleeBloodHelp | NOT_IN_ORIGINAL | "Restores original damage and disables new bloodied skins for Shovel and Baton." | 
Shell | xPatchPageClassic | ClassicIconsText | NOT_IN_ORIGINAL | "Classic Icons" | 
Shell | xPatchPageClassic | ClassicIconsHelp | NOT_IN_ORIGINAL | "Changes some icons to their upscaled original-style versions." | 
Shell | xPatchPageClassic | ClassicCarsText | NOT_IN_ORIGINAL | "Classic Police Cars" | 
Shell | xPatchPageClassic | ClassicCarsHelp | NOT_IN_ORIGINAL | "Restores original Police Car models." | 
Shell | xPatchPageClassic | ClassicDudeText | NOT_IN_ORIGINAL | "Classic POSTAL Dude" | 
Shell | xPatchPageClassic | ClassicDudeHelp | NOT_IN_ORIGINAL | "Restores the pre-Apocalypse Weekend POSTAL Dude head model." | 
Shell | xPatchPageClassic | MoveLeftText | NOT_IN_ORIGINAL | "<--" | 
Shell | xPatchPageClassic | MoveRightText | NOT_IN_ORIGINAL | "-->" | 
Shell | xPatchPageClassic | ExcludeCaption | NOT_IN_ORIGINAL | "Excluded Weapons" | 
Shell | xPatchPageClassic | ExcludeHelp | NOT_IN_ORIGINAL | "These weapons will not be used.  Click and drag weapons to the right list if you want to use them." | 
Shell | xPatchPageClassic | IncludeCaption | NOT_IN_ORIGINAL | "Included Weapons" | 
Shell | xPatchPageClassic | IncludeHelp | NOT_IN_ORIGINAL | "These weapons will be used.  Click and drag weapons to the left list to remove them." | 
Shell | xPatchPageClassic | NewWeaponsList[0] | NOT_IN_ORIGINAL | (WeaponClass="EDStuff.MP5Weapon",PickupClass="EDStuff.MP5Pickup",AmmoClass="EDStuff.MP5AmmoPickup") | 
Shell | xPatchPageClassic | NewWeaponsList[1] | NOT_IN_ORIGINAL | (WeaponClass="EDStuff.GSelectWeapon",PickupClass="EDStuff.GSelectPickup",AmmoClass="EDStuff.GSelectAmmoPickup") | 
Shell | xPatchPageClassic | NewWeaponsList[2] | NOT_IN_ORIGINAL | (WeaponClass="EDStuff.GrenadeLauncherWeapon",PickupClass="EDStuff.GrenadeLauncherPickup") | 
Shell | xPatchPageClassic | NewWeaponsList[3] | NOT_IN_ORIGINAL | (WeaponClass="EDStuff.ShearsWeapon",PickupClass="EDStuff.ShearsPickup") | 
Shell | xPatchPageClassic | NewWeaponsList[4] | NOT_IN_ORIGINAL | (WeaponClass="EDStuff.AxeWeapon",PickupClass="EDStuff.AxePickup") | 
Shell | xPatchPageClassic | NewWeaponsList[5] | NOT_IN_ORIGINAL | (WeaponClass="EDStuff.BaliWeapon",PickupClass="EDStuff.BaliPickup") | 
Shell | xPatchPageClassic | NewWeaponsList[6] | NOT_IN_ORIGINAL | (WeaponClass="EDStuff.DynamiteWeapon",PickupClass="EDStuff.DynamitePickup") | 
Shell | xPatchPageClassic | NewWeaponsList[7] | NOT_IN_ORIGINAL | (WeaponClass="AWPStuff.NukeWeapon",PickupClass="AWPStuff.NukePickup",AmmoClass="AWPStuff.NukeAmmoPickup") | 
Shell | xPatchPageClassic | NewWeaponsList[8] | NOT_IN_ORIGINAL | (WeaponClass="AWPStuff.SawnOffWeapon",PickupClass="AWPStuff.SawnOffPickup") | 
Shell | xPatchPageClassic | NewWeaponsList[9] | NOT_IN_ORIGINAL | (WeaponClass="AWPStuff.BaseballBatWeapon",PickupClass="AWPStuff.BaseballBatPickup") | 
Shell | xPatchPageClassic | NewWeaponsList[10] | NOT_IN_ORIGINAL | (WeaponClass="AWPStuff.ChainsawWeapon",PickupClass="AWPStuff.ChainSawPickup") | 
Shell | xPatchPageClassic | NewWeaponsList[11] | NOT_IN_ORIGINAL | (WeaponClass="AWPStuff.DustersWeapon",PickupClass="AWPStuff.DustersPickup") | 
Shell | xPatchPageClassic | NewWeaponsList[12] | NOT_IN_ORIGINAL | (WeaponClass="AWPStuff.FlameWeapon",PickupClass="AWPStuff.FlamePickup") | 
Shell | xPatchPageClassic | NewWeaponsList[13] | NOT_IN_ORIGINAL | (WeaponClass="Inventory.MrDKNadeWeapon",PickupClass="Inventory.MrDKNadePickup") | 
Shell | xPatchPageClassic | NewWeaponsList[14] | NOT_IN_ORIGINAL | (WeaponClass="P2R.ProtestSignWeapon",PickupClass="P2R.ProtestSignPickup") | 
Shell | xPatchPageClassicRG | LastRadio | NOT_IN_ORIGINAL | 1 | 
UBrowser | UBrowserBrowserButton | ClickURL | VALUE_DIFF | "http: | "http://www.postal2.com"
UBrowser | UBrowserBufferedTcpLink | LinkMode | NOT_IN_ORIGINAL | MODE_Text | 
UBrowser | UBrowserIRCSetupClient | WarningText | VALUE_DIFF | "The chat facility will connect you to the Internet Relay Chat (IRC) network.\\n\\nRunning With Scissors is not responsible for the content of any channels in IRC. You enter these channels at your own risk.\\n\\nAre you sure you still want to connect?" | "The chat facility will connect you to the Internet Relay Chat (IRC) network.\n\nRunning With Scissors is not responsible for the content of any channels in IRC. You enter these channels at your own risk.\n\nAre you sure you still want to connect?"
UBrowser | UBrowserServerGrid | DefaultHelpText | VALUE_DIFF | "Shows available game servers.\\nClick to select.  Right-click for options." | "Shows available game servers.\nClick to select.  Right-click for options."
UDebugMenu | UDebugBlueLookAndFeel | FrameTL | VALUE_DIFF | (X=0,Y=0,W=2,H=16) | (X=139778,Y=570621952,W=16,H=1510164736)
UDebugMenu | UDebugBlueLookAndFeel | FrameT | VALUE_DIFF | (X=32,Y=0,W=1,H=16) | (X=2105861,Y=570556416,W=1,H=1057283)
UDebugMenu | UDebugBlueLookAndFeel | FrameTR | VALUE_DIFF | (X=126,Y=0,W=2,H=16) | (X=8266245,Y=570556416,W=2,H=1057283)
UDebugMenu | UDebugBlueLookAndFeel | FrameL | VALUE_DIFF | (X=0,Y=32,W=2,H=1) | (X=2105860,Y=570556416,W=2,H=74243)
UDebugMenu | UDebugBlueLookAndFeel | FrameR | VALUE_DIFF | (X=126,Y=32,W=2,H=1) | (X=8266245,Y=570687488,W=32,H=139778)
UDebugMenu | UDebugBlueLookAndFeel | FrameBL | VALUE_DIFF | (X=0,Y=125,W=2,H=3) | (X=8200708,Y=570556416,W=2,H=205315)
UDebugMenu | UDebugBlueLookAndFeel | FrameB | VALUE_DIFF | (X=32,Y=125,W=1,H=3) | (X=2105861,Y=570687488,W=125,H=74242)
UDebugMenu | UDebugBlueLookAndFeel | FrameBR | VALUE_DIFF | (X=126,Y=125,W=2,H=3) | (X=8266245,Y=570687488,W=125,H=139778)
UDebugMenu | UDebugBlueLookAndFeel | FrameSBL | VALUE_DIFF | (X=0,Y=112,W=2,H=16) | (X=7348740,Y=570556416,W=2,H=1057283)
UDebugMenu | UDebugBlueLookAndFeel | FrameSB | VALUE_DIFF | (X=32,Y=112,W=1,H=16) | (X=2105861,Y=570687488,W=112,H=74242)
UDebugMenu | UDebugBlueLookAndFeel | FrameSBR | VALUE_DIFF | (X=112,Y=112,W=16,H=16) | (X=7348741,Y=570687488,W=112,H=1057282)
UDebugMenu | UDebugBlueLookAndFeel | FrameActiveTitleColor | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
UDebugMenu | UDebugBlueLookAndFeel | FrameInactiveTitleColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
UDebugMenu | UDebugBlueLookAndFeel | HeadingActiveTitleColor | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
UDebugMenu | UDebugBlueLookAndFeel | HeadingInActiveTitleColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
UDebugMenu | UDebugBlueLookAndFeel | CloseBoxUp | VALUE_DIFF | (X=4,Y=32,W=11,H=11) | (X=270853,Y=570687488,W=32,H=729602)
UDebugMenu | UDebugBlueLookAndFeel | CloseBoxDown | VALUE_DIFF | (X=4,Y=43,W=11,H=11) | (X=270853,Y=570687488,W=43,H=729602)
UDebugMenu | UDebugBlueLookAndFeel | ComboBtnUp | VALUE_DIFF | (X=20,Y=60,W=12,H=12) | (X=1319429,Y=570687488,W=60,H=795138)
UDebugMenu | UDebugBlueLookAndFeel | ComboBtnDown | VALUE_DIFF | (X=32,Y=60,W=12,H=12) | (X=2105861,Y=570687488,W=60,H=795138)
UDebugMenu | UDebugBlueLookAndFeel | ComboBtnDisabled | VALUE_DIFF | (X=44,Y=60,W=12,H=12) | (X=2892293,Y=570687488,W=60,H=795138)
UDebugMenu | UDebugBlueLookAndFeel | EditBoxTextColor | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
UDebugMenu | UDebugBlueLookAndFeel | TabSelectedL | VALUE_DIFF | (X=4,Y=80,W=3,H=17) | (X=270853,Y=570687488,W=80,H=205314)
UDebugMenu | UDebugBlueLookAndFeel | TabSelectedM | VALUE_DIFF | (X=7,Y=80,W=1,H=17) | (X=467461,Y=570687488,W=80,H=74242)
UDebugMenu | UDebugBlueLookAndFeel | TabSelectedR | VALUE_DIFF | (X=55,Y=80,W=2,H=17) | (X=3613189,Y=570687488,W=80,H=139778)
UDebugMenu | UDebugBlueLookAndFeel | TabBackground | VALUE_DIFF | (X=4,Y=79,W=1,H=1) | (X=270853,Y=570687488,W=79,H=74242)
UDebugMenu | UDebugBlueLookAndFeel | SBUpUp | VALUE_DIFF | (X=20,Y=16,W=12,H=10) | (X=1319429,Y=570687488,W=16,H=795138)
UDebugMenu | UDebugBlueLookAndFeel | SBUpDown | VALUE_DIFF | (X=32,Y=16,W=12,H=10) | (X=2105861,Y=570687488,W=16,H=795138)
UDebugMenu | UDebugBlueLookAndFeel | SBUpDisabled | VALUE_DIFF | (X=44,Y=16,W=12,H=10) | (X=2892293,Y=570687488,W=16,H=795138)
UDebugMenu | UDebugBlueLookAndFeel | SBDownUp | VALUE_DIFF | (X=20,Y=26,W=12,H=10) | (X=1319429,Y=570687488,W=26,H=795138)
UDebugMenu | UDebugBlueLookAndFeel | SBDownDown | VALUE_DIFF | (X=32,Y=26,W=12,H=10) | (X=2105861,Y=570687488,W=26,H=795138)
UDebugMenu | UDebugBlueLookAndFeel | SBDownDisabled | VALUE_DIFF | (X=44,Y=26,W=12,H=10) | (X=2892293,Y=570687488,W=26,H=795138)
UDebugMenu | UDebugBlueLookAndFeel | SBLeftUp | VALUE_DIFF | (X=20,Y=48,W=10,H=12) | (X=1319429,Y=570687488,W=48,H=664066)
UDebugMenu | UDebugBlueLookAndFeel | SBLeftDown | VALUE_DIFF | (X=30,Y=48,W=10,H=12) | (X=1974789,Y=570687488,W=48,H=664066)
UDebugMenu | UDebugBlueLookAndFeel | SBLeftDisabled | VALUE_DIFF | (X=40,Y=48,W=10,H=12) | (X=2630149,Y=570687488,W=48,H=664066)
UDebugMenu | UDebugBlueLookAndFeel | SBRightUp | VALUE_DIFF | (X=20,Y=36,W=10,H=12) | (X=1319429,Y=570687488,W=36,H=664066)
UDebugMenu | UDebugBlueLookAndFeel | SBRightDown | VALUE_DIFF | (X=30,Y=36,W=10,H=12) | (X=1974789,Y=570687488,W=36,H=664066)
UDebugMenu | UDebugBlueLookAndFeel | SBRightDisabled | VALUE_DIFF | (X=40,Y=36,W=10,H=12) | (X=2630149,Y=570687488,W=36,H=664066)
UDebugMenu | UDebugBlueLookAndFeel | SBBackground | VALUE_DIFF | (X=4,Y=79,W=1,H=1) | (X=270853,Y=570687488,W=79,H=74242)
UDebugMenu | UDebugBlueLookAndFeel | BevelUpTL | VALUE_DIFF | (X=4,Y=16,W=2,H=2) | (X=270853,Y=570687488,W=16,H=139778)
UDebugMenu | UDebugBlueLookAndFeel | BevelUpT | VALUE_DIFF | (X=10,Y=16,W=1,H=2) | (X=664069,Y=570687488,W=16,H=74242)
UDebugMenu | UDebugBlueLookAndFeel | BevelUpTR | VALUE_DIFF | (X=18,Y=16,W=2,H=2) | (X=1188357,Y=570687488,W=16,H=139778)
UDebugMenu | UDebugBlueLookAndFeel | BevelUpL | VALUE_DIFF | (X=4,Y=20,W=2,H=1) | (X=270853,Y=570687488,W=20,H=139778)
UDebugMenu | UDebugBlueLookAndFeel | BevelUpR | VALUE_DIFF | (X=18,Y=20,W=2,H=1) | (X=1188357,Y=570687488,W=20,H=139778)
UDebugMenu | UDebugBlueLookAndFeel | BevelUpBL | VALUE_DIFF | (X=4,Y=30,W=2,H=2) | (X=270853,Y=570687488,W=30,H=139778)
UDebugMenu | UDebugBlueLookAndFeel | BevelUpB | VALUE_DIFF | (X=10,Y=30,W=1,H=2) | (X=664069,Y=570687488,W=30,H=74242)
UDebugMenu | UDebugBlueLookAndFeel | BevelUpBR | VALUE_DIFF | (X=18,Y=30,W=2,H=2) | (X=1188357,Y=570687488,W=30,H=139778)
UDebugMenu | UDebugBlueLookAndFeel | BevelUpArea | VALUE_DIFF | (X=8,Y=20,W=1,H=1) | (X=532997,Y=570687488,W=20,H=74242)
UDebugMenu | UDebugBlueLookAndFeel | HLine | VALUE_DIFF | (X=5,Y=78,W=1,H=2) | (X=336389,Y=570687488,W=78,H=74242)
UDebugMenu | UDebugBlueLookAndFeel | TabUnselectedL | VALUE_DIFF | (X=57,Y=80,W=3,H=15) | (X=3744261,Y=570687488,W=80,H=205314)
UDebugMenu | UDebugBlueLookAndFeel | TabUnselectedM | VALUE_DIFF | (X=60,Y=80,W=1,H=15) | (X=3940869,Y=570687488,W=80,H=74242)
UDebugMenu | UDebugBlueLookAndFeel | TabUnselectedR | VALUE_DIFF | (X=109,Y=80,W=2,H=15) | (X=7152133,Y=570687488,W=80,H=139778)
UDebugMenu | UDebugVideoClient | ConfirmTextureDetailText | VALUE_DIFF | "Increasing texture detail above its default value may degrade performance on some machines.\\n\\nAre you sure you want to make this change?" | "Increasing texture detail above its default value may degrade performance on some machines.\n\nAre you sure you want to make this change?"
UTBrowser | UMenuScreenshotCW | TextColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
UTBrowser | UMenuScreenshotCW | ShadowColor | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
UTBrowser | UMenuServerSetupPage | DedicatedWarningText | VALUE_DIFF | "You have enabled Dedicated Server mode.\\n\\nIf you press START now, the server will appear as a small icon near the clock on your task bar.  You can right-click on the icon to control the server.\\n\\nRunning the game again while a Dedicated Server is already running will result in poor performance.  If you want to play and host a game at the same time then you should turn off the Dedicated Server option." | "You have enabled Dedicated Server mode.\n\nIf you press START now, the server will appear as a small icon near the clock on your task bar.  You can right-click on the icon to control the server.\n\nRunning the game again while a Dedicated Server is already running will result in poor performance.  If you want to play and host a game at the same time then you should turn off the Dedicated Server option."
UTBrowser | ngWorldSecretClient | ExplainText | VALUE_DIFF | "This server is collecting game stats.\\n\\nIf you want to be included in the stats you must enter a password.  This will protect your stats in case someone uses the same name as you.\\n\\nIf you don't want to be included then leave the password blank." | "This server is collecting game stats.\n\nIf you want to be included in the stats you must enter a password.  This will protect your stats in case someone uses the same name as you.\n\nIf you don't want to be included then leave the password blank."
UWeb | WebServer | LinkMode | NOT_IN_ORIGINAL | MODE_Text | 
UWindow | UWindowBitmap | DrawColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
UWindow | UWindowDialogControl | TextColor | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
UWindow | UWindowDynamicTextArea | TextColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (A=255)
UWindow | UWindowHTMLTextArea | TextColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (A=255)
UWindow | UWindowHTMLTextArea | BGColor | VALUE_DIFF | (R=0,G=0,B=0,A=255) | (A=255)
UWindow | UWindowHTMLTextArea | LinkColor | VALUE_DIFF | (R=255,G=0,B=0,A=255) | (R=255,A=255)
UWindow | UWindowHTMLTextArea | ALinkColor | VALUE_DIFF | (R=0,G=0,B=255,A=255) | (B=255,A=255)
UWindow | UWindowLayoutCell | HAlign | NOT_IN_ORIGINAL | HA_Center | 
UWindow | UWindowLayoutCell | VAlign | NOT_IN_ORIGINAL | VA_Middle | 
UWindow | UWindowListBox | Align | NOT_IN_ORIGINAL | TA_Left | 
UWindow | UWindowListBox | TextColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
UWindow | UWindowListControl | SelectionBkgColor | VALUE_DIFF | (R=0,G=0,B=192,A=255) | (B=192,A=255)
UWindow | UWindowListControl | SelectionColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
UWindow | UWindowWin95LookAndFeel | FrameTL | VALUE_DIFF | (X=0,Y=0,W=2,H=16) | (X=139784,Y=570884096,W=16,H=1510505216)
UWindow | UWindowWin95LookAndFeel | FrameT | VALUE_DIFF | (X=32,Y=0,W=1,H=16) | (X=2105867,Y=570949632,W=1,H=1057287)
UWindow | UWindowWin95LookAndFeel | FrameTR | VALUE_DIFF | (X=126,Y=0,W=2,H=16) | (X=8266251,Y=570949632,W=2,H=1057287)
UWindow | UWindowWin95LookAndFeel | FrameL | VALUE_DIFF | (X=0,Y=32,W=2,H=1) | (X=2105865,Y=570949632,W=2,H=74247)
UWindow | UWindowWin95LookAndFeel | FrameR | VALUE_DIFF | (X=126,Y=32,W=2,H=1) | (X=8266251,Y=571015168,W=32,H=139784)
UWindow | UWindowWin95LookAndFeel | FrameBL | VALUE_DIFF | (X=0,Y=125,W=2,H=3) | (X=8200713,Y=570949632,W=2,H=205319)
UWindow | UWindowWin95LookAndFeel | FrameB | VALUE_DIFF | (X=32,Y=125,W=1,H=3) | (X=2105867,Y=571015168,W=125,H=74248)
UWindow | UWindowWin95LookAndFeel | FrameBR | VALUE_DIFF | (X=126,Y=125,W=2,H=3) | (X=8266251,Y=571015168,W=125,H=139784)
UWindow | UWindowWin95LookAndFeel | FrameSBL | VALUE_DIFF | (X=0,Y=112,W=2,H=16) | (X=7348745,Y=570949632,W=2,H=1057287)
UWindow | UWindowWin95LookAndFeel | FrameSB | VALUE_DIFF | (X=32,Y=112,W=1,H=16) | (X=2105867,Y=571015168,W=112,H=74248)
UWindow | UWindowWin95LookAndFeel | FrameSBR | VALUE_DIFF | (X=112,Y=112,W=16,H=16) | (X=7348747,Y=571015168,W=112,H=1057288)
UWindow | UWindowWin95LookAndFeel | FrameActiveTitleColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
UWindow | UWindowWin95LookAndFeel | FrameInactiveTitleColor | VALUE_DIFF | (R=255,G=255,B=255,A=255) | (B=255,G=255,R=255,A=255)
UWindow | UWindowWin95LookAndFeel | HeadingActiveTitleColor | NOT_IN_ORIGINAL | (R=0,G=0,B=0,A=0) | 
UWindow | UWindowWin95LookAndFeel | HeadingInActiveTitleColor | NOT_IN_ORIGINAL | (R=0,G=0,B=0,A=0) | 
UWindow | UWindowWin95LookAndFeel | CloseBoxUp | VALUE_DIFF | (X=4,Y=32,W=11,H=11) | (X=270859,Y=571015168,W=32,H=729608)
UWindow | UWindowWin95LookAndFeel | CloseBoxDown | VALUE_DIFF | (X=4,Y=43,W=11,H=11) | (X=270859,Y=571015168,W=43,H=729608)
UWindow | UWindowWin95LookAndFeel | ComboBtnUp | VALUE_DIFF | (X=20,Y=60,W=12,H=12) | (X=1319435,Y=571015168,W=60,H=795144)
UWindow | UWindowWin95LookAndFeel | ComboBtnDown | VALUE_DIFF | (X=32,Y=60,W=12,H=12) | (X=2105867,Y=571015168,W=60,H=795144)
UWindow | UWindowWin95LookAndFeel | ComboBtnDisabled | VALUE_DIFF | (X=44,Y=60,W=12,H=12) | (X=2892299,Y=571015168,W=60,H=795144)
UWindow | UWindowWin95LookAndFeel | EditBoxTextColor | NOT_IN_ORIGINAL | (R=0,G=0,B=0,A=0) | 
UWindow | UWindowWin95LookAndFeel | TabSelectedL | VALUE_DIFF | (X=4,Y=80,W=3,H=17) | (X=270859,Y=571015168,W=80,H=205320)
UWindow | UWindowWin95LookAndFeel | TabSelectedM | VALUE_DIFF | (X=7,Y=80,W=1,H=17) | (X=467467,Y=571015168,W=80,H=74248)
UWindow | UWindowWin95LookAndFeel | TabSelectedR | VALUE_DIFF | (X=55,Y=80,W=2,H=17) | (X=3613195,Y=571015168,W=80,H=139784)
UWindow | UWindowWin95LookAndFeel | TabBackground | VALUE_DIFF | (X=4,Y=79,W=1,H=1) | (X=270859,Y=571015168,W=79,H=74248)
UWindow | UWindowWin95LookAndFeel | SBUpUp | VALUE_DIFF | (X=20,Y=16,W=12,H=10) | (X=1319435,Y=571015168,W=16,H=795144)
UWindow | UWindowWin95LookAndFeel | SBUpDown | VALUE_DIFF | (X=32,Y=16,W=12,H=10) | (X=2105867,Y=571015168,W=16,H=795144)
UWindow | UWindowWin95LookAndFeel | SBUpDisabled | VALUE_DIFF | (X=44,Y=16,W=12,H=10) | (X=2892299,Y=571015168,W=16,H=795144)
UWindow | UWindowWin95LookAndFeel | SBDownUp | VALUE_DIFF | (X=20,Y=26,W=12,H=10) | (X=1319435,Y=571015168,W=26,H=795144)
UWindow | UWindowWin95LookAndFeel | SBDownDown | VALUE_DIFF | (X=32,Y=26,W=12,H=10) | (X=2105867,Y=571015168,W=26,H=795144)
UWindow | UWindowWin95LookAndFeel | SBDownDisabled | VALUE_DIFF | (X=44,Y=26,W=12,H=10) | (X=2892299,Y=571015168,W=26,H=795144)
UWindow | UWindowWin95LookAndFeel | SBLeftUp | VALUE_DIFF | (X=20,Y=48,W=10,H=12) | (X=1319435,Y=571015168,W=48,H=664072)
UWindow | UWindowWin95LookAndFeel | SBLeftDown | VALUE_DIFF | (X=30,Y=48,W=10,H=12) | (X=1974795,Y=571015168,W=48,H=664072)
UWindow | UWindowWin95LookAndFeel | SBLeftDisabled | VALUE_DIFF | (X=40,Y=48,W=10,H=12) | (X=2630155,Y=571015168,W=48,H=664072)
UWindow | UWindowWin95LookAndFeel | SBRightUp | VALUE_DIFF | (X=20,Y=36,W=10,H=12) | (X=1319435,Y=571015168,W=36,H=664072)
UWindow | UWindowWin95LookAndFeel | SBRightDown | VALUE_DIFF | (X=30,Y=36,W=10,H=12) | (X=1974795,Y=571015168,W=36,H=664072)
UWindow | UWindowWin95LookAndFeel | SBRightDisabled | VALUE_DIFF | (X=40,Y=36,W=10,H=12) | (X=2630155,Y=571015168,W=36,H=664072)
UWindow | UWindowWin95LookAndFeel | SBBackground | VALUE_DIFF | (X=4,Y=79,W=1,H=1) | (X=270859,Y=571015168,W=79,H=74248)
UWindow | UWindowWin95LookAndFeel | BevelUpTL | VALUE_DIFF | (X=4,Y=16,W=2,H=2) | (X=270859,Y=571015168,W=16,H=139784)
UWindow | UWindowWin95LookAndFeel | BevelUpT | VALUE_DIFF | (X=10,Y=16,W=1,H=2) | (X=664075,Y=571015168,W=16,H=74248)
UWindow | UWindowWin95LookAndFeel | BevelUpTR | VALUE_DIFF | (X=18,Y=16,W=2,H=2) | (X=1188363,Y=571015168,W=16,H=139784)
UWindow | UWindowWin95LookAndFeel | BevelUpL | VALUE_DIFF | (X=4,Y=20,W=2,H=1) | (X=270859,Y=571015168,W=20,H=139784)
UWindow | UWindowWin95LookAndFeel | BevelUpR | VALUE_DIFF | (X=18,Y=20,W=2,H=1) | (X=1188363,Y=571015168,W=20,H=139784)
UWindow | UWindowWin95LookAndFeel | BevelUpBL | VALUE_DIFF | (X=4,Y=30,W=2,H=2) | (X=270859,Y=571015168,W=30,H=139784)
UWindow | UWindowWin95LookAndFeel | BevelUpB | VALUE_DIFF | (X=10,Y=30,W=1,H=2) | (X=664075,Y=571015168,W=30,H=74248)
UWindow | UWindowWin95LookAndFeel | BevelUpBR | VALUE_DIFF | (X=18,Y=30,W=2,H=2) | (X=1188363,Y=571015168,W=30,H=139784)
UWindow | UWindowWin95LookAndFeel | BevelUpArea | VALUE_DIFF | (X=8,Y=20,W=1,H=1) | (X=533003,Y=571015168,W=20,H=74248)
UWindow | UWindowWin95LookAndFeel | HLine | VALUE_DIFF | (X=5,Y=78,W=1,H=2) | (X=336395,Y=571015168,W=78,H=74248)
UWindow | UWindowWin95LookAndFeel | TabUnselectedL | VALUE_DIFF | (X=57,Y=80,W=3,H=15) | (X=3744267,Y=571015168,W=80,H=205320)
UWindow | UWindowWin95LookAndFeel | TabUnselectedM | VALUE_DIFF | (X=60,Y=80,W=1,H=15) | (X=3940875,Y=571015168,W=80,H=74248)
UWindow | UWindowWin95LookAndFeel | TabUnselectedR | VALUE_DIFF | (X=109,Y=80,W=2,H=15) | (X=7152139,Y=571015168,W=80,H=139784)
UWindow | WindowConsole | UWindowKey | NOT_IN_ORIGINAL | IK_Esc | 
UnrealEd | MeshEditProps | Scale | VALUE_DIFF | (X=1,Y=1,Z=1) | (X=1.000000,Y=1.000000,Z=1.000000)
UnrealEd | MeshEditProps | Rotation | NOT_IN_ORIGINAL | (Pitch=0,Yaw=0,Roll=0) | 
UnrealEd | MeshEditProps | Translation | NOT_IN_ORIGINAL | (X=0,Y=0,Z=0) | 
