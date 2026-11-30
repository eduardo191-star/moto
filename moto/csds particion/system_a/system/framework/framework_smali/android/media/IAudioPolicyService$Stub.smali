.class public abstract Landroid/media/IAudioPolicyService$Stub;
.super Landroid/os/Binder;
.source "IAudioPolicyService.java"

# interfaces
.implements Landroid/media/IAudioPolicyService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/media/IAudioPolicyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/media/IAudioPolicyService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_acquireSoundTriggerSession:I = 0x36

.field static final blacklist TRANSACTION_addDevicesRoleForCapturePreset:I = 0x5b

.field static final blacklist TRANSACTION_addSourceDefaultEffect:I = 0x24

.field static final blacklist TRANSACTION_addStreamDefaultEffect:I = 0x25

.field static final blacklist TRANSACTION_canBeSpatialized:I = 0x61

.field static final blacklist TRANSACTION_clearDevicesRoleForCapturePreset:I = 0x5d

.field static final blacklist TRANSACTION_clearDevicesRoleForStrategy:I = 0x58

.field static final blacklist TRANSACTION_clearPreferredMixerAttributes:I = 0x6a

.field static final blacklist TRANSACTION_createAudioPatch:I = 0x2f

.field static final blacklist TRANSACTION_getAudioPort:I = 0x2e

.field static final blacklist TRANSACTION_getDeviceConnectionState:I = 0x3

.field static final blacklist TRANSACTION_getDevicesForAttributes:I = 0x1a

.field static final blacklist TRANSACTION_getDevicesForRoleAndCapturePreset:I = 0x5e

.field static final blacklist TRANSACTION_getDevicesForRoleAndStrategy:I = 0x59

.field static final blacklist TRANSACTION_getDirectPlaybackSupport:I = 0x62

.field static final blacklist TRANSACTION_getDirectProfilesForAttributes:I = 0x66

.field static final blacklist TRANSACTION_getForceUse:I = 0x7

.field static final blacklist TRANSACTION_getHwOffloadFormatsSupportedForBluetoothMedia:I = 0x47

.field static final blacklist TRANSACTION_getInputForAttr:I = 0xd

.field static final blacklist TRANSACTION_getMasterMono:I = 0x43

.field static final blacklist TRANSACTION_getMaxVolumeIndexForAttributes:I = 0x17

.field static final blacklist TRANSACTION_getMinVolumeIndexForAttributes:I = 0x18

.field static final blacklist TRANSACTION_getOffloadSupport:I = 0x2a

.field static final blacklist TRANSACTION_getOutput:I = 0x8

.field static final blacklist TRANSACTION_getOutputForAttr:I = 0x9

.field static final blacklist TRANSACTION_getOutputForEffect:I = 0x1b

.field static final blacklist TRANSACTION_getPermissionController:I = 0x6b

.field static final blacklist TRANSACTION_getPhoneState:I = 0x38

.field static final blacklist TRANSACTION_getPreferredMixerAttributes:I = 0x69

.field static final blacklist TRANSACTION_getProductStrategyFromAudioAttributes:I = 0x51

.field static final blacklist TRANSACTION_getRegisteredPolicyMixes:I = 0x3a

.field static final blacklist TRANSACTION_getReportedSurroundFormats:I = 0x46

.field static final blacklist TRANSACTION_getSpatializer:I = 0x60

.field static final blacklist TRANSACTION_getStrategyForStream:I = 0x19

.field static final blacklist TRANSACTION_getStreamVolumeDB:I = 0x44

.field static final blacklist TRANSACTION_getStreamVolumeIndex:I = 0x14

.field static final blacklist TRANSACTION_getSupportedMixerAttributes:I = 0x67

.field static final blacklist TRANSACTION_getSurroundFormats:I = 0x45

.field static final blacklist TRANSACTION_getVolumeGroupFromAudioAttributes:I = 0x53

.field static final blacklist TRANSACTION_getVolumeIndexForAttributes:I = 0x16

.field static final blacklist TRANSACTION_handleDeviceConfigChange:I = 0x4

.field static final blacklist TRANSACTION_initStreamVolume:I = 0x12

.field static final blacklist TRANSACTION_isCallScreenModeSupported:I = 0x55

.field static final blacklist TRANSACTION_isDirectOutputSupported:I = 0x2b

.field static final blacklist TRANSACTION_isHapticPlaybackSupported:I = 0x4d

.field static final blacklist TRANSACTION_isHotwordStreamSupported:I = 0x4f

.field static final blacklist TRANSACTION_isSourceActive:I = 0x22

.field static final blacklist TRANSACTION_isStreamActive:I = 0x20

.field static final blacklist TRANSACTION_isStreamActiveRemotely:I = 0x21

.field static final blacklist TRANSACTION_isUltrasoundSupported:I = 0x4e

.field static final blacklist TRANSACTION_listAudioPatches:I = 0x31

.field static final blacklist TRANSACTION_listAudioPorts:I = 0x2c

.field static final blacklist TRANSACTION_listAudioProductStrategies:I = 0x50

.field static final blacklist TRANSACTION_listAudioVolumeGroups:I = 0x52

.field static final blacklist TRANSACTION_listDeclaredDevicePorts:I = 0x2d

.field static final blacklist TRANSACTION_moveEffectsToIo:I = 0x1f

.field static final blacklist TRANSACTION_onNewAudioModulesAvailable:I = 0x1

.field static final blacklist TRANSACTION_queryDefaultPreProcessing:I = 0x23

.field static final blacklist TRANSACTION_registerClient:I = 0x33

.field static final blacklist TRANSACTION_registerEffect:I = 0x1c

.field static final blacklist TRANSACTION_registerPolicyMixes:I = 0x39

.field static final blacklist TRANSACTION_registerSoundTriggerCaptureStateListener:I = 0x5f

.field static final blacklist TRANSACTION_releaseAudioPatch:I = 0x30

.field static final blacklist TRANSACTION_releaseInput:I = 0x10

.field static final blacklist TRANSACTION_releaseOutput:I = 0xc

.field static final blacklist TRANSACTION_releaseSoundTriggerSession:I = 0x37

.field static final blacklist TRANSACTION_removeDevicesRoleForCapturePreset:I = 0x5c

.field static final blacklist TRANSACTION_removeDevicesRoleForStrategy:I = 0x57

.field static final blacklist TRANSACTION_removeSourceDefaultEffect:I = 0x26

.field static final blacklist TRANSACTION_removeStreamDefaultEffect:I = 0x27

.field static final blacklist TRANSACTION_removeUidDeviceAffinities:I = 0x3d

.field static final blacklist TRANSACTION_removeUserIdDeviceAffinities:I = 0x3f

.field static final blacklist TRANSACTION_setA11yServicesUids:I = 0x4b

.field static final blacklist TRANSACTION_setActiveAssistantServicesUids:I = 0x4a

.field static final blacklist TRANSACTION_setAllowedCapturePolicy:I = 0x29

.field static final blacklist TRANSACTION_setAssistantServicesUids:I = 0x49

.field static final blacklist TRANSACTION_setAudioPortCallbacksEnabled:I = 0x34

.field static final blacklist TRANSACTION_setAudioPortConfig:I = 0x32

.field static final blacklist TRANSACTION_setAudioVolumeGroupCallbacksEnabled:I = 0x35

.field static final blacklist TRANSACTION_setCurrentImeUid:I = 0x4c

.field static final blacklist TRANSACTION_setDeviceAbsoluteVolumeEnabled:I = 0x11

.field static final blacklist TRANSACTION_setDeviceConnectionState:I = 0x2

.field static final blacklist TRANSACTION_setDevicesRoleForCapturePreset:I = 0x5a

.field static final blacklist TRANSACTION_setDevicesRoleForStrategy:I = 0x56

.field static final blacklist TRANSACTION_setEffectEnabled:I = 0x1e

.field static final blacklist TRANSACTION_setForceUse:I = 0x6

.field static final blacklist TRANSACTION_setMasterMono:I = 0x42

.field static final blacklist TRANSACTION_setPhoneState:I = 0x5

.field static final blacklist TRANSACTION_setPolicyManagerParameters:I = 0x63

.field static final blacklist TRANSACTION_setPreferredMixerAttributes:I = 0x68

.field static final blacklist TRANSACTION_setRttEnabled:I = 0x54

.field static final blacklist TRANSACTION_setStreamVolumeIndex:I = 0x13

.field static final blacklist TRANSACTION_setSupportedSystemUsages:I = 0x28

.field static final blacklist TRANSACTION_setSurroundFormatEnabled:I = 0x48

.field static final blacklist TRANSACTION_setUidDeviceAffinities:I = 0x3c

.field static final blacklist TRANSACTION_setUserIdDeviceAffinities:I = 0x3e

.field static final blacklist TRANSACTION_setVolumeIndexForAttributes:I = 0x15

.field static final blacklist TRANSACTION_startAudioSource:I = 0x40

.field static final blacklist TRANSACTION_startInput:I = 0xe

.field static final blacklist TRANSACTION_startOutput:I = 0xa

.field static final blacklist TRANSACTION_startOutputSamplerate:I = 0x64

.field static final blacklist TRANSACTION_stopAudioSource:I = 0x41

.field static final blacklist TRANSACTION_stopInput:I = 0xf

.field static final blacklist TRANSACTION_stopOutput:I = 0xb

.field static final blacklist TRANSACTION_stopOutputSamplerate:I = 0x65

.field static final blacklist TRANSACTION_unregisterEffect:I = 0x1d

.field static final blacklist TRANSACTION_updatePolicyMixes:I = 0x3b


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 540
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 541
    const-string v0, "android.media.IAudioPolicyService"

    invoke-virtual {p0, p0, v0}, Landroid/media/IAudioPolicyService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 542
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/media/IAudioPolicyService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 549
    if-nez p0, :cond_4

    .line 550
    const/4 v0, 0x0

    return-object v0

    .line 552
    :cond_4
    const-string v0, "android.media.IAudioPolicyService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 553
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/media/IAudioPolicyService;

    if-eqz v1, :cond_14

    .line 554
    move-object v1, v0

    check-cast v1, Landroid/media/IAudioPolicyService;

    return-object v1

    .line 556
    :cond_14
    new-instance v1, Landroid/media/IAudioPolicyService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/media/IAudioPolicyService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 560
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 28
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 564
    move-object/from16 v9, p0

    move/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    const-string v13, "android.media.IAudioPolicyService"

    .line 565
    .local v13, "descriptor":Ljava/lang/String;
    const/4 v14, 0x1

    if-lt v10, v14, :cond_15

    const v0, 0xffffff

    if-gt v10, v0, :cond_15

    .line 566
    invoke-virtual {v11, v13}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 568
    :cond_15
    const v0, 0x5f4e5446

    if-ne v10, v0, :cond_1e

    .line 569
    invoke-virtual {v12, v13}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 570
    return v14

    .line 572
    :cond_1e
    packed-switch v10, :pswitch_data_9d6

    .line 1775
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 1768
    :pswitch_26
    invoke-virtual/range {p0 .. p0}, Landroid/media/IAudioPolicyService$Stub;->getPermissionController()Lcom/android/media/permission/INativePermissionController;

    move-result-object v0

    .line 1769
    .local v0, "_result":Lcom/android/media/permission/INativePermissionController;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1770
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 1771
    goto/16 :goto_9d4

    .line 1756
    .end local v0    # "_result":Lcom/android/media/permission/INativePermissionController;
    :pswitch_32
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioAttributes;

    .line 1758
    .local v0, "_arg0":Landroid/media/audio/common/AudioAttributes;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1760
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1761
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1762
    invoke-virtual {v9, v0, v1, v2}, Landroid/media/IAudioPolicyService$Stub;->clearPreferredMixerAttributes(Landroid/media/audio/common/AudioAttributes;II)V

    .line 1763
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1764
    goto/16 :goto_9d4

    .line 1744
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_4d
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioAttributes;

    .line 1746
    .restart local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1747
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1748
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->getPreferredMixerAttributes(Landroid/media/audio/common/AudioAttributes;I)Landroid/media/AudioMixerAttributesInternal;

    move-result-object v2

    .line 1749
    .local v2, "_result":Landroid/media/AudioMixerAttributesInternal;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1750
    invoke-virtual {v12, v2, v14}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1751
    goto/16 :goto_9d4

    .line 1729
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v1    # "_arg1":I
    .end local v2    # "_result":Landroid/media/AudioMixerAttributesInternal;
    :pswitch_68
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioAttributes;

    .line 1731
    .restart local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1733
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1735
    .local v2, "_arg2":I
    sget-object v3, Landroid/media/AudioMixerAttributesInternal;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/AudioMixerAttributesInternal;

    .line 1736
    .local v3, "_arg3":Landroid/media/AudioMixerAttributesInternal;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1737
    invoke-virtual {v9, v0, v1, v2, v3}, Landroid/media/IAudioPolicyService$Stub;->setPreferredMixerAttributes(Landroid/media/audio/common/AudioAttributes;IILandroid/media/AudioMixerAttributesInternal;)V

    .line 1738
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1739
    goto/16 :goto_9d4

    .line 1719
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":Landroid/media/AudioMixerAttributesInternal;
    :pswitch_8b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1720
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1721
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->getSupportedMixerAttributes(I)[Landroid/media/AudioMixerAttributesInternal;

    move-result-object v1

    .line 1722
    .local v1, "_result":[Landroid/media/AudioMixerAttributesInternal;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1723
    invoke-virtual {v12, v1, v14}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 1724
    goto/16 :goto_9d4

    .line 1709
    .end local v0    # "_arg0":I
    .end local v1    # "_result":[Landroid/media/AudioMixerAttributesInternal;
    :pswitch_9e
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioAttributes;

    .line 1710
    .local v0, "_arg0":Landroid/media/audio/common/AudioAttributes;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1711
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->getDirectProfilesForAttributes(Landroid/media/audio/common/AudioAttributes;)[Landroid/media/audio/common/AudioProfile;

    move-result-object v1

    .line 1712
    .local v1, "_result":[Landroid/media/audio/common/AudioProfile;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1713
    invoke-virtual {v12, v1, v14}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 1714
    goto/16 :goto_9d4

    .line 1698
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v1    # "_result":[Landroid/media/audio/common/AudioProfile;
    :pswitch_b5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1700
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1701
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1702
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->stopOutputSamplerate(II)V

    .line 1703
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1704
    goto/16 :goto_9d4

    .line 1687
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_c8
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1689
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1690
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1691
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->startOutputSamplerate(II)V

    .line 1692
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1693
    goto/16 :goto_9d4

    .line 1672
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_db
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1674
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1676
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1678
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1679
    .local v3, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1680
    invoke-virtual {v9, v0, v1, v2, v3}, Landroid/media/IAudioPolicyService$Stub;->setPolicyManagerParameters(IIII)V

    .line 1681
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1682
    goto/16 :goto_9d4

    .line 1660
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":I
    :pswitch_f6
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioAttributes;

    .line 1662
    .local v0, "_arg0":Landroid/media/audio/common/AudioAttributes;
    sget-object v1, Landroid/media/audio/common/AudioConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/audio/common/AudioConfig;

    .line 1663
    .local v1, "_arg1":Landroid/media/audio/common/AudioConfig;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1664
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->getDirectPlaybackSupport(Landroid/media/audio/common/AudioAttributes;Landroid/media/audio/common/AudioConfig;)I

    move-result v2

    .line 1665
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1666
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1667
    goto/16 :goto_9d4

    .line 1646
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v1    # "_arg1":Landroid/media/audio/common/AudioConfig;
    .end local v2    # "_result":I
    :pswitch_115
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioAttributes;

    .line 1648
    .restart local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    sget-object v1, Landroid/media/audio/common/AudioConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/audio/common/AudioConfig;

    .line 1650
    .restart local v1    # "_arg1":Landroid/media/audio/common/AudioConfig;
    sget-object v2, Landroid/media/audio/common/AudioDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/media/audio/common/AudioDevice;

    .line 1651
    .local v2, "_arg2":[Landroid/media/audio/common/AudioDevice;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1652
    invoke-virtual {v9, v0, v1, v2}, Landroid/media/IAudioPolicyService$Stub;->canBeSpatialized(Landroid/media/audio/common/AudioAttributes;Landroid/media/audio/common/AudioConfig;[Landroid/media/audio/common/AudioDevice;)Z

    move-result v3

    .line 1653
    .local v3, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1654
    invoke-virtual {v12, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1655
    goto/16 :goto_9d4

    .line 1636
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v1    # "_arg1":Landroid/media/audio/common/AudioConfig;
    .end local v2    # "_arg2":[Landroid/media/audio/common/AudioDevice;
    .end local v3    # "_result":Z
    :pswitch_13c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/media/INativeSpatializerCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/media/INativeSpatializerCallback;

    move-result-object v0

    .line 1637
    .local v0, "_arg0":Landroid/media/INativeSpatializerCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1638
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->getSpatializer(Landroid/media/INativeSpatializerCallback;)Landroid/media/GetSpatializerResponse;

    move-result-object v1

    .line 1639
    .local v1, "_result":Landroid/media/GetSpatializerResponse;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1640
    invoke-virtual {v12, v1, v14}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1641
    goto/16 :goto_9d4

    .line 1626
    .end local v0    # "_arg0":Landroid/media/INativeSpatializerCallback;
    .end local v1    # "_result":Landroid/media/GetSpatializerResponse;
    :pswitch_153
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/media/ICaptureStateListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/media/ICaptureStateListener;

    move-result-object v0

    .line 1627
    .local v0, "_arg0":Landroid/media/ICaptureStateListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1628
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->registerSoundTriggerCaptureStateListener(Landroid/media/ICaptureStateListener;)Z

    move-result v1

    .line 1629
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1630
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1631
    goto/16 :goto_9d4

    .line 1614
    .end local v0    # "_arg0":Landroid/media/ICaptureStateListener;
    .end local v1    # "_result":Z
    :pswitch_16a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1616
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1617
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1618
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->getDevicesForRoleAndCapturePreset(II)[Landroid/media/audio/common/AudioDevice;

    move-result-object v2

    .line 1619
    .local v2, "_result":[Landroid/media/audio/common/AudioDevice;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1620
    invoke-virtual {v12, v2, v14}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 1621
    goto/16 :goto_9d4

    .line 1603
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":[Landroid/media/audio/common/AudioDevice;
    :pswitch_181
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1605
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1606
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1607
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->clearDevicesRoleForCapturePreset(II)V

    .line 1608
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1609
    goto/16 :goto_9d4

    .line 1590
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_194
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1592
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1594
    .restart local v1    # "_arg1":I
    sget-object v2, Landroid/media/audio/common/AudioDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/media/audio/common/AudioDevice;

    .line 1595
    .local v2, "_arg2":[Landroid/media/audio/common/AudioDevice;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1596
    invoke-virtual {v9, v0, v1, v2}, Landroid/media/IAudioPolicyService$Stub;->removeDevicesRoleForCapturePreset(II[Landroid/media/audio/common/AudioDevice;)V

    .line 1597
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1598
    goto/16 :goto_9d4

    .line 1577
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":[Landroid/media/audio/common/AudioDevice;
    :pswitch_1af
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1579
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1581
    .restart local v1    # "_arg1":I
    sget-object v2, Landroid/media/audio/common/AudioDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/media/audio/common/AudioDevice;

    .line 1582
    .restart local v2    # "_arg2":[Landroid/media/audio/common/AudioDevice;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1583
    invoke-virtual {v9, v0, v1, v2}, Landroid/media/IAudioPolicyService$Stub;->addDevicesRoleForCapturePreset(II[Landroid/media/audio/common/AudioDevice;)V

    .line 1584
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1585
    goto/16 :goto_9d4

    .line 1564
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":[Landroid/media/audio/common/AudioDevice;
    :pswitch_1ca
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1566
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1568
    .restart local v1    # "_arg1":I
    sget-object v2, Landroid/media/audio/common/AudioDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/media/audio/common/AudioDevice;

    .line 1569
    .restart local v2    # "_arg2":[Landroid/media/audio/common/AudioDevice;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1570
    invoke-virtual {v9, v0, v1, v2}, Landroid/media/IAudioPolicyService$Stub;->setDevicesRoleForCapturePreset(II[Landroid/media/audio/common/AudioDevice;)V

    .line 1571
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1572
    goto/16 :goto_9d4

    .line 1552
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":[Landroid/media/audio/common/AudioDevice;
    :pswitch_1e5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1554
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1555
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1556
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->getDevicesForRoleAndStrategy(II)[Landroid/media/audio/common/AudioDevice;

    move-result-object v2

    .line 1557
    .local v2, "_result":[Landroid/media/audio/common/AudioDevice;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1558
    invoke-virtual {v12, v2, v14}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 1559
    goto/16 :goto_9d4

    .line 1541
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":[Landroid/media/audio/common/AudioDevice;
    :pswitch_1fc
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1543
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1544
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1545
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->clearDevicesRoleForStrategy(II)V

    .line 1546
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1547
    goto/16 :goto_9d4

    .line 1528
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_20f
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1530
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1532
    .restart local v1    # "_arg1":I
    sget-object v2, Landroid/media/audio/common/AudioDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/media/audio/common/AudioDevice;

    .line 1533
    .local v2, "_arg2":[Landroid/media/audio/common/AudioDevice;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1534
    invoke-virtual {v9, v0, v1, v2}, Landroid/media/IAudioPolicyService$Stub;->removeDevicesRoleForStrategy(II[Landroid/media/audio/common/AudioDevice;)V

    .line 1535
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1536
    goto/16 :goto_9d4

    .line 1515
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":[Landroid/media/audio/common/AudioDevice;
    :pswitch_22a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1517
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1519
    .restart local v1    # "_arg1":I
    sget-object v2, Landroid/media/audio/common/AudioDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/media/audio/common/AudioDevice;

    .line 1520
    .restart local v2    # "_arg2":[Landroid/media/audio/common/AudioDevice;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1521
    invoke-virtual {v9, v0, v1, v2}, Landroid/media/IAudioPolicyService$Stub;->setDevicesRoleForStrategy(II[Landroid/media/audio/common/AudioDevice;)V

    .line 1522
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1523
    goto/16 :goto_9d4

    .line 1507
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":[Landroid/media/audio/common/AudioDevice;
    :pswitch_245
    invoke-virtual/range {p0 .. p0}, Landroid/media/IAudioPolicyService$Stub;->isCallScreenModeSupported()Z

    move-result v0

    .line 1508
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1509
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1510
    goto/16 :goto_9d4

    .line 1499
    .end local v0    # "_result":Z
    :pswitch_251
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 1500
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1501
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->setRttEnabled(Z)V

    .line 1502
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1503
    goto/16 :goto_9d4

    .line 1487
    .end local v0    # "_arg0":Z
    :pswitch_260
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioAttributes;

    .line 1489
    .local v0, "_arg0":Landroid/media/audio/common/AudioAttributes;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 1490
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1491
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->getVolumeGroupFromAudioAttributes(Landroid/media/audio/common/AudioAttributes;Z)I

    move-result v2

    .line 1492
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1493
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1494
    goto/16 :goto_9d4

    .line 1479
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v1    # "_arg1":Z
    .end local v2    # "_result":I
    :pswitch_27b
    invoke-virtual/range {p0 .. p0}, Landroid/media/IAudioPolicyService$Stub;->listAudioVolumeGroups()[Landroid/media/AudioVolumeGroup;

    move-result-object v0

    .line 1480
    .local v0, "_result":[Landroid/media/AudioVolumeGroup;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1481
    invoke-virtual {v12, v0, v14}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 1482
    goto/16 :goto_9d4

    .line 1468
    .end local v0    # "_result":[Landroid/media/AudioVolumeGroup;
    :pswitch_287
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioAttributes;

    .line 1470
    .local v0, "_arg0":Landroid/media/audio/common/AudioAttributes;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 1471
    .restart local v1    # "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1472
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->getProductStrategyFromAudioAttributes(Landroid/media/audio/common/AudioAttributes;Z)I

    move-result v2

    .line 1473
    .restart local v2    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1474
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1475
    goto/16 :goto_9d4

    .line 1460
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v1    # "_arg1":Z
    .end local v2    # "_result":I
    :pswitch_2a2
    invoke-virtual/range {p0 .. p0}, Landroid/media/IAudioPolicyService$Stub;->listAudioProductStrategies()[Landroid/media/AudioProductStrategy;

    move-result-object v0

    .line 1461
    .local v0, "_result":[Landroid/media/AudioProductStrategy;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1462
    invoke-virtual {v12, v0, v14}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 1463
    goto/16 :goto_9d4

    .line 1451
    .end local v0    # "_result":[Landroid/media/AudioProductStrategy;
    :pswitch_2ae
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 1452
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1453
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->isHotwordStreamSupported(Z)Z

    move-result v1

    .line 1454
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1455
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1456
    goto/16 :goto_9d4

    .line 1443
    .end local v0    # "_arg0":Z
    .end local v1    # "_result":Z
    :pswitch_2c1
    invoke-virtual/range {p0 .. p0}, Landroid/media/IAudioPolicyService$Stub;->isUltrasoundSupported()Z

    move-result v0

    .line 1444
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1445
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1446
    goto/16 :goto_9d4

    .line 1436
    .end local v0    # "_result":Z
    :pswitch_2cd
    invoke-virtual/range {p0 .. p0}, Landroid/media/IAudioPolicyService$Stub;->isHapticPlaybackSupported()Z

    move-result v0

    .line 1437
    .restart local v0    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1438
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1439
    goto/16 :goto_9d4

    .line 1428
    .end local v0    # "_result":Z
    :pswitch_2d9
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1429
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1430
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->setCurrentImeUid(I)V

    .line 1431
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1432
    goto/16 :goto_9d4

    .line 1419
    .end local v0    # "_arg0":I
    :pswitch_2e8
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    .line 1420
    .local v0, "_arg0":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1421
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->setA11yServicesUids([I)V

    .line 1422
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1423
    goto/16 :goto_9d4

    .line 1410
    .end local v0    # "_arg0":[I
    :pswitch_2f7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    .line 1411
    .restart local v0    # "_arg0":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1412
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->setActiveAssistantServicesUids([I)V

    .line 1413
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1414
    goto/16 :goto_9d4

    .line 1401
    .end local v0    # "_arg0":[I
    :pswitch_306
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    .line 1402
    .restart local v0    # "_arg0":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1403
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->setAssistantServicesUids([I)V

    .line 1404
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1405
    goto/16 :goto_9d4

    .line 1390
    .end local v0    # "_arg0":[I
    :pswitch_315
    sget-object v0, Landroid/media/audio/common/AudioFormatDescription;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioFormatDescription;

    .line 1392
    .local v0, "_arg0":Landroid/media/audio/common/AudioFormatDescription;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 1393
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1394
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->setSurroundFormatEnabled(Landroid/media/audio/common/AudioFormatDescription;Z)V

    .line 1395
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1396
    goto/16 :goto_9d4

    .line 1380
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioFormatDescription;
    .end local v1    # "_arg1":Z
    :pswitch_32c
    sget-object v0, Landroid/media/audio/common/AudioDeviceDescription;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioDeviceDescription;

    .line 1381
    .local v0, "_arg0":Landroid/media/audio/common/AudioDeviceDescription;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1382
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->getHwOffloadFormatsSupportedForBluetoothMedia(Landroid/media/audio/common/AudioDeviceDescription;)[Landroid/media/audio/common/AudioFormatDescription;

    move-result-object v1

    .line 1383
    .local v1, "_result":[Landroid/media/audio/common/AudioFormatDescription;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1384
    invoke-virtual {v12, v1, v14}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 1385
    goto/16 :goto_9d4

    .line 1362
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioDeviceDescription;
    .end local v1    # "_result":[Landroid/media/audio/common/AudioFormatDescription;
    :pswitch_343
    sget-object v0, Landroid/media/audio/common/Int;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/Int;

    .line 1364
    .local v0, "_arg0":Landroid/media/audio/common/Int;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1365
    .local v1, "_arg1_length":I
    if-gez v1, :cond_353

    .line 1366
    const/4 v2, 0x0

    .local v2, "_arg1":[Landroid/media/audio/common/AudioFormatDescription;
    goto :goto_355

    .line 1368
    .end local v2    # "_arg1":[Landroid/media/audio/common/AudioFormatDescription;
    :cond_353
    new-array v2, v1, [Landroid/media/audio/common/AudioFormatDescription;

    .line 1370
    .restart local v2    # "_arg1":[Landroid/media/audio/common/AudioFormatDescription;
    :goto_355
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1371
    invoke-virtual {v9, v0, v2}, Landroid/media/IAudioPolicyService$Stub;->getReportedSurroundFormats(Landroid/media/audio/common/Int;[Landroid/media/audio/common/AudioFormatDescription;)V

    .line 1372
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1373
    invoke-virtual {v12, v0, v14}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1374
    invoke-virtual {v12, v2, v14}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 1375
    goto/16 :goto_9d4

    .line 1336
    .end local v0    # "_arg0":Landroid/media/audio/common/Int;
    .end local v1    # "_arg1_length":I
    .end local v2    # "_arg1":[Landroid/media/audio/common/AudioFormatDescription;
    :pswitch_366
    sget-object v0, Landroid/media/audio/common/Int;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/Int;

    .line 1338
    .restart local v0    # "_arg0":Landroid/media/audio/common/Int;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1339
    .restart local v1    # "_arg1_length":I
    if-gez v1, :cond_376

    .line 1340
    const/4 v2, 0x0

    .restart local v2    # "_arg1":[Landroid/media/audio/common/AudioFormatDescription;
    goto :goto_378

    .line 1342
    .end local v2    # "_arg1":[Landroid/media/audio/common/AudioFormatDescription;
    :cond_376
    new-array v2, v1, [Landroid/media/audio/common/AudioFormatDescription;

    .line 1345
    .restart local v2    # "_arg1":[Landroid/media/audio/common/AudioFormatDescription;
    :goto_378
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1346
    .local v3, "_arg2_length":I
    if-gez v3, :cond_380

    .line 1347
    const/4 v4, 0x0

    .local v4, "_arg2":[Z
    goto :goto_382

    .line 1349
    .end local v4    # "_arg2":[Z
    :cond_380
    new-array v4, v3, [Z

    .line 1351
    .restart local v4    # "_arg2":[Z
    :goto_382
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1352
    invoke-virtual {v9, v0, v2, v4}, Landroid/media/IAudioPolicyService$Stub;->getSurroundFormats(Landroid/media/audio/common/Int;[Landroid/media/audio/common/AudioFormatDescription;[Z)V

    .line 1353
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1354
    invoke-virtual {v12, v0, v14}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1355
    invoke-virtual {v12, v2, v14}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 1356
    invoke-virtual {v12, v4}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    .line 1357
    goto/16 :goto_9d4

    .line 1322
    .end local v0    # "_arg0":Landroid/media/audio/common/Int;
    .end local v1    # "_arg1_length":I
    .end local v2    # "_arg1":[Landroid/media/audio/common/AudioFormatDescription;
    .end local v3    # "_arg2_length":I
    .end local v4    # "_arg2":[Z
    :pswitch_396
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1324
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1326
    .local v1, "_arg1":I
    sget-object v2, Landroid/media/audio/common/AudioDeviceDescription;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/audio/common/AudioDeviceDescription;

    .line 1327
    .local v2, "_arg2":Landroid/media/audio/common/AudioDeviceDescription;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1328
    invoke-virtual {v9, v0, v1, v2}, Landroid/media/IAudioPolicyService$Stub;->getStreamVolumeDB(IILandroid/media/audio/common/AudioDeviceDescription;)F

    move-result v3

    .line 1329
    .local v3, "_result":F
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1330
    invoke-virtual {v12, v3}, Landroid/os/Parcel;->writeFloat(F)V

    .line 1331
    goto/16 :goto_9d4

    .line 1314
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":Landroid/media/audio/common/AudioDeviceDescription;
    .end local v3    # "_result":F
    :pswitch_3b5
    invoke-virtual/range {p0 .. p0}, Landroid/media/IAudioPolicyService$Stub;->getMasterMono()Z

    move-result v0

    .line 1315
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1316
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1317
    goto/16 :goto_9d4

    .line 1306
    .end local v0    # "_result":Z
    :pswitch_3c1
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 1307
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1308
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->setMasterMono(Z)V

    .line 1309
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1310
    goto/16 :goto_9d4

    .line 1297
    .end local v0    # "_arg0":Z
    :pswitch_3d0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1298
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1299
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->stopAudioSource(I)V

    .line 1300
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1301
    goto/16 :goto_9d4

    .line 1285
    .end local v0    # "_arg0":I
    :pswitch_3df
    sget-object v0, Landroid/media/AudioPortConfigFw;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioPortConfigFw;

    .line 1287
    .local v0, "_arg0":Landroid/media/AudioPortConfigFw;
    sget-object v1, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/audio/common/AudioAttributes;

    .line 1288
    .local v1, "_arg1":Landroid/media/audio/common/AudioAttributes;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1289
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->startAudioSource(Landroid/media/AudioPortConfigFw;Landroid/media/audio/common/AudioAttributes;)I

    move-result v2

    .line 1290
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1291
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1292
    goto/16 :goto_9d4

    .line 1276
    .end local v0    # "_arg0":Landroid/media/AudioPortConfigFw;
    .end local v1    # "_arg1":Landroid/media/audio/common/AudioAttributes;
    .end local v2    # "_result":I
    :pswitch_3fe
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1277
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1278
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->removeUserIdDeviceAffinities(I)V

    .line 1279
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1280
    goto/16 :goto_9d4

    .line 1265
    .end local v0    # "_arg0":I
    :pswitch_40d
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1267
    .restart local v0    # "_arg0":I
    sget-object v1, Landroid/media/audio/common/AudioDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/media/audio/common/AudioDevice;

    .line 1268
    .local v1, "_arg1":[Landroid/media/audio/common/AudioDevice;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1269
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->setUserIdDeviceAffinities(I[Landroid/media/audio/common/AudioDevice;)V

    .line 1270
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1271
    goto/16 :goto_9d4

    .line 1256
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[Landroid/media/audio/common/AudioDevice;
    :pswitch_424
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1257
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1258
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->removeUidDeviceAffinities(I)V

    .line 1259
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1260
    goto/16 :goto_9d4

    .line 1245
    .end local v0    # "_arg0":I
    :pswitch_433
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1247
    .restart local v0    # "_arg0":I
    sget-object v1, Landroid/media/audio/common/AudioDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/media/audio/common/AudioDevice;

    .line 1248
    .restart local v1    # "_arg1":[Landroid/media/audio/common/AudioDevice;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1249
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->setUidDeviceAffinities(I[Landroid/media/audio/common/AudioDevice;)V

    .line 1250
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1251
    goto/16 :goto_9d4

    .line 1236
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[Landroid/media/audio/common/AudioDevice;
    :pswitch_44a
    sget-object v0, Landroid/media/AudioMixUpdate;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/media/AudioMixUpdate;

    .line 1237
    .local v0, "_arg0":[Landroid/media/AudioMixUpdate;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1238
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->updatePolicyMixes([Landroid/media/AudioMixUpdate;)V

    .line 1239
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1240
    goto/16 :goto_9d4

    .line 1228
    .end local v0    # "_arg0":[Landroid/media/AudioMixUpdate;
    :pswitch_45d
    invoke-virtual/range {p0 .. p0}, Landroid/media/IAudioPolicyService$Stub;->getRegisteredPolicyMixes()Ljava/util/List;

    move-result-object v0

    .line 1229
    .local v0, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioMix;>;"
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1230
    invoke-virtual {v12, v0, v14}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    .line 1231
    goto/16 :goto_9d4

    .line 1218
    .end local v0    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioMix;>;"
    :pswitch_469
    sget-object v0, Landroid/media/AudioMix;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/media/AudioMix;

    .line 1220
    .local v0, "_arg0":[Landroid/media/AudioMix;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 1221
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1222
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->registerPolicyMixes([Landroid/media/AudioMix;Z)V

    .line 1223
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1224
    goto/16 :goto_9d4

    .line 1210
    .end local v0    # "_arg0":[Landroid/media/AudioMix;
    .end local v1    # "_arg1":Z
    :pswitch_480
    invoke-virtual/range {p0 .. p0}, Landroid/media/IAudioPolicyService$Stub;->getPhoneState()I

    move-result v0

    .line 1211
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1212
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1213
    goto/16 :goto_9d4

    .line 1202
    .end local v0    # "_result":I
    :pswitch_48c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1203
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1204
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->releaseSoundTriggerSession(I)V

    .line 1205
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1206
    goto/16 :goto_9d4

    .line 1194
    .end local v0    # "_arg0":I
    :pswitch_49b
    invoke-virtual/range {p0 .. p0}, Landroid/media/IAudioPolicyService$Stub;->acquireSoundTriggerSession()Landroid/media/SoundTriggerSession;

    move-result-object v0

    .line 1195
    .local v0, "_result":Landroid/media/SoundTriggerSession;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1196
    invoke-virtual {v12, v0, v14}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1197
    goto/16 :goto_9d4

    .line 1186
    .end local v0    # "_result":Landroid/media/SoundTriggerSession;
    :pswitch_4a7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 1187
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1188
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->setAudioVolumeGroupCallbacksEnabled(Z)V

    .line 1189
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1190
    goto/16 :goto_9d4

    .line 1177
    .end local v0    # "_arg0":Z
    :pswitch_4b6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 1178
    .restart local v0    # "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1179
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->setAudioPortCallbacksEnabled(Z)V

    .line 1180
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1181
    goto/16 :goto_9d4

    .line 1168
    .end local v0    # "_arg0":Z
    :pswitch_4c5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/media/IAudioPolicyServiceClient$Stub;->asInterface(Landroid/os/IBinder;)Landroid/media/IAudioPolicyServiceClient;

    move-result-object v0

    .line 1169
    .local v0, "_arg0":Landroid/media/IAudioPolicyServiceClient;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1170
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->registerClient(Landroid/media/IAudioPolicyServiceClient;)V

    .line 1171
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1172
    goto/16 :goto_9d4

    .line 1159
    .end local v0    # "_arg0":Landroid/media/IAudioPolicyServiceClient;
    :pswitch_4d8
    sget-object v0, Landroid/media/AudioPortConfigFw;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioPortConfigFw;

    .line 1160
    .local v0, "_arg0":Landroid/media/AudioPortConfigFw;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1161
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->setAudioPortConfig(Landroid/media/AudioPortConfigFw;)V

    .line 1162
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1163
    goto/16 :goto_9d4

    .line 1140
    .end local v0    # "_arg0":Landroid/media/AudioPortConfigFw;
    :pswitch_4eb
    sget-object v0, Landroid/media/audio/common/Int;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/Int;

    .line 1142
    .local v0, "_arg0":Landroid/media/audio/common/Int;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1143
    .local v1, "_arg1_length":I
    if-gez v1, :cond_4fb

    .line 1144
    const/4 v2, 0x0

    .local v2, "_arg1":[Landroid/media/AudioPatchFw;
    goto :goto_4fd

    .line 1146
    .end local v2    # "_arg1":[Landroid/media/AudioPatchFw;
    :cond_4fb
    new-array v2, v1, [Landroid/media/AudioPatchFw;

    .line 1148
    .restart local v2    # "_arg1":[Landroid/media/AudioPatchFw;
    :goto_4fd
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1149
    invoke-virtual {v9, v0, v2}, Landroid/media/IAudioPolicyService$Stub;->listAudioPatches(Landroid/media/audio/common/Int;[Landroid/media/AudioPatchFw;)I

    move-result v3

    .line 1150
    .local v3, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1151
    invoke-virtual {v12, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 1152
    invoke-virtual {v12, v0, v14}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1153
    invoke-virtual {v12, v2, v14}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 1154
    goto/16 :goto_9d4

    .line 1131
    .end local v0    # "_arg0":Landroid/media/audio/common/Int;
    .end local v1    # "_arg1_length":I
    .end local v2    # "_arg1":[Landroid/media/AudioPatchFw;
    .end local v3    # "_result":I
    :pswitch_512
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1132
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1133
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->releaseAudioPatch(I)V

    .line 1134
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1135
    goto/16 :goto_9d4

    .line 1119
    .end local v0    # "_arg0":I
    :pswitch_521
    sget-object v0, Landroid/media/AudioPatchFw;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioPatchFw;

    .line 1121
    .local v0, "_arg0":Landroid/media/AudioPatchFw;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1122
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1123
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->createAudioPatch(Landroid/media/AudioPatchFw;I)I

    move-result v2

    .line 1124
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1125
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1126
    goto/16 :goto_9d4

    .line 1109
    .end local v0    # "_arg0":Landroid/media/AudioPatchFw;
    .end local v1    # "_arg1":I
    .end local v2    # "_result":I
    :pswitch_53c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1110
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1111
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->getAudioPort(I)Landroid/media/AudioPortFw;

    move-result-object v1

    .line 1112
    .local v1, "_result":Landroid/media/AudioPortFw;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1113
    invoke-virtual {v12, v1, v14}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1114
    goto/16 :goto_9d4

    .line 1099
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Landroid/media/AudioPortFw;
    :pswitch_54f
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1100
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1101
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->listDeclaredDevicePorts(I)[Landroid/media/AudioPortFw;

    move-result-object v1

    .line 1102
    .local v1, "_result":[Landroid/media/AudioPortFw;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1103
    invoke-virtual {v12, v1, v14}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 1104
    goto/16 :goto_9d4

    .line 1076
    .end local v0    # "_arg0":I
    .end local v1    # "_result":[Landroid/media/AudioPortFw;
    :pswitch_562
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1078
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1080
    .local v1, "_arg1":I
    sget-object v2, Landroid/media/audio/common/Int;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/audio/common/Int;

    .line 1082
    .local v2, "_arg2":Landroid/media/audio/common/Int;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 1083
    .local v3, "_arg3_length":I
    if-gez v3, :cond_57a

    .line 1084
    const/4 v4, 0x0

    .local v4, "_arg3":[Landroid/media/AudioPortFw;
    goto :goto_57c

    .line 1086
    .end local v4    # "_arg3":[Landroid/media/AudioPortFw;
    :cond_57a
    new-array v4, v3, [Landroid/media/AudioPortFw;

    .line 1088
    .restart local v4    # "_arg3":[Landroid/media/AudioPortFw;
    :goto_57c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1089
    invoke-virtual {v9, v0, v1, v2, v4}, Landroid/media/IAudioPolicyService$Stub;->listAudioPorts(IILandroid/media/audio/common/Int;[Landroid/media/AudioPortFw;)I

    move-result v5

    .line 1090
    .local v5, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1091
    invoke-virtual {v12, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 1092
    invoke-virtual {v12, v2, v14}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1093
    invoke-virtual {v12, v4, v14}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 1094
    goto/16 :goto_9d4

    .line 1064
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":Landroid/media/audio/common/Int;
    .end local v3    # "_arg3_length":I
    .end local v4    # "_arg3":[Landroid/media/AudioPortFw;
    .end local v5    # "_result":I
    :pswitch_591
    sget-object v0, Landroid/media/audio/common/AudioConfigBase;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioConfigBase;

    .line 1066
    .local v0, "_arg0":Landroid/media/audio/common/AudioConfigBase;
    sget-object v1, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/audio/common/AudioAttributes;

    .line 1067
    .local v1, "_arg1":Landroid/media/audio/common/AudioAttributes;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1068
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->isDirectOutputSupported(Landroid/media/audio/common/AudioConfigBase;Landroid/media/audio/common/AudioAttributes;)Z

    move-result v2

    .line 1069
    .local v2, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1070
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1071
    goto/16 :goto_9d4

    .line 1054
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioConfigBase;
    .end local v1    # "_arg1":Landroid/media/audio/common/AudioAttributes;
    .end local v2    # "_result":Z
    :pswitch_5b0
    sget-object v0, Landroid/media/audio/common/AudioOffloadInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioOffloadInfo;

    .line 1055
    .local v0, "_arg0":Landroid/media/audio/common/AudioOffloadInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1056
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->getOffloadSupport(Landroid/media/audio/common/AudioOffloadInfo;)I

    move-result v1

    .line 1057
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1058
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1059
    goto/16 :goto_9d4

    .line 1043
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioOffloadInfo;
    .end local v1    # "_result":I
    :pswitch_5c7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1045
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1046
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1047
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->setAllowedCapturePolicy(II)V

    .line 1048
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1049
    goto/16 :goto_9d4

    .line 1034
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_5da
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    .line 1035
    .local v0, "_arg0":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1036
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->setSupportedSystemUsages([I)V

    .line 1037
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1038
    goto/16 :goto_9d4

    .line 1025
    .end local v0    # "_arg0":[I
    :pswitch_5e9
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1026
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1027
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->removeStreamDefaultEffect(I)V

    .line 1028
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1029
    goto/16 :goto_9d4

    .line 1016
    .end local v0    # "_arg0":I
    :pswitch_5f8
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1017
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1018
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->removeSourceDefaultEffect(I)V

    .line 1019
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1020
    goto/16 :goto_9d4

    .line 998
    .end local v0    # "_arg0":I
    :pswitch_607
    sget-object v0, Landroid/media/audio/common/AudioUuid;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/media/audio/common/AudioUuid;

    .line 1000
    .local v6, "_arg0":Landroid/media/audio/common/AudioUuid;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 1002
    .local v7, "_arg1":Ljava/lang/String;
    sget-object v0, Landroid/media/audio/common/AudioUuid;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/media/audio/common/AudioUuid;

    .line 1004
    .local v8, "_arg2":Landroid/media/audio/common/AudioUuid;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 1006
    .local v15, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 1007
    .local v16, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1008
    move-object/from16 v0, p0

    move-object v1, v6

    move-object v2, v7

    move-object v3, v8

    move v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Landroid/media/IAudioPolicyService$Stub;->addStreamDefaultEffect(Landroid/media/audio/common/AudioUuid;Ljava/lang/String;Landroid/media/audio/common/AudioUuid;II)I

    move-result v0

    .line 1009
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1010
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1011
    goto/16 :goto_9d4

    .line 980
    .end local v0    # "_result":I
    .end local v6    # "_arg0":Landroid/media/audio/common/AudioUuid;
    .end local v7    # "_arg1":Ljava/lang/String;
    .end local v8    # "_arg2":Landroid/media/audio/common/AudioUuid;
    .end local v15    # "_arg3":I
    .end local v16    # "_arg4":I
    :pswitch_63c
    sget-object v0, Landroid/media/audio/common/AudioUuid;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/media/audio/common/AudioUuid;

    .line 982
    .restart local v6    # "_arg0":Landroid/media/audio/common/AudioUuid;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 984
    .restart local v7    # "_arg1":Ljava/lang/String;
    sget-object v0, Landroid/media/audio/common/AudioUuid;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/media/audio/common/AudioUuid;

    .line 986
    .restart local v8    # "_arg2":Landroid/media/audio/common/AudioUuid;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 988
    .restart local v15    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 989
    .restart local v16    # "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 990
    move-object/from16 v0, p0

    move-object v1, v6

    move-object v2, v7

    move-object v3, v8

    move v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Landroid/media/IAudioPolicyService$Stub;->addSourceDefaultEffect(Landroid/media/audio/common/AudioUuid;Ljava/lang/String;Landroid/media/audio/common/AudioUuid;II)I

    move-result v0

    .line 991
    .restart local v0    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 992
    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 993
    goto/16 :goto_9d4

    .line 967
    .end local v0    # "_result":I
    .end local v6    # "_arg0":Landroid/media/audio/common/AudioUuid;
    .end local v7    # "_arg1":Ljava/lang/String;
    .end local v8    # "_arg2":Landroid/media/audio/common/AudioUuid;
    .end local v15    # "_arg3":I
    .end local v16    # "_arg4":I
    :pswitch_671
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 969
    .local v0, "_arg0":I
    sget-object v1, Landroid/media/audio/common/Int;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/audio/common/Int;

    .line 970
    .local v1, "_arg1":Landroid/media/audio/common/Int;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 971
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->queryDefaultPreProcessing(ILandroid/media/audio/common/Int;)[Landroid/media/EffectDescriptor;

    move-result-object v2

    .line 972
    .local v2, "_result":[Landroid/media/EffectDescriptor;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 973
    invoke-virtual {v12, v2, v14}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 974
    invoke-virtual {v12, v1, v14}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 975
    goto/16 :goto_9d4

    .line 957
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/media/audio/common/Int;
    .end local v2    # "_result":[Landroid/media/EffectDescriptor;
    :pswitch_68f
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 958
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 959
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->isSourceActive(I)Z

    move-result v1

    .line 960
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 961
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 962
    goto/16 :goto_9d4

    .line 945
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_6a2
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 947
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 948
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 949
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->isStreamActiveRemotely(II)Z

    move-result v2

    .line 950
    .local v2, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 951
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 952
    goto/16 :goto_9d4

    .line 933
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":Z
    :pswitch_6b9
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 935
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 936
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 937
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->isStreamActive(II)Z

    move-result v2

    .line 938
    .restart local v2    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 939
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 940
    goto/16 :goto_9d4

    .line 922
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":Z
    :pswitch_6d0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    .line 924
    .local v0, "_arg0":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 925
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 926
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->moveEffectsToIo([II)V

    .line 927
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 928
    goto/16 :goto_9d4

    .line 911
    .end local v0    # "_arg0":[I
    .end local v1    # "_arg1":I
    :pswitch_6e3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 913
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 914
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 915
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->setEffectEnabled(IZ)V

    .line 916
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 917
    goto/16 :goto_9d4

    .line 902
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Z
    :pswitch_6f6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 903
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 904
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->unregisterEffect(I)V

    .line 905
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 906
    goto/16 :goto_9d4

    .line 885
    .end local v0    # "_arg0":I
    :pswitch_705
    sget-object v0, Landroid/media/EffectDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/media/EffectDescriptor;

    .line 887
    .local v6, "_arg0":Landroid/media/EffectDescriptor;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 889
    .local v7, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 891
    .local v8, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 893
    .restart local v15    # "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 894
    .restart local v16    # "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 895
    move-object/from16 v0, p0

    move-object v1, v6

    move v2, v7

    move v3, v8

    move v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Landroid/media/IAudioPolicyService$Stub;->registerEffect(Landroid/media/EffectDescriptor;IIII)V

    .line 896
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 897
    goto/16 :goto_9d4

    .line 875
    .end local v6    # "_arg0":Landroid/media/EffectDescriptor;
    .end local v7    # "_arg1":I
    .end local v8    # "_arg2":I
    .end local v15    # "_arg3":I
    .end local v16    # "_arg4":I
    :pswitch_731
    sget-object v0, Landroid/media/EffectDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/EffectDescriptor;

    .line 876
    .local v0, "_arg0":Landroid/media/EffectDescriptor;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 877
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->getOutputForEffect(Landroid/media/EffectDescriptor;)I

    move-result v1

    .line 878
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 879
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 880
    goto/16 :goto_9d4

    .line 863
    .end local v0    # "_arg0":Landroid/media/EffectDescriptor;
    .end local v1    # "_result":I
    :pswitch_748
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioAttributes;

    .line 865
    .local v0, "_arg0":Landroid/media/audio/common/AudioAttributes;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 866
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 867
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->getDevicesForAttributes(Landroid/media/audio/common/AudioAttributes;Z)[Landroid/media/audio/common/AudioDevice;

    move-result-object v2

    .line 868
    .local v2, "_result":[Landroid/media/audio/common/AudioDevice;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 869
    invoke-virtual {v12, v2, v14}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 870
    goto/16 :goto_9d4

    .line 853
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v1    # "_arg1":Z
    .end local v2    # "_result":[Landroid/media/audio/common/AudioDevice;
    :pswitch_763
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 854
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 855
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->getStrategyForStream(I)I

    move-result v1

    .line 856
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 857
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 858
    goto/16 :goto_9d4

    .line 843
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_776
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioAttributes;

    .line 844
    .local v0, "_arg0":Landroid/media/audio/common/AudioAttributes;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 845
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->getMinVolumeIndexForAttributes(Landroid/media/audio/common/AudioAttributes;)I

    move-result v1

    .line 846
    .restart local v1    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 847
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 848
    goto/16 :goto_9d4

    .line 833
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v1    # "_result":I
    :pswitch_78d
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioAttributes;

    .line 834
    .restart local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 835
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->getMaxVolumeIndexForAttributes(Landroid/media/audio/common/AudioAttributes;)I

    move-result v1

    .line 836
    .restart local v1    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 837
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 838
    goto/16 :goto_9d4

    .line 821
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v1    # "_result":I
    :pswitch_7a4
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioAttributes;

    .line 823
    .restart local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    sget-object v1, Landroid/media/audio/common/AudioDeviceDescription;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/audio/common/AudioDeviceDescription;

    .line 824
    .local v1, "_arg1":Landroid/media/audio/common/AudioDeviceDescription;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 825
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->getVolumeIndexForAttributes(Landroid/media/audio/common/AudioAttributes;Landroid/media/audio/common/AudioDeviceDescription;)I

    move-result v2

    .line 826
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 827
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 828
    goto/16 :goto_9d4

    .line 808
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v1    # "_arg1":Landroid/media/audio/common/AudioDeviceDescription;
    .end local v2    # "_result":I
    :pswitch_7c3
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioAttributes;

    .line 810
    .restart local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    sget-object v1, Landroid/media/audio/common/AudioDeviceDescription;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/audio/common/AudioDeviceDescription;

    .line 812
    .restart local v1    # "_arg1":Landroid/media/audio/common/AudioDeviceDescription;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 813
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 814
    invoke-virtual {v9, v0, v1, v2}, Landroid/media/IAudioPolicyService$Stub;->setVolumeIndexForAttributes(Landroid/media/audio/common/AudioAttributes;Landroid/media/audio/common/AudioDeviceDescription;I)V

    .line 815
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 816
    goto/16 :goto_9d4

    .line 796
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v1    # "_arg1":Landroid/media/audio/common/AudioDeviceDescription;
    .end local v2    # "_arg2":I
    :pswitch_7e2
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 798
    .local v0, "_arg0":I
    sget-object v1, Landroid/media/audio/common/AudioDeviceDescription;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/audio/common/AudioDeviceDescription;

    .line 799
    .restart local v1    # "_arg1":Landroid/media/audio/common/AudioDeviceDescription;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 800
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->getStreamVolumeIndex(ILandroid/media/audio/common/AudioDeviceDescription;)I

    move-result v2

    .line 801
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 802
    invoke-virtual {v12, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 803
    goto/16 :goto_9d4

    .line 783
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/media/audio/common/AudioDeviceDescription;
    .end local v2    # "_result":I
    :pswitch_7fd
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 785
    .restart local v0    # "_arg0":I
    sget-object v1, Landroid/media/audio/common/AudioDeviceDescription;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/audio/common/AudioDeviceDescription;

    .line 787
    .restart local v1    # "_arg1":Landroid/media/audio/common/AudioDeviceDescription;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 788
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 789
    invoke-virtual {v9, v0, v1, v2}, Landroid/media/IAudioPolicyService$Stub;->setStreamVolumeIndex(ILandroid/media/audio/common/AudioDeviceDescription;I)V

    .line 790
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 791
    goto/16 :goto_9d4

    .line 770
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/media/audio/common/AudioDeviceDescription;
    .end local v2    # "_arg2":I
    :pswitch_818
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 772
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 774
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 775
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 776
    invoke-virtual {v9, v0, v1, v2}, Landroid/media/IAudioPolicyService$Stub;->initStreamVolume(III)V

    .line 777
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 778
    goto/16 :goto_9d4

    .line 758
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_82f
    sget-object v0, Landroid/media/audio/common/AudioDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioDevice;

    .line 760
    .local v0, "_arg0":Landroid/media/audio/common/AudioDevice;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 762
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 763
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 764
    invoke-virtual {v9, v0, v1, v2}, Landroid/media/IAudioPolicyService$Stub;->setDeviceAbsoluteVolumeEnabled(Landroid/media/audio/common/AudioDevice;ZI)V

    .line 765
    goto/16 :goto_9d4

    .line 749
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioDevice;
    .end local v1    # "_arg1":Z
    .end local v2    # "_arg2":I
    :pswitch_847
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 750
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 751
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->releaseInput(I)V

    .line 752
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 753
    goto/16 :goto_9d4

    .line 740
    .end local v0    # "_arg0":I
    :pswitch_856
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 741
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 742
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->stopInput(I)V

    .line 743
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 744
    goto/16 :goto_9d4

    .line 731
    .end local v0    # "_arg0":I
    :pswitch_865
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 732
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 733
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->startInput(I)V

    .line 734
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 735
    goto/16 :goto_9d4

    .line 707
    .end local v0    # "_arg0":I
    :pswitch_874
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Landroid/media/audio/common/AudioAttributes;

    .line 709
    .local v15, "_arg0":Landroid/media/audio/common/AudioAttributes;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 711
    .local v16, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 713
    .local v17, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v18

    .line 715
    .local v18, "_arg3":I
    sget-object v0, Landroid/content/AttributionSourceState;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v19, v0

    check-cast v19, Landroid/content/AttributionSourceState;

    .line 717
    .local v19, "_arg4":Landroid/content/AttributionSourceState;
    sget-object v0, Landroid/media/audio/common/AudioConfigBase;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v20, v0

    check-cast v20, Landroid/media/audio/common/AudioConfigBase;

    .line 719
    .local v20, "_arg5":Landroid/media/audio/common/AudioConfigBase;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v21

    .line 721
    .local v21, "_arg6":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v22

    .line 722
    .local v22, "_arg7":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 723
    move-object/from16 v0, p0

    move-object v1, v15

    move/from16 v2, v16

    move/from16 v3, v17

    move/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v6, v20

    move/from16 v7, v21

    move/from16 v8, v22

    invoke-virtual/range {v0 .. v8}, Landroid/media/IAudioPolicyService$Stub;->getInputForAttr(Landroid/media/audio/common/AudioAttributes;IIILandroid/content/AttributionSourceState;Landroid/media/audio/common/AudioConfigBase;II)Landroid/media/GetInputForAttrResponse;

    move-result-object v0

    .line 724
    .local v0, "_result":Landroid/media/GetInputForAttrResponse;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 725
    invoke-virtual {v12, v0, v14}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 726
    goto/16 :goto_9d4

    .line 698
    .end local v0    # "_result":Landroid/media/GetInputForAttrResponse;
    .end local v15    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v16    # "_arg1":I
    .end local v17    # "_arg2":I
    .end local v18    # "_arg3":I
    .end local v19    # "_arg4":Landroid/content/AttributionSourceState;
    .end local v20    # "_arg5":Landroid/media/audio/common/AudioConfigBase;
    .end local v21    # "_arg6":I
    .end local v22    # "_arg7":I
    :pswitch_8c5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 699
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 700
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->releaseOutput(I)V

    .line 701
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 702
    goto/16 :goto_9d4

    .line 689
    .end local v0    # "_arg0":I
    :pswitch_8d4
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 690
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 691
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->stopOutput(I)V

    .line 692
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 693
    goto/16 :goto_9d4

    .line 680
    .end local v0    # "_arg0":I
    :pswitch_8e3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 681
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 682
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->startOutput(I)V

    .line 683
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 684
    goto/16 :goto_9d4

    .line 660
    .end local v0    # "_arg0":I
    :pswitch_8f2
    sget-object v0, Landroid/media/audio/common/AudioAttributes;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/media/audio/common/AudioAttributes;

    .line 662
    .local v7, "_arg0":Landroid/media/audio/common/AudioAttributes;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 664
    .local v8, "_arg1":I
    sget-object v0, Landroid/content/AttributionSourceState;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Landroid/content/AttributionSourceState;

    .line 666
    .local v15, "_arg2":Landroid/content/AttributionSourceState;
    sget-object v0, Landroid/media/audio/common/AudioConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Landroid/media/audio/common/AudioConfig;

    .line 668
    .local v16, "_arg3":Landroid/media/audio/common/AudioConfig;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 670
    .local v17, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v18

    .line 671
    .local v18, "_arg5":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 672
    move-object/from16 v0, p0

    move-object v1, v7

    move v2, v8

    move-object v3, v15

    move-object/from16 v4, v16

    move/from16 v5, v17

    move/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Landroid/media/IAudioPolicyService$Stub;->getOutputForAttr(Landroid/media/audio/common/AudioAttributes;ILandroid/content/AttributionSourceState;Landroid/media/audio/common/AudioConfig;II)Landroid/media/GetOutputForAttrResponse;

    move-result-object v0

    .line 673
    .local v0, "_result":Landroid/media/GetOutputForAttrResponse;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 674
    invoke-virtual {v12, v0, v14}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 675
    goto/16 :goto_9d4

    .line 650
    .end local v0    # "_result":Landroid/media/GetOutputForAttrResponse;
    .end local v7    # "_arg0":Landroid/media/audio/common/AudioAttributes;
    .end local v8    # "_arg1":I
    .end local v15    # "_arg2":Landroid/content/AttributionSourceState;
    .end local v16    # "_arg3":Landroid/media/audio/common/AudioConfig;
    .end local v17    # "_arg4":I
    .end local v18    # "_arg5":I
    :pswitch_934
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 651
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 652
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->getOutput(I)I

    move-result v1

    .line 653
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 654
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 655
    goto/16 :goto_9d4

    .line 640
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_947
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 641
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 642
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->getForceUse(I)I

    move-result v1

    .line 643
    .restart local v1    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 644
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 645
    goto/16 :goto_9d4

    .line 629
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_95a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 631
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 632
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 633
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->setForceUse(II)V

    .line 634
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 635
    goto :goto_9d4

    .line 618
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_96c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 620
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 621
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 622
    invoke-virtual {v9, v0, v1}, Landroid/media/IAudioPolicyService$Stub;->setPhoneState(II)V

    .line 623
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 624
    goto :goto_9d4

    .line 605
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_97e
    sget-object v0, Landroid/media/audio/common/AudioDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioDevice;

    .line 607
    .local v0, "_arg0":Landroid/media/audio/common/AudioDevice;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 609
    .local v1, "_arg1":Ljava/lang/String;
    sget-object v2, Landroid/media/audio/common/AudioFormatDescription;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/audio/common/AudioFormatDescription;

    .line 610
    .local v2, "_arg2":Landroid/media/audio/common/AudioFormatDescription;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 611
    invoke-virtual {v9, v0, v1, v2}, Landroid/media/IAudioPolicyService$Stub;->handleDeviceConfigChange(Landroid/media/audio/common/AudioDevice;Ljava/lang/String;Landroid/media/audio/common/AudioFormatDescription;)V

    .line 612
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 613
    goto :goto_9d4

    .line 595
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioDevice;
    .end local v1    # "_arg1":Ljava/lang/String;
    .end local v2    # "_arg2":Landroid/media/audio/common/AudioFormatDescription;
    :pswitch_99c
    sget-object v0, Landroid/media/audio/common/AudioDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/audio/common/AudioDevice;

    .line 596
    .restart local v0    # "_arg0":Landroid/media/audio/common/AudioDevice;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 597
    invoke-virtual {v9, v0}, Landroid/media/IAudioPolicyService$Stub;->getDeviceConnectionState(Landroid/media/audio/common/AudioDevice;)I

    move-result v1

    .line 598
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 599
    invoke-virtual {v12, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 600
    goto :goto_9d4

    .line 582
    .end local v0    # "_arg0":Landroid/media/audio/common/AudioDevice;
    .end local v1    # "_result":I
    :pswitch_9b2
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 584
    .local v0, "_arg0":I
    sget-object v1, Landroid/media/audio/common/AudioPort;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/audio/common/AudioPort;

    .line 586
    .local v1, "_arg1":Landroid/media/audio/common/AudioPort;
    sget-object v2, Landroid/media/audio/common/AudioFormatDescription;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v11, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/audio/common/AudioFormatDescription;

    .line 587
    .restart local v2    # "_arg2":Landroid/media/audio/common/AudioFormatDescription;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 588
    invoke-virtual {v9, v0, v1, v2}, Landroid/media/IAudioPolicyService$Stub;->setDeviceConnectionState(ILandroid/media/audio/common/AudioPort;Landroid/media/audio/common/AudioFormatDescription;)V

    .line 589
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 590
    goto :goto_9d4

    .line 576
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/media/audio/common/AudioPort;
    .end local v2    # "_arg2":Landroid/media/audio/common/AudioFormatDescription;
    :pswitch_9d0
    invoke-virtual/range {p0 .. p0}, Landroid/media/IAudioPolicyService$Stub;->onNewAudioModulesAvailable()V

    .line 577
    nop

    .line 1778
    :goto_9d4
    return v14

    nop

    :pswitch_data_9d6
    .packed-switch 0x1
        :pswitch_9d0
        :pswitch_9b2
        :pswitch_99c
        :pswitch_97e
        :pswitch_96c
        :pswitch_95a
        :pswitch_947
        :pswitch_934
        :pswitch_8f2
        :pswitch_8e3
        :pswitch_8d4
        :pswitch_8c5
        :pswitch_874
        :pswitch_865
        :pswitch_856
        :pswitch_847
        :pswitch_82f
        :pswitch_818
        :pswitch_7fd
        :pswitch_7e2
        :pswitch_7c3
        :pswitch_7a4
        :pswitch_78d
        :pswitch_776
        :pswitch_763
        :pswitch_748
        :pswitch_731
        :pswitch_705
        :pswitch_6f6
        :pswitch_6e3
        :pswitch_6d0
        :pswitch_6b9
        :pswitch_6a2
        :pswitch_68f
        :pswitch_671
        :pswitch_63c
        :pswitch_607
        :pswitch_5f8
        :pswitch_5e9
        :pswitch_5da
        :pswitch_5c7
        :pswitch_5b0
        :pswitch_591
        :pswitch_562
        :pswitch_54f
        :pswitch_53c
        :pswitch_521
        :pswitch_512
        :pswitch_4eb
        :pswitch_4d8
        :pswitch_4c5
        :pswitch_4b6
        :pswitch_4a7
        :pswitch_49b
        :pswitch_48c
        :pswitch_480
        :pswitch_469
        :pswitch_45d
        :pswitch_44a
        :pswitch_433
        :pswitch_424
        :pswitch_40d
        :pswitch_3fe
        :pswitch_3df
        :pswitch_3d0
        :pswitch_3c1
        :pswitch_3b5
        :pswitch_396
        :pswitch_366
        :pswitch_343
        :pswitch_32c
        :pswitch_315
        :pswitch_306
        :pswitch_2f7
        :pswitch_2e8
        :pswitch_2d9
        :pswitch_2cd
        :pswitch_2c1
        :pswitch_2ae
        :pswitch_2a2
        :pswitch_287
        :pswitch_27b
        :pswitch_260
        :pswitch_251
        :pswitch_245
        :pswitch_22a
        :pswitch_20f
        :pswitch_1fc
        :pswitch_1e5
        :pswitch_1ca
        :pswitch_1af
        :pswitch_194
        :pswitch_181
        :pswitch_16a
        :pswitch_153
        :pswitch_13c
        :pswitch_115
        :pswitch_f6
        :pswitch_db
        :pswitch_c8
        :pswitch_b5
        :pswitch_9e
        :pswitch_8b
        :pswitch_68
        :pswitch_4d
        :pswitch_32
        :pswitch_26
    .end packed-switch
.end method
