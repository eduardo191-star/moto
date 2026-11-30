.class public Lcom/motorola/server/enterprise/resetter/PolicyResetter;
.super Ljava/lang/Object;
.source "PolicyResetter.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mAirplaneModePolicy:Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;

.field private final mAllFeatures:Ljava/util/Set;

.field private final mAllFilesAccessPolicy:Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;

.field private final mAppAutoLaunchPolicy:Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;

.field private final mAscSoftwareUpdatePolicy:Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;

.field private final mAutoRotationPolicy:Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;

.field private final mBatteryOptimizationPolicy:Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;

.field private final mBatterySaverPolicy:Lcom/motorola/server/enterprise/system/BatterySaverPolicy;

.field private final mBluetoothProfilePolicy:Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;

.field private final mChargingControlPolicy:Lcom/motorola/server/enterprise/system/ChargingControlPolicy;

.field private final mContext:Landroid/content/Context;

.field private final mDeleteLauncherItemsPolicy:Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;

.field private final mDisableMacAddressRandomizationPolicy:Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

.field private final mDisableSimCardsPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;

.field private final mDisableWifiQRCodeSharingPolicy:Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;

.field private final mDisplayAlwaysOnWhileChargingPolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;

.field private final mEmergencyDialerPolicy:Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;

.field private final mEsimOneProfilePolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;

.field private final mEsimOnlyPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;

.field private final mFdrOnCopePolicy:Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;

.field private final mFdrPolicy:Lcom/motorola/server/enterprise/system/FDRPolicy;

.field private final mFirewallSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

.field private final mHomeScreenLockPolicy:Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;

.field private final mHotspotSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;

.field private final mKeyRemappingPolicy:Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

.field private final mLockSimByCarrierPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

.field private final mMobileDataSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;

.field private final mModifySystemSettingsPolicy:Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

.field private final mNetworkControlPolicy:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

.field private final mPinScramblePolicy:Lcom/motorola/server/enterprise/system/PinScramblePolicy;

.field private final mPlayAllSoundsOnSpeakerPolicy:Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;

.field private final mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

.field private final mPowerControlPolicy:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

.field private final mPowerOffPolicy:Lcom/motorola/server/enterprise/system/PowerOffPolicy;

.field private final mProtectedLockScreenPolicy:Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;

.field private final mProxyPolicy:Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;

.field private final mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

.field private final mRemoteControlPolicy:Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;

.field private final mSafeModePolicy:Lcom/motorola/server/enterprise/system/SafeModePolicy;

.field private final mSetContactsPolicy:Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;

.field private final mSettingsAccessControlPolicy:Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;

.field private final mSingleSimSlotPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

.field private final mUsageAccessPolicy:Lcom/motorola/server/enterprise/system/UsageAccessPolicy;

.field private final mWifiBlockListPolicy:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;

.field private final mWifiPolicy:Lcom/motorola/server/enterprise/connectivity/WifiPolicy;

.field private final mWifiSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 99
    const-class v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;Lcom/motorola/server/enterprise/controller/MotoProxyController;Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;Lcom/motorola/server/enterprise/system/BatterySaverPolicy;Lcom/motorola/server/enterprise/system/FDRPolicy;Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;Lcom/motorola/server/enterprise/system/PowerOffPolicy;Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;Lcom/motorola/server/enterprise/system/PinScramblePolicy;Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;Lcom/motorola/server/enterprise/system/SafeModePolicy;Lcom/motorola/server/enterprise/system/ChargingControlPolicy;Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;Lcom/motorola/server/enterprise/connectivity/WifiPolicy;Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;Lcom/motorola/server/enterprise/system/PowerControlPolicy;Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;Lcom/motorola/server/enterprise/system/UsageAccessPolicy;Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;)V
    .registers 50

    move-object v0, p0

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 196
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mContext:Landroid/content/Context;

    move-object v1, p2

    .line 197
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-object v1, p3

    .line 198
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    move-object v1, p4

    .line 199
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mSingleSimSlotPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    move-object v1, p5

    .line 200
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mBluetoothProfilePolicy:Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;

    move-object v1, p6

    .line 201
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mKeyRemappingPolicy:Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-object v1, p7

    .line 202
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    move-object v1, p8

    .line 203
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    move-object v1, p9

    .line 204
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mFirewallSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

    move-object v1, p10

    .line 205
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mProxyPolicy:Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;

    move-object v1, p11

    .line 206
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mRemoteControlPolicy:Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;

    move-object v1, p12

    .line 207
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mBatteryOptimizationPolicy:Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;

    move-object v1, p13

    .line 208
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mBatterySaverPolicy:Lcom/motorola/server/enterprise/system/BatterySaverPolicy;

    move-object/from16 v1, p14

    .line 209
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mFdrPolicy:Lcom/motorola/server/enterprise/system/FDRPolicy;

    move-object/from16 v1, p15

    .line 210
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mFdrOnCopePolicy:Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;

    move-object/from16 v1, p16

    .line 211
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mSettingsAccessControlPolicy:Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;

    move-object/from16 v1, p17

    .line 212
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mPowerOffPolicy:Lcom/motorola/server/enterprise/system/PowerOffPolicy;

    move-object/from16 v1, p18

    .line 213
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mAirplaneModePolicy:Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;

    move-object/from16 v1, p19

    .line 214
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mPinScramblePolicy:Lcom/motorola/server/enterprise/system/PinScramblePolicy;

    move-object/from16 v1, p20

    .line 215
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mProtectedLockScreenPolicy:Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;

    move-object/from16 v1, p21

    .line 216
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mMobileDataSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;

    move-object/from16 v1, p22

    .line 217
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mWifiSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;

    move-object/from16 v1, p23

    .line 218
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mHotspotSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;

    move-object/from16 v1, p24

    .line 219
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mWifiBlockListPolicy:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;

    move-object/from16 v1, p25

    .line 220
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mAscSoftwareUpdatePolicy:Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;

    move-object/from16 v1, p26

    .line 221
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mEmergencyDialerPolicy:Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;

    move-object/from16 v1, p27

    .line 222
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mSafeModePolicy:Lcom/motorola/server/enterprise/system/SafeModePolicy;

    move-object/from16 v1, p28

    .line 223
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mChargingControlPolicy:Lcom/motorola/server/enterprise/system/ChargingControlPolicy;

    move-object/from16 v1, p29

    .line 224
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mDisableMacAddressRandomizationPolicy:Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

    move-object/from16 v1, p30

    .line 225
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mWifiPolicy:Lcom/motorola/server/enterprise/connectivity/WifiPolicy;

    move-object/from16 v1, p31

    .line 226
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mHomeScreenLockPolicy:Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;

    move-object/from16 v1, p32

    .line 227
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mDeleteLauncherItemsPolicy:Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;

    move-object/from16 v1, p33

    .line 228
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mDisableSimCardsPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;

    move-object/from16 v1, p34

    .line 229
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mDisableWifiQRCodeSharingPolicy:Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;

    move-object/from16 v1, p35

    .line 230
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mAppAutoLaunchPolicy:Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;

    move-object/from16 v1, p36

    .line 231
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mEsimOnlyPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;

    move-object/from16 v1, p37

    .line 232
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mPowerControlPolicy:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    move-object/from16 v1, p38

    .line 233
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mNetworkControlPolicy:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

    move-object/from16 v1, p39

    .line 234
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mAutoRotationPolicy:Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;

    move-object/from16 v1, p40

    .line 235
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mEsimOneProfilePolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;

    move-object/from16 v1, p41

    .line 236
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mDisplayAlwaysOnWhileChargingPolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;

    move-object/from16 v1, p42

    .line 237
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mSetContactsPolicy:Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;

    move-object/from16 v1, p43

    .line 238
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mPlayAllSoundsOnSpeakerPolicy:Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;

    move-object/from16 v1, p44

    .line 239
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mLockSimByCarrierPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    move-object/from16 v1, p46

    .line 240
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mUsageAccessPolicy:Lcom/motorola/server/enterprise/system/UsageAccessPolicy;

    move-object/from16 v1, p45

    .line 241
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mAllFilesAccessPolicy:Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;

    move-object/from16 v1, p47

    .line 242
    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mModifySystemSettingsPolicy:Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;

    .line 244
    const-class v1, Lcom/motorola/internal/enterprise/license/LicenseInfo$Feature;

    .line 245
    invoke-static {v1}, Lcom/motorola/server/enterprise/resetter/reflector/FeaturesAnnotationReflector;->traverseAndCollectFeatureStrings(Ljava/lang/Class;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, v0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mAllFeatures:Ljava/util/Set;

    return-void
.end method

.method private getFeaturesToDisable(Ljava/util/List;)Ljava/util/Set;
    .registers 3

    .line 738
    new-instance v0, Ljava/util/HashSet;

    iget-object p0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mAllFeatures:Ljava/util/Set;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 739
    new-instance p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter$$ExternalSyntheticLambda0;

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/resetter/PolicyResetter$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    invoke-interface {p1, p0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-object v0
.end method

.method private resetConnectivity(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Set;)V
    .registers 8

    .line 297
    const-string v0, "sim_pin_lock"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 298
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;

    iget-object v1, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mContext:Landroid/content/Context;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    invoke-direct {v0, v1, p1, v2}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Map;)V

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 299
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    .line 302
    :cond_1e
    const-string v0, "sim_slot_control"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 303
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;

    iget-object v1, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mSingleSimSlotPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    .line 304
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->getSimSlotControl()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    move-result-object v1

    iget-object v2, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mSingleSimSlotPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    .line 305
    invoke-virtual {v2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->getSimChangedListener()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    move-result-object v2

    iget-object v3, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v4, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mSingleSimSlotPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    .line 307
    invoke-virtual {v4}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->getMemoryStore()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;)V

    .line 308
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->execute()V

    .line 311
    :cond_42
    const-string v0, "disable_sim_cards"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    .line 312
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;

    iget-object v1, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mSingleSimSlotPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    .line 313
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->getSimSlotControl()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    move-result-object v1

    iget-object v2, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mSingleSimSlotPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    .line 314
    invoke-virtual {v2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->getSimChangedListener()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    move-result-object v2

    iget-object v3, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v0, v1, v2, v3}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 316
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;->execute()V

    .line 319
    :cond_60
    const-string v0, "apn_settings"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8a

    .line 320
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;

    iget-object v2, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->reset()V

    .line 321
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnIds:Ljava/util/Map;

    .line 322
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnHashes:Ljava/util/Map;

    .line 323
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPreferredApn:Landroid/util/SparseArray;

    .line 324
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnEnforced:Z

    .line 327
    :cond_8a
    const-string v0, "bt_profile"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, ""

    if-eqz v0, :cond_9b

    .line 328
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mBluetoothProfilePolicy:Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 329
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBlockedBtProfiles:Ljava/lang/String;

    .line 332
    :cond_9b
    const-string v0, "firewall_security"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c2

    .line 333
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mFirewallSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 334
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->update(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 335
    iput v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppFilterType:I

    .line 336
    iput v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallbyAppConnectionType:I

    .line 337
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppList:Ljava/lang/String;

    .line 338
    sget-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->NONE:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    iput-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByAppCallerType:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    .line 339
    iput v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlFilterType:I

    .line 340
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlList:Ljava/lang/String;

    .line 341
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlByApp:Ljava/util/Map;

    .line 344
    :cond_c2
    const-string v0, "proxy_security"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_dd

    .line 345
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mProxyPolicy:Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 346
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mMotoProxyController:Lcom/motorola/server/enterprise/controller/MotoProxyController;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->update(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 347
    iput v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyType:I

    .line 348
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyHost:Ljava/lang/String;

    const/4 v0, -0x1

    .line 349
    iput v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyPort:I

    .line 350
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyPacUrl:Ljava/lang/String;

    .line 353
    :cond_dd
    const-string v0, "airplane_mode_prevention"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ea

    .line 354
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mAirplaneModePolicy:Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->reset()V

    .line 357
    :cond_ea
    const-string v0, "wifi_security"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f7

    .line 358
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mWifiPolicy:Lcom/motorola/server/enterprise/connectivity/WifiPolicy;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 361
    :cond_f7
    const-string v0, "network_protection_mobile_data_security"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_104

    .line 362
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mMobileDataSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->reset()V

    .line 365
    :cond_104
    const-string v0, "network_protection_wifi_security"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_111

    .line 366
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mWifiSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->reset()V

    .line 369
    :cond_111
    const-string v0, "network_protection_hotspot_security"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11e

    .line 370
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mHotspotSecurityPolicy:Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->reset()V

    .line 373
    :cond_11e
    const-string v0, "network_protection_wifi_blocklist"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12b

    .line 374
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mWifiBlockListPolicy:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->reset()V

    .line 377
    :cond_12b
    const-string v0, "nfc"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x3

    if-eqz v0, :cond_136

    .line 378
    iput v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNfcPolicyState:I

    .line 381
    :cond_136
    const-string v0, "network_control"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_147

    .line 382
    iput v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    .line 383
    iput v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiState:I

    .line 384
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mNetworkControlPolicy:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->resetPolicies()V

    .line 387
    :cond_147
    const-string v0, "disable_mac_address_randomization"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_154

    .line 388
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mDisableMacAddressRandomizationPolicy:Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->reset()V

    .line 390
    :cond_154
    const-string v0, "disable_wifi_qr_code_sharing"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_161

    .line 391
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mDisableWifiQRCodeSharingPolicy:Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->reset()V

    .line 393
    :cond_161
    const-string v0, "esim_configuration"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_177

    .line 394
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mEsimOnlyPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->reset()V

    .line 395
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOnlyState:Z

    .line 397
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mEsimOneProfilePolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->reset()V

    .line 398
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOneProfileState:Z

    .line 401
    :cond_177
    const-string p1, "lock_sim_by_carrier"

    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_184

    .line 402
    iget-object p0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mLockSimByCarrierPolicy:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;->reset()V

    :cond_184
    return-void
.end method

.method private resetCustomization(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Set;)V
    .registers 8

    .line 407
    const-string v0, "custom_logo"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    .line 408
    new-instance v0, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;

    iget-object v2, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 409
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mCustomBootLogoState:Z

    .line 410
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mCustomShutdownLogoState:Z

    .line 413
    :cond_17
    const-string v0, "device_key_remapping"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, ""

    if-eqz v0, :cond_50

    .line 414
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mKeyRemappingPolicy:Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 415
    iput v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrBehavior:I

    .line 416
    iput v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrBehavior:I

    .line 417
    iput v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyBehavior:I

    .line 418
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrPackageName:Ljava/lang/String;

    .line 419
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrPackageName:Ljava/lang/String;

    .line 420
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyPackageName:Ljava/lang/String;

    .line 421
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrAction:Ljava/lang/String;

    .line 422
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrAction:Ljava/lang/String;

    .line 423
    const-string v0, "UNDEFINED"

    iput-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrCustomAction:Ljava/lang/String;

    .line 424
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyAction:Ljava/lang/String;

    .line 425
    iput v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyBehavior:I

    .line 426
    iput v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyBehavior:I

    .line 427
    iput v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyBehavior:I

    .line 428
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyPackageName:Ljava/lang/String;

    .line 429
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyPackageName:Ljava/lang/String;

    .line 430
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyPackageName:Ljava/lang/String;

    .line 431
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyAction:Ljava/lang/String;

    .line 432
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyAction:Ljava/lang/String;

    .line 433
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyAction:Ljava/lang/String;

    .line 434
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRedKeyDisabled:Z

    .line 437
    :cond_50
    const-string v0, "set_language"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 438
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceLanguage:Ljava/lang/String;

    .line 441
    :cond_5a
    const-string v0, "app_shortcut"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_64

    .line 442
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAppsShortcuts:Ljava/lang/String;

    .line 445
    :cond_64
    const-string v0, "bookmark_shortcut"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6e

    .line 446
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBookmarkShortcuts:Ljava/lang/String;

    .line 449
    :cond_6e
    const-string v0, "folder_of_apps"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_78

    .line 450
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFolderOfApps:Ljava/lang/String;

    .line 453
    :cond_78
    const-string v0, "brightness_customization"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, -0x1

    if-eqz v0, :cond_87

    .line 454
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessState:Z

    .line 455
    iput v3, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessPriority:I

    .line 456
    iput v3, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessLevel:I

    .line 459
    :cond_87
    const-string v0, "sound_and_vibration"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    .line 460
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSoundAndVibration:Ljava/lang/String;

    .line 463
    :cond_91
    const-string v0, "lock_screen_customization"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v4, 0x3

    if-eqz v0, :cond_ac

    .line 464
    invoke-virtual {p1, v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setDisallowUserToChangeLockScreen(Z)V

    .line 465
    invoke-virtual {p1, v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setDisallowQuickSettingsOnLockScreen(Z)V

    .line 466
    invoke-virtual {p1, v4}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setScreenSaverOnLockScreen(I)V

    .line 467
    invoke-virtual {p1, v4}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setPeekDisplayOnLockScreen(I)V

    .line 468
    invoke-virtual {p1, v4}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setShowWalletOnLockScreen(I)V

    .line 469
    invoke-virtual {p1, v4}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setShowDeviceControlsOnLockScreen(I)V

    .line 473
    :cond_ac
    const-string v0, "home_screen_lock"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b9

    .line 474
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mHomeScreenLockPolicy:Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;->reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 477
    :cond_b9
    const-string v0, "delete_launcher_items"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c3

    .line 478
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLauncherItemsToDelete:Ljava/lang/String;

    .line 481
    :cond_c3
    const-string v0, "display_and_text"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d3

    .line 482
    iput v3, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFontSize:I

    .line 483
    iput v3, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisplaySize:I

    .line 484
    iput v3, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBoldText:I

    .line 485
    iput v3, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mHighContrastText:I

    .line 488
    :cond_d3
    const-string v0, "profile_tab_names"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_df

    .line 489
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPersonalProfileTabName:Ljava/lang/String;

    .line 490
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWorkProfileTabName:Ljava/lang/String;

    .line 493
    :cond_df
    const-string v0, "auto_rotation_mode"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ee

    .line 494
    iget-object p0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mAutoRotationPolicy:Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->reset()V

    .line 495
    iput v4, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAutoRotatePolicyType:I

    .line 498
    :cond_ee
    const-string p0, "set_contacts"

    invoke-interface {p2, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f9

    .line 499
    invoke-virtual {p1, v2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setContacts(Ljava/lang/String;)V

    :cond_f9
    return-void
.end method

.method private resetFotaPolicy(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Set;)V
    .registers 4

    .line 745
    const-string v0, "software_update_control"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_19

    .line 747
    :try_start_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mAscSoftwareUpdatePolicy:Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;

    iget-boolean p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAscSoftwareUpdatePreventionState:Z

    const/4 p2, 0x0

    invoke-virtual {p0, p2, p1}, Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;->setFotaProtectionBasedOnMostRestrictiveState(ZZ)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_10} :catch_11

    goto :goto_19

    :catch_11
    move-exception p0

    .line 751
    sget-object p1, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->LOG_TAG:Ljava/lang/String;

    const-string p2, "Cannot reset fota policy"

    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_19
    :goto_19
    return-void
.end method

.method private resetMisc(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Set;)V
    .registers 5

    .line 709
    const-string v0, "remote_control"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    .line 710
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mRemoteControlPolicy:Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 711
    const-string v0, ""

    iput-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlAppPackageName:Ljava/lang/String;

    .line 712
    iput-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRemoteControlCertificate:Ljava/lang/String;

    .line 713
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllowRemoteControl:Z

    const/4 v0, 0x1

    .line 714
    iput v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPreviousProjectMediaState:I

    .line 717
    :cond_19
    const-string v0, "software_update_control"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 718
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->resetFotaPolicy(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Set;)V

    .line 719
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFOTAPreventionState:Z

    .line 720
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mOtaUpdateDisabled:Z

    .line 721
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFotaAutoUpdateOverAnyDataNetworkEnabled:Z

    :cond_2a
    return-void
.end method

.method private resetReadyFor(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Set;)V
    .registers 5

    .line 622
    const-string v0, "ready_for_mobile_desktop"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 623
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetMobileDesktop()V

    .line 624
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForRemoteAccessDisabled:Z

    .line 627
    :cond_10
    const-string v0, "ready_for_display"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 628
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetDisplay()V

    .line 629
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDisplayConnectionDisabled:Z

    .line 632
    :cond_1f
    const-string v0, "ready_for_screen_timeout"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 633
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetScreenTimeout()V

    .line 634
    iput v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForScreenTimeout:I

    .line 637
    :cond_2e
    const-string v0, "ready_for_webcam"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 638
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetWebcam()V

    .line 639
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForWebcam:Z

    .line 642
    :cond_3d
    const-string v0, "ready_for_share_mobile_data"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 643
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetShareMobileData()V

    .line 644
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForShareMobileData:Z

    .line 647
    :cond_4c
    const-string v0, "ready_for_file_transfer"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 648
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetFileTransfer()V

    .line 649
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForFileTransfer:Z

    .line 652
    :cond_5b
    const-string v0, "ready_for_app_streaming"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    .line 653
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetAppStreaming()V

    .line 654
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAppStreaming:Z

    .line 657
    :cond_6a
    const-string v0, "ready_for_desktop_mode"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_79

    .line 658
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetDesktopMode()V

    .line 659
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForDesktopModeDisabled:Z

    .line 662
    :cond_79
    const-string v0, "ready_for_tv_mode"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    .line 663
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetTvMode()V

    .line 664
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForTvModeDisabled:Z

    .line 667
    :cond_88
    const-string v0, "ready_for_video_chat_mode"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_97

    .line 668
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetVideoChatMode()V

    .line 669
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForVideoChatModeDisabled:Z

    .line 672
    :cond_97
    const-string v0, "ready_for_game_mode"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a6

    .line 673
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetGameMode()V

    .line 674
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForGameModeDisabled:Z

    .line 677
    :cond_a6
    const-string v0, "ready_for_w365_mode"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b6

    .line 678
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetW365ModeState()V

    const/4 v0, 0x3

    .line 679
    iput v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForW365ModeState:I

    .line 682
    :cond_b6
    const-string v0, "ready_for_mirror_mode"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c5

    .line 683
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetMirrorMode()V

    .line 684
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForMirrorModeDisabled:Z

    .line 687
    :cond_c5
    const-string v0, "ready_for_pc_clipboard"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d4

    .line 688
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetClipboard()V

    .line 689
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForClipboardDisabled:Z

    .line 692
    :cond_d4
    const-string v0, "ready_for_pc_all"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e3

    .line 693
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetReadyForAll()V

    .line 694
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForAllDisabled:Z

    .line 697
    :cond_e3
    const-string v0, "ready_for_pc_lock"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f2

    .line 698
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetReadyForPcLock()V

    .line 699
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForPcLockDisabled:Z

    .line 702
    :cond_f2
    const-string v0, "ready_for_cross_control"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_101

    .line 703
    iget-object p0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mReadyForPolicy:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->resetReadyForCrossControl()V

    .line 704
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForCrossControlDisabled:Z

    :cond_101
    return-void
.end method

.method private resetSelectively(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/List;)V
    .registers 3

    .line 286
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->getFeaturesToDisable(Ljava/util/List;)Ljava/util/Set;

    move-result-object p2

    .line 288
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->resetConnectivity(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Set;)V

    .line 289
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->resetCustomization(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Set;)V

    .line 290
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->resetSystem(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Set;)V

    .line 291
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->resetReadyFor(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Set;)V

    .line 292
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->resetMisc(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Set;)V

    .line 293
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->resetTemplateBasedPolicies(Ljava/util/Set;)V

    return-void
.end method

.method private resetSystem(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Set;)V
    .registers 8

    .line 504
    const-string v0, "battery_optimization"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 505
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mBatteryOptimizationPolicy:Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 508
    :cond_d
    const-string v0, "battery_saver"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, ""

    if-eqz v0, :cond_21

    .line 509
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mBatterySaverPolicy:Lcom/motorola/server/enterprise/system/BatterySaverPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->reset()V

    .line 510
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNonBatteryOptimizedApps:Ljava/lang/String;

    .line 511
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBatterySaverPolicyState:Z

    .line 514
    :cond_21
    const-string v0, "fdr_prevention"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 515
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mFdrPolicy:Lcom/motorola/server/enterprise/system/FDRPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/system/FDRPolicy;->reset()V

    .line 516
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mFdrOnCopePolicy:Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->reset()V

    .line 519
    :cond_33
    const-string v0, "settings_access_control"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    .line 520
    iget-object v3, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mSettingsAccessControlPolicy:Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;

    invoke-virtual {v3}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->reset()V

    .line 523
    :cond_40
    const-string v3, "power_off"

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4d

    .line 524
    iget-object v3, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mPowerOffPolicy:Lcom/motorola/server/enterprise/system/PowerOffPolicy;

    invoke-virtual {v3}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->reset()V

    .line 527
    :cond_4d
    const-string v3, "emergency_dialer"

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5a

    .line 528
    iget-object v3, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mEmergencyDialerPolicy:Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;

    invoke-virtual {v3}, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->reset()V

    .line 531
    :cond_5a
    const-string v3, "safe_mode"

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_67

    .line 532
    iget-object v3, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mSafeModePolicy:Lcom/motorola/server/enterprise/system/SafeModePolicy;

    invoke-virtual {v3}, Lcom/motorola/server/enterprise/system/SafeModePolicy;->reset()V

    .line 535
    :cond_67
    const-string v3, "pin_scramble"

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x3

    if-eqz v3, :cond_77

    .line 536
    iget-object v3, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mPinScramblePolicy:Lcom/motorola/server/enterprise/system/PinScramblePolicy;

    invoke-virtual {v3}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->reset()V

    .line 537
    iput v4, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPinScrambleState:I

    .line 540
    :cond_77
    const-string v3, "protected_lock_screen"

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_86

    .line 541
    iget-object v3, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mProtectedLockScreenPolicy:Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;

    invoke-virtual {v3}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->reset()V

    .line 542
    iput v4, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mProtectedLockScreenState:I

    .line 545
    :cond_86
    const-string v3, "device_admin"

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_90

    .line 546
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceAdmin:Ljava/lang/String;

    .line 549
    :cond_90
    const-string v3, "display_over_the_other_apps"

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9a

    .line 550
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisplayOverTheOtherApps:Ljava/lang/String;

    .line 553
    :cond_9a
    const-string v3, "modify_system_settings_permission"

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a9

    .line 554
    iget-object v3, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mModifySystemSettingsPolicy:Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;

    invoke-virtual {v3, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->release(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 555
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mModifySystemSettingsApps:Ljava/lang/String;

    .line 558
    :cond_a9
    const-string v3, "usage_access_permission"

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b8

    .line 559
    iget-object v3, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mUsageAccessPolicy:Lcom/motorola/server/enterprise/system/UsageAccessPolicy;

    invoke-virtual {v3, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->release(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 560
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mUsageAccessPermissionApps:Ljava/lang/String;

    .line 563
    :cond_b8
    const-string v3, "all_files_access_permission"

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c7

    .line 564
    iget-object v3, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mAllFilesAccessPolicy:Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;

    invoke-virtual {v3, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->release(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 565
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAllFilesAccessPermissionApps:Ljava/lang/String;

    .line 568
    :cond_c7
    const-string v3, "quick_settings_tiles"

    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d7

    .line 569
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesState:Z

    .line 570
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesToBeHidden:Ljava/lang/String;

    .line 571
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesToBeShown:Ljava/lang/String;

    .line 572
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsAllowUserEditState:Z

    .line 575
    :cond_d7
    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_df

    .line 576
    iput-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceSettingsChangeState:Z

    .line 579
    :cond_df
    const-string v0, "date_and_time"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ed

    .line 580
    invoke-virtual {p1, v2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setTimeZone(Ljava/lang/String;)V

    .line 581
    invoke-virtual {p1, v4}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setTimeFormat(I)V

    .line 584
    :cond_ed
    const-string v0, "charging_control"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_fa

    .line 585
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mChargingControlPolicy:Lcom/motorola/server/enterprise/system/ChargingControlPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->reset()V

    .line 588
    :cond_fa
    const-string v0, "clear_data_control"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    .line 589
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataPrimaryBlockList:Ljava/lang/String;

    .line 590
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataWorkBlockList:Ljava/lang/String;

    .line 593
    :cond_106
    const-string v0, "clear_cache_control"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_112

    .line 594
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCachePrimaryBlockList:Ljava/lang/String;

    .line 595
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCacheWorkBlockList:Ljava/lang/String;

    .line 598
    :cond_112
    const-string v0, "app_auto_launch"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11e

    .line 599
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAppAutoLaunchPrimaryList:Ljava/lang/String;

    .line 600
    iput-object v2, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAppAutoLaunchWorkList:Ljava/lang/String;

    .line 603
    :cond_11e
    const-string v0, "auto_boot_on_charge"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12b

    .line 604
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mPowerControlPolicy:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->resetAutoBootOnChargePolicy()V

    .line 607
    :cond_12b
    const-string v0, "auto_power_off"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_138

    .line 608
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mPowerControlPolicy:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->resetAutoPowerOffPolicy()V

    .line 611
    :cond_138
    const-string v0, "display_always_on_while_charging"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_148

    .line 612
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mDisplayAlwaysOnWhileChargingPolicy:Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->reset()V

    .line 613
    invoke-virtual {p1, v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setDisplayAlwaysOnWhileChargingState(Z)V

    .line 616
    :cond_148
    const-string p1, "play_all_sounds_on_speaker"

    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_155

    .line 617
    iget-object p0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mPlayAllSoundsOnSpeakerPolicy:Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;->resetPlayAllSoundsOnSpeakerPolicy()V

    :cond_155
    return-void
.end method

.method private resetTemplateBasedPolicies(Ljava/util/Set;)V
    .registers 7

    .line 726
    invoke-static {}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getResetablePolicyArray()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_21

    aget-object v3, v0, v2

    .line 727
    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e

    .line 728
    iget-object v4, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    invoke-virtual {v4, v3}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getResettablePolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/resetter/interfaces/Resettable;

    move-result-object v3

    if-eqz v3, :cond_1e

    .line 730
    invoke-interface {v3}, Lcom/motorola/server/enterprise/resetter/interfaces/Resettable;->resetExternalConfiguration()V

    .line 731
    invoke-interface {v3}, Lcom/motorola/server/enterprise/resetter/interfaces/Resettable;->resetPolicyStateInMemory()V

    :cond_1e
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_21
    return-void
.end method


# virtual methods
.method public reset()V
    .registers 3

    .line 264
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 266
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->resetSelectively(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/List;)V

    .line 267
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->reset()V

    .line 269
    iget-object p0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public reset(I)V
    .registers 4

    .line 252
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData(I)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 254
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->resetSelectively(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/List;)V

    .line 255
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->reset()V

    .line 257
    iget-object p0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;I)V

    return-void
.end method

.method public resetNonLicensedFeatures(Ljava/util/List;)V
    .registers 3

    .line 279
    iget-object v0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 280
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->resetSelectively(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/List;)V

    .line 281
    iget-object p0, p0, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method
