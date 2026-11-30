.class public Landroid/net/wifi/WifiConfiguration;
.super Ljava/lang/Object;
.source "WifiConfiguration.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/WifiConfiguration$KeyMgmt;,
        Landroid/net/wifi/WifiConfiguration$Protocol;,
        Landroid/net/wifi/WifiConfiguration$PairwiseCipher;,
        Landroid/net/wifi/WifiConfiguration$GroupCipher;,
        Landroid/net/wifi/WifiConfiguration$SuiteBCipher;,
        Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;,
        Landroid/net/wifi/WifiConfiguration$RecentFailure;,
        Landroid/net/wifi/WifiConfiguration$Status;,
        Landroid/net/wifi/WifiConfiguration$AuthAlgorithm;,
        Landroid/net/wifi/WifiConfiguration$GroupMgmtCipher;,
        Landroid/net/wifi/WifiConfiguration$RecentFailureReason;,
        Landroid/net/wifi/WifiConfiguration$MacRandomizationSetting;,
        Landroid/net/wifi/WifiConfiguration$MeteredOverride;,
        Landroid/net/wifi/WifiConfiguration$ApBand;,
        Landroid/net/wifi/WifiConfiguration$SecurityType;
    }
.end annotation


# static fields
.field public static final greylist-max-o AP_BAND_2GHZ:I = 0x0

.field public static final greylist-max-o AP_BAND_5GHZ:I = 0x1

.field public static final blacklist AP_BAND_60GHZ:I = 0x2

.field public static final greylist-max-o AP_BAND_ANY:I = -0x1

.field private static final greylist-max-o BACKUP_VERSION:I = 0x3

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/wifi/WifiConfiguration;",
            ">;"
        }
    .end annotation
.end field

.field public static final greylist-max-o HOME_NETWORK_RSSI_BOOST:I = 0x5

.field public static final whitelist INVALID_NETWORK_ID:I = -0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static greylist-max-p INVALID_RSSI:I = 0x0

.field public static final greylist-max-o LOCAL_ONLY_NETWORK_ID:I = -0x2

.field private static final greylist-max-o MAXIMUM_RANDOM_MAC_GENERATION_RETRY:I = 0x3

.field public static final whitelist METERED_OVERRIDE_METERED:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist METERED_OVERRIDE_NONE:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist METERED_OVERRIDE_NOT_METERED:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RANDOMIZATION_AUTO:I = 0x3

.field public static final whitelist RANDOMIZATION_NONE:I = 0x0

.field public static final whitelist RANDOMIZATION_NON_PERSISTENT:I = 0x2

.field public static final whitelist RANDOMIZATION_PERSISTENT:I = 0x1

.field public static final whitelist RECENT_FAILURE_AP_UNABLE_TO_HANDLE_NEW_STA:I = 0x11
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RECENT_FAILURE_DISCONNECTION_AP_BUSY:I = 0x3ec
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RECENT_FAILURE_MBO_ASSOC_DISALLOWED_AIR_INTERFACE_OVERLOADED:I = 0x3ef
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RECENT_FAILURE_MBO_ASSOC_DISALLOWED_AUTH_SERVER_OVERLOADED:I = 0x3f0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RECENT_FAILURE_MBO_ASSOC_DISALLOWED_INSUFFICIENT_RSSI:I = 0x3f1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RECENT_FAILURE_MBO_ASSOC_DISALLOWED_MAX_NUM_STA_ASSOCIATED:I = 0x3ee
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RECENT_FAILURE_MBO_ASSOC_DISALLOWED_UNSPECIFIED:I = 0x3ed
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RECENT_FAILURE_NETWORK_NOT_FOUND:I = 0x3f3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RECENT_FAILURE_NONE:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RECENT_FAILURE_OCE_RSSI_BASED_ASSOCIATION_REJECTION:I = 0x3f2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RECENT_FAILURE_POOR_CHANNEL_CONDITIONS:I = 0x3eb
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist RECENT_FAILURE_REFUSED_TEMPORARILY:I = 0x3ea
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist SECURITY_TYPE_DPP:I = 0xd

.field public static final whitelist SECURITY_TYPE_EAP:I = 0x3

.field public static final whitelist SECURITY_TYPE_EAP_SUITE_B:I = 0x5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final whitelist SECURITY_TYPE_EAP_WPA3_ENTERPRISE:I = 0x9

.field public static final whitelist SECURITY_TYPE_EAP_WPA3_ENTERPRISE_192_BIT:I = 0x5

.field private static final blacklist SECURITY_TYPE_NAMES:[Ljava/lang/String;

.field public static final blacklist SECURITY_TYPE_NUM:I = 0xd

.field public static final whitelist SECURITY_TYPE_OPEN:I = 0x0

.field public static final blacklist SECURITY_TYPE_OSEN:I = 0xa

.field public static final whitelist SECURITY_TYPE_OWE:I = 0x6

.field public static final blacklist SECURITY_TYPE_PASSPOINT_R1_R2:I = 0xb

.field public static final blacklist SECURITY_TYPE_PASSPOINT_R3:I = 0xc

.field public static final whitelist SECURITY_TYPE_PSK:I = 0x2

.field public static final whitelist SECURITY_TYPE_SAE:I = 0x4

.field public static final whitelist SECURITY_TYPE_WAPI_CERT:I = 0x8

.field public static final whitelist SECURITY_TYPE_WAPI_PSK:I = 0x7

.field public static final whitelist SECURITY_TYPE_WEP:I = 0x1

.field private static final greylist-max-o TAG:Ljava/lang/String; = "WifiConfiguration"

.field public static final greylist-max-o UNKNOWN_UID:I = -0x1

.field public static final greylist-max-o bssidVarName:Ljava/lang/String; = "bssid"

.field public static final greylist-max-o hiddenSSIDVarName:Ljava/lang/String; = "scan_ssid"

.field public static final greylist-max-o pmfVarName:Ljava/lang/String; = "ieee80211w"

.field public static final greylist-max-o priorityVarName:Ljava/lang/String; = "priority"

.field public static final greylist-max-o pskVarName:Ljava/lang/String; = "psk"

.field public static final greylist-max-o ssidVarName:Ljava/lang/String; = "ssid"

.field public static final greylist-max-o updateIdentiferVarName:Ljava/lang/String; = "update_identifier"

.field public static final greylist wepKeyVarNames:[Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final greylist-max-o wepTxKeyIdxVarName:Ljava/lang/String; = "wep_tx_keyidx"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field public whitelist BSSID:Ljava/lang/String;

.field public whitelist FQDN:Ljava/lang/String;

.field public whitelist SSID:Ljava/lang/String;

.field public whitelist allowAutojoin:Z

.field public whitelist allowedAuthAlgorithms:Ljava/util/BitSet;

.field public whitelist allowedGroupCiphers:Ljava/util/BitSet;

.field public whitelist allowedGroupManagementCiphers:Ljava/util/BitSet;

.field public whitelist allowedKeyManagement:Ljava/util/BitSet;

.field public whitelist allowedPairwiseCiphers:Ljava/util/BitSet;

.field public whitelist allowedProtocols:Ljava/util/BitSet;

.field public whitelist allowedSuiteBCiphers:Ljava/util/BitSet;

.field public greylist apBand:I

.field public greylist apChannel:I

.field public whitelist carrierId:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public whitelist carrierMerged:Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public whitelist creatorName:Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public whitelist creatorUid:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public greylist defaultGwMacAddress:Ljava/lang/String;

.field public greylist-max-o dhcpServer:Ljava/lang/String;

.field public greylist-max-o dtimInterval:I

.field public whitelist enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

.field public greylist-max-o ephemeral:Z

.field public whitelist fromWifiNetworkSpecifier:Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public whitelist fromWifiNetworkSuggestion:Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public whitelist hiddenSSID:Z

.field public blacklist isCurrentlyConnected:Z

.field public whitelist isHomeProviderNetwork:Z

.field public greylist-max-o isLegacyPasspointConfig:Z

.field public blacklist isMostRecentlyConnected:Z

.field public whitelist lastConnectUid:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public whitelist lastConnected:J
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public greylist-max-o lastDisconnected:J

.field public whitelist lastUpdateName:Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public whitelist lastUpdateUid:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public blacklist lastUpdated:J

.field public greylist-max-o linkedConfigurations:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mAllowedAutoJoinInAdvancedProtection:Z

.field private blacklist mBssidAllowlist:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/MacAddress;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mCreatorUserId:I

.field private blacklist mDeletionPriority:I

.field private blacklist mDppCSignKey:[B

.field private blacklist mDppConnector:[B

.field private blacklist mDppNetAccessKey:[B

.field private blacklist mDppPrivateEcKey:[B

.field private blacklist mEncryptedPreSharedKey:[B

.field private blacklist mEncryptedPreSharedKeyIv:[B

.field private blacklist mHasPreSharedKeyChanged:Z

.field private greylist mIpConfiguration:Landroid/net/IpConfiguration;

.field private blacklist mIpProvisioningTimedOut:Z

.field private blacklist mIsAllowedToUpdateByOtherUsers:Z

.field private blacklist mIsDppConfigurator:Z

.field private blacklist mIsRepeaterEnabled:Z

.field private blacklist mIsSendDhcpHostnameEnabled:Z

.field private blacklist mIsUserSelected:Z

.field private greylist-max-o mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

.field private greylist-max-o mPasspointManagementObjectTree:Ljava/lang/String;

.field private blacklist mPasspointUniqueId:Ljava/lang/String;

.field private greylist-max-o mRandomizedMacAddress:Landroid/net/MacAddress;

.field private blacklist mSecurityParamsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/wifi/SecurityParams;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mSubscriptionGroup:Landroid/os/ParcelUuid;

.field private blacklist mVendorData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/wifi/OuiKeyedData;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mWifi7Enabled:Z

.field public whitelist macRandomizationSetting:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public whitelist meteredHint:Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public whitelist meteredOverride:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public whitelist networkId:I

.field public greylist-max-r noInternetAccessExpected:Z

.field public whitelist numAssociation:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public greylist-max-r numNoInternetAccessReports:I

.field public whitelist numRebootsSinceLastUse:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public whitelist numScorerOverride:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public whitelist numScorerOverrideAndSwitchedNetwork:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public blacklist oemPaid:Z

.field public blacklist oemPrivate:Z

.field public blacklist osu:Z

.field public greylist-max-o peerWifiConfiguration:Ljava/lang/String;

.field public blacklist persistentMacRandomizationSeed:I

.field public whitelist preSharedKey:Ljava/lang/String;

.field public whitelist priority:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public whitelist providerFriendlyName:Ljava/lang/String;

.field public blacklist randomizedMacExpirationTimeMs:J

.field public blacklist randomizedMacLastModifiedTimeMs:J

.field public final greylist-max-o recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

.field public whitelist requirePmf:Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public blacklist restricted:Z

.field public whitelist roamingConsortiumIds:[J

.field public greylist-max-r selfAdded:Z

.field public whitelist shared:Z

.field public whitelist status:I

.field public whitelist subscriptionId:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public blacklist trusted:Z

.field public greylist-max-o updateIdentifier:Ljava/lang/String;

.field public whitelist useExternalScores:Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public greylist validatedInternetAccess:Z

.field public whitelist wepKeys:[Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public whitelist wepTxKeyIndex:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$9WRNVOaU9e0O3Uauu67Z8gUIFQs(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/SecurityParams;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/wifi/WifiConfiguration;->lambda$new$3(Landroid/net/wifi/SecurityParams;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$pXpFJR-ThE-Dmv_cguYAf8FEYdU(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/SecurityParams;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/wifi/WifiConfiguration;->lambda$setSecurityParams$0(Landroid/net/wifi/SecurityParams;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDppCSignKey(Landroid/net/wifi/WifiConfiguration;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->mDppCSignKey:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDppConnector(Landroid/net/wifi/WifiConfiguration;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->mDppConnector:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDppNetAccessKey(Landroid/net/wifi/WifiConfiguration;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->mDppNetAccessKey:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDppPrivateEcKey(Landroid/net/wifi/WifiConfiguration;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->mDppPrivateEcKey:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmEncryptedPreSharedKey(Landroid/net/wifi/WifiConfiguration;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKey:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmEncryptedPreSharedKeyIv(Landroid/net/wifi/WifiConfiguration;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKeyIv:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNetworkSelectionStatus(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSecurityParamsList(Landroid/net/wifi/WifiConfiguration;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmAllowedAutoJoinInAdvancedProtection(Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mAllowedAutoJoinInAdvancedProtection:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmBssidAllowlist(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)V
    .registers 2

    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mBssidAllowlist:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmCreatorUserId(Landroid/net/wifi/WifiConfiguration;I)V
    .registers 2

    iput p1, p0, Landroid/net/wifi/WifiConfiguration;->mCreatorUserId:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDeletionPriority(Landroid/net/wifi/WifiConfiguration;I)V
    .registers 2

    iput p1, p0, Landroid/net/wifi/WifiConfiguration;->mDeletionPriority:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDppCSignKey(Landroid/net/wifi/WifiConfiguration;[B)V
    .registers 2

    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mDppCSignKey:[B

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDppConnector(Landroid/net/wifi/WifiConfiguration;[B)V
    .registers 2

    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mDppConnector:[B

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDppNetAccessKey(Landroid/net/wifi/WifiConfiguration;[B)V
    .registers 2

    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mDppNetAccessKey:[B

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDppPrivateEcKey(Landroid/net/wifi/WifiConfiguration;[B)V
    .registers 2

    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mDppPrivateEcKey:[B

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmEncryptedPreSharedKey(Landroid/net/wifi/WifiConfiguration;[B)V
    .registers 2

    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKey:[B

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmEncryptedPreSharedKeyIv(Landroid/net/wifi/WifiConfiguration;[B)V
    .registers 2

    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKeyIv:[B

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmHasPreSharedKeyChanged(Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mHasPreSharedKeyChanged:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIpProvisioningTimedOut(Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mIpProvisioningTimedOut:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsAllowedToUpdateByOtherUsers(Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mIsAllowedToUpdateByOtherUsers:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsDppConfigurator(Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mIsDppConfigurator:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsRepeaterEnabled(Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mIsRepeaterEnabled:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsSendDhcpHostnameEnabled(Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mIsSendDhcpHostnameEnabled:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsUserSelected(Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mIsUserSelected:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPasspointManagementObjectTree(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointManagementObjectTree:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPasspointUniqueId(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmRandomizedMacAddress(Landroid/net/wifi/WifiConfiguration;Landroid/net/MacAddress;)V
    .registers 2

    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mRandomizedMacAddress:Landroid/net/MacAddress;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSubscriptionGroup(Landroid/net/wifi/WifiConfiguration;Landroid/os/ParcelUuid;)V
    .registers 2

    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmVendorData(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)V
    .registers 2

    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mVendorData:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmWifi7Enabled(Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mWifi7Enabled:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smreadBitSet(Landroid/os/Parcel;)Ljava/util/BitSet;
    .registers 1

    invoke-static {p0}, Landroid/net/wifi/WifiConfiguration;->readBitSet(Landroid/os/Parcel;)Ljava/util/BitSet;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 15

    .line 98
    const-string v0, "wep_key2"

    const-string v1, "wep_key3"

    const-string v2, "wep_key0"

    const-string v3, "wep_key1"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/wifi/WifiConfiguration;->wepKeyVarNames:[Ljava/lang/String;

    .line 563
    const-string v13, "passpoint r3"

    const-string v14, "dpp"

    const-string v1, "open"

    const-string v2, "wep"

    const-string v3, "wpa2-psk"

    const-string v4, "wpa2-enterprise"

    const-string v5, "wpa3-sae"

    const-string v6, "wpa3 enterprise 192-bit"

    const-string v7, "owe"

    const-string v8, "wapi-psk"

    const-string v9, "wapi-cert"

    const-string v10, "wpa3 enterprise"

    const-string v11, "wpa3 enterprise 192-bit"

    const-string v12, "passpoint r1/r2"

    filled-new-array/range {v1 .. v14}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/wifi/WifiConfiguration;->SECURITY_TYPE_NAMES:[Ljava/lang/String;

    .line 1525
    const/16 v0, -0x7f

    sput v0, Landroid/net/wifi/WifiConfiguration;->INVALID_RSSI:I

    .line 4336
    new-instance v0, Landroid/net/wifi/WifiConfiguration$1;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration$1;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor whitelist <init>()V
    .registers 7

    .line 3364
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 570
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    .line 1179
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->apBand:I

    .line 1190
    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->apChannel:I

    .line 1424
    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->dtimInterval:I

    .line 1432
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->isLegacyPasspointConfig:Z

    .line 1475
    const/4 v1, -0x1

    iput v1, p0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 1483
    iput v1, p0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    .line 1486
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 1493
    const/4 v3, 0x1

    iput-boolean v3, p0, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    .line 1501
    iput-boolean v3, p0, Landroid/net/wifi/WifiConfiguration;->mAllowedAutoJoinInAdvancedProtection:Z

    .line 1507
    iput-boolean v3, p0, Landroid/net/wifi/WifiConfiguration;->mWifi7Enabled:Z

    .line 1794
    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    .line 1923
    const/4 v4, 0x3

    iput v4, p0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 1963
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Landroid/net/wifi/WifiConfiguration;->randomizedMacExpirationTimeMs:J

    .line 1969
    iput-wide v4, p0, Landroid/net/wifi/WifiConfiguration;->randomizedMacLastModifiedTimeMs:J

    .line 1975
    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->persistentMacRandomizationSeed:I

    .line 2014
    iput-boolean v3, p0, Landroid/net/wifi/WifiConfiguration;->mIsSendDhcpHostnameEnabled:Z

    .line 3126
    new-instance v4, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    invoke-direct {v4}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;-><init>()V

    iput-object v4, p0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    .line 3186
    new-instance v4, Landroid/net/wifi/WifiConfiguration$RecentFailure;

    invoke-direct {v4, v2}, Landroid/net/wifi/WifiConfiguration$RecentFailure;-><init>(Landroid/net/wifi/WifiConfiguration-IA;)V

    iput-object v4, p0, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    .line 4474
    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    .line 4498
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->isMostRecentlyConnected:Z

    .line 4509
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->isCurrentlyConnected:Z

    .line 4511
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsUserSelected:Z

    .line 3365
    iput v1, p0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 3366
    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 3367
    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 3368
    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    .line 3369
    new-array v4, v0, [J

    iput-object v4, p0, Landroid/net/wifi/WifiConfiguration;->roamingConsortiumIds:[J

    .line 3370
    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->priority:I

    .line 3371
    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->mDeletionPriority:I

    .line 3372
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    .line 3373
    new-instance v4, Ljava/util/BitSet;

    invoke-direct {v4}, Ljava/util/BitSet;-><init>()V

    iput-object v4, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 3374
    new-instance v4, Ljava/util/BitSet;

    invoke-direct {v4}, Ljava/util/BitSet;-><init>()V

    iput-object v4, p0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    .line 3375
    new-instance v4, Ljava/util/BitSet;

    invoke-direct {v4}, Ljava/util/BitSet;-><init>()V

    iput-object v4, p0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    .line 3376
    new-instance v4, Ljava/util/BitSet;

    invoke-direct {v4}, Ljava/util/BitSet;-><init>()V

    iput-object v4, p0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    .line 3377
    new-instance v4, Ljava/util/BitSet;

    invoke-direct {v4}, Ljava/util/BitSet;-><init>()V

    iput-object v4, p0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    .line 3378
    new-instance v4, Ljava/util/BitSet;

    invoke-direct {v4}, Ljava/util/BitSet;-><init>()V

    iput-object v4, p0, Landroid/net/wifi/WifiConfiguration;->allowedGroupManagementCiphers:Ljava/util/BitSet;

    .line 3379
    new-instance v4, Ljava/util/BitSet;

    invoke-direct {v4}, Ljava/util/BitSet;-><init>()V

    iput-object v4, p0, Landroid/net/wifi/WifiConfiguration;->allowedSuiteBCiphers:Ljava/util/BitSet;

    .line 3380
    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/String;

    iput-object v4, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    .line 3381
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_90
    iget-object v5, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    array-length v5, v5

    if-ge v4, v5, :cond_9c

    .line 3382
    iget-object v5, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aput-object v2, v5, v4

    .line 3381
    add-int/lit8 v4, v4, 0x1

    goto :goto_90

    .line 3384
    .end local v4    # "i":I
    :cond_9c
    new-instance v4, Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-direct {v4}, Landroid/net/wifi/WifiEnterpriseConfig;-><init>()V

    iput-object v4, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 3385
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    .line 3386
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->osu:Z

    .line 3387
    iput-boolean v3, p0, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    .line 3388
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    .line 3389
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    .line 3390
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    .line 3391
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    .line 3392
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    .line 3393
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->meteredHint:Z

    .line 3394
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsRepeaterEnabled:Z

    .line 3395
    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    .line 3396
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->useExternalScores:Z

    .line 3397
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->validatedInternetAccess:Z

    .line 3398
    new-instance v4, Landroid/net/IpConfiguration;

    invoke-direct {v4}, Landroid/net/IpConfiguration;-><init>()V

    iput-object v4, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    .line 3399
    iput v1, p0, Landroid/net/wifi/WifiConfiguration;->lastUpdateUid:I

    .line 3400
    iput v1, p0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    .line 3401
    iput-boolean v3, p0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    .line 3402
    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->dtimInterval:I

    .line 3403
    const-string v1, "02:00:00:00:00:00"

    invoke-static {v1}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v1

    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mRandomizedMacAddress:Landroid/net/MacAddress;

    .line 3404
    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->numRebootsSinceLastUse:I

    .line 3405
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    .line 3406
    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->mBssidAllowlist:Ljava/util/List;

    .line 3407
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsDppConfigurator:Z

    .line 3408
    new-array v1, v0, [B

    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mDppPrivateEcKey:[B

    .line 3409
    new-array v1, v0, [B

    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mDppConnector:[B

    .line 3410
    new-array v1, v0, [B

    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mDppCSignKey:[B

    .line 3411
    new-array v1, v0, [B

    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mDppNetAccessKey:[B

    .line 3412
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mHasPreSharedKeyChanged:Z

    .line 3413
    new-array v1, v0, [B

    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKey:[B

    .line 3414
    new-array v1, v0, [B

    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKeyIv:[B

    .line 3415
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpProvisioningTimedOut:Z

    .line 3416
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mVendorData:Ljava/util/List;

    .line 3417
    iput-boolean v3, p0, Landroid/net/wifi/WifiConfiguration;->mIsAllowedToUpdateByOtherUsers:Z

    .line 3418
    const/4 v0, -0x2

    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->mCreatorUserId:I

    .line 3419
    return-void
.end method

.method public constructor whitelist <init>(Landroid/net/wifi/WifiConfiguration;)V
    .registers 8
    .param p1, "source"    # Landroid/net/wifi/WifiConfiguration;

    .line 4106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 570
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    .line 1179
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->apBand:I

    .line 1190
    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->apChannel:I

    .line 1424
    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->dtimInterval:I

    .line 1432
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->isLegacyPasspointConfig:Z

    .line 1475
    const/4 v1, -0x1

    iput v1, p0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 1483
    iput v1, p0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    .line 1486
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 1493
    const/4 v2, 0x1

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    .line 1501
    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->mAllowedAutoJoinInAdvancedProtection:Z

    .line 1507
    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->mWifi7Enabled:Z

    .line 1794
    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    .line 1923
    const/4 v3, 0x3

    iput v3, p0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 1963
    const-wide/16 v3, 0x0

    iput-wide v3, p0, Landroid/net/wifi/WifiConfiguration;->randomizedMacExpirationTimeMs:J

    .line 1969
    iput-wide v3, p0, Landroid/net/wifi/WifiConfiguration;->randomizedMacLastModifiedTimeMs:J

    .line 1975
    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->persistentMacRandomizationSeed:I

    .line 2014
    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->mIsSendDhcpHostnameEnabled:Z

    .line 3126
    new-instance v2, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    invoke-direct {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;-><init>()V

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    .line 3186
    new-instance v2, Landroid/net/wifi/WifiConfiguration$RecentFailure;

    invoke-direct {v2, v1}, Landroid/net/wifi/WifiConfiguration$RecentFailure;-><init>(Landroid/net/wifi/WifiConfiguration-IA;)V

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    .line 4474
    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    .line 4498
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->isMostRecentlyConnected:Z

    .line 4509
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->isCurrentlyConnected:Z

    .line 4511
    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsUserSelected:Z

    .line 4107
    if-eqz p1, :cond_281

    .line 4108
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 4109
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->status:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->status:I

    .line 4110
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 4111
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 4112
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    .line 4113
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->roamingConsortiumIds:[J

    invoke-virtual {v2}, [J->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [J

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->roamingConsortiumIds:[J

    .line 4114
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    .line 4115
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->isHomeProviderNetwork:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->isHomeProviderNetwork:Z

    .line 4116
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 4118
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->copy(Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;)V

    .line 4119
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->apBand:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->apBand:I

    .line 4120
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->apChannel:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->apChannel:I

    .line 4122
    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    .line 4123
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_8a
    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_9a

    .line 4124
    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    iget-object v4, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aget-object v4, v4, v2

    aput-object v4, v3, v2

    .line 4123
    add-int/lit8 v2, v2, 0x1

    goto :goto_8a

    .line 4127
    .end local v2    # "i":I
    :cond_9a
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    .line 4128
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->priority:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->priority:I

    .line 4129
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->mDeletionPriority:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->mDeletionPriority:I

    .line 4130
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    .line 4131
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v2}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/BitSet;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 4132
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-virtual {v2}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/BitSet;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    .line 4133
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v2}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/BitSet;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    .line 4134
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {v2}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/BitSet;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    .line 4135
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    invoke-virtual {v2}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/BitSet;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    .line 4136
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->allowedGroupManagementCiphers:Ljava/util/BitSet;

    invoke-virtual {v2}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/BitSet;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedGroupManagementCiphers:Ljava/util/BitSet;

    .line 4137
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->allowedSuiteBCiphers:Ljava/util/BitSet;

    invoke-virtual {v2}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/BitSet;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedSuiteBCiphers:Ljava/util/BitSet;

    .line 4138
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    .line 4139
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    new-instance v3, Landroid/net/wifi/WifiConfiguration$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Landroid/net/wifi/WifiConfiguration$$ExternalSyntheticLambda0;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    invoke-interface {v2, v3}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 4140
    new-instance v2, Landroid/net/wifi/WifiEnterpriseConfig;

    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-direct {v2, v3}, Landroid/net/wifi/WifiEnterpriseConfig;-><init>(Landroid/net/wifi/WifiEnterpriseConfig;)V

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 4142
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    .line 4144
    new-instance v2, Landroid/net/IpConfiguration;

    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-direct {v2, v3}, Landroid/net/IpConfiguration;-><init>(Landroid/net/IpConfiguration;)V

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    .line 4146
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    if-eqz v2, :cond_137

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    .line 4147
    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    if-lez v2, :cond_137

    .line 4148
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    .line 4149
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 4151
    :cond_137
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->validatedInternetAccess:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->validatedInternetAccess:Z

    .line 4152
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->isLegacyPasspointConfig:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->isLegacyPasspointConfig:Z

    .line 4153
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    .line 4154
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->osu:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->osu:Z

    .line 4155
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    .line 4156
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    .line 4157
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    .line 4158
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    .line 4159
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    .line 4160
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    .line 4161
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    .line 4162
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->meteredHint:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->meteredHint:Z

    .line 4163
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->mIsRepeaterEnabled:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->mIsRepeaterEnabled:Z

    .line 4164
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    .line 4165
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->useExternalScores:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->useExternalScores:Z

    .line 4167
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->lastConnectUid:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->lastConnectUid:I

    .line 4168
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->lastUpdateUid:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->lastUpdateUid:I

    .line 4169
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    .line 4170
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 4171
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->lastUpdateName:Ljava/lang/String;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->lastUpdateName:Ljava/lang/String;

    .line 4172
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->peerWifiConfiguration:Ljava/lang/String;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->peerWifiConfiguration:Ljava/lang/String;

    .line 4174
    iget-wide v2, p1, Landroid/net/wifi/WifiConfiguration;->lastConnected:J

    iput-wide v2, p0, Landroid/net/wifi/WifiConfiguration;->lastConnected:J

    .line 4175
    iget-wide v2, p1, Landroid/net/wifi/WifiConfiguration;->lastDisconnected:J

    iput-wide v2, p0, Landroid/net/wifi/WifiConfiguration;->lastDisconnected:J

    .line 4176
    iget-wide v2, p1, Landroid/net/wifi/WifiConfiguration;->lastUpdated:J

    iput-wide v2, p0, Landroid/net/wifi/WifiConfiguration;->lastUpdated:J

    .line 4177
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->numRebootsSinceLastUse:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->numRebootsSinceLastUse:I

    .line 4178
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->numScorerOverride:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->numScorerOverride:I

    .line 4179
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->numScorerOverrideAndSwitchedNetwork:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->numScorerOverrideAndSwitchedNetwork:I

    .line 4180
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->numAssociation:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->numAssociation:I

    .line 4181
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    .line 4182
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->mAllowedAutoJoinInAdvancedProtection:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->mAllowedAutoJoinInAdvancedProtection:Z

    .line 4183
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->numNoInternetAccessReports:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->numNoInternetAccessReports:I

    .line 4184
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    .line 4185
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->shared:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    .line 4186
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$RecentFailure;->getAssociationStatus()I

    move-result v3

    iget-object v4, p1, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    .line 4187
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration$RecentFailure;->getLastUpdateTimeSinceBootMillis()J

    move-result-wide v4

    .line 4186
    invoke-virtual {v2, v3, v4, v5}, Landroid/net/wifi/WifiConfiguration$RecentFailure;->setAssociationStatus(IJ)V

    .line 4188
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->mRandomizedMacAddress:Landroid/net/MacAddress;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->mRandomizedMacAddress:Landroid/net/MacAddress;

    .line 4189
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 4190
    iget-wide v2, p1, Landroid/net/wifi/WifiConfiguration;->randomizedMacExpirationTimeMs:J

    iput-wide v2, p0, Landroid/net/wifi/WifiConfiguration;->randomizedMacExpirationTimeMs:J

    .line 4191
    iget-wide v2, p1, Landroid/net/wifi/WifiConfiguration;->randomizedMacLastModifiedTimeMs:J

    iput-wide v2, p0, Landroid/net/wifi/WifiConfiguration;->randomizedMacLastModifiedTimeMs:J

    .line 4192
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->persistentMacRandomizationSeed:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->persistentMacRandomizationSeed:I

    .line 4193
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->mIsSendDhcpHostnameEnabled:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->mIsSendDhcpHostnameEnabled:Z

    .line 4194
    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    iput-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    .line 4195
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->updateIdentifier:Ljava/lang/String;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->updateIdentifier:Ljava/lang/String;

    .line 4196
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 4197
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    iput v2, p0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    .line 4198
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    .line 4199
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 4200
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->mBssidAllowlist:Ljava/util/List;

    if-eqz v2, :cond_20a

    .line 4201
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->mBssidAllowlist:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mBssidAllowlist:Ljava/util/List;

    goto :goto_20c

    .line 4203
    :cond_20a
    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mBssidAllowlist:Ljava/util/List;

    .line 4205
    :goto_20c
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->mIsDppConfigurator:Z

    iput-boolean v1, p0, Landroid/net/wifi/WifiConfiguration;->mIsDppConfigurator:Z

    .line 4206
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->mDppPrivateEcKey:[B

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mDppPrivateEcKey:[B

    .line 4207
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->mDppConnector:[B

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mDppConnector:[B

    .line 4208
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->mDppCSignKey:[B

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mDppCSignKey:[B

    .line 4209
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->mDppNetAccessKey:[B

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mDppNetAccessKey:[B

    .line 4210
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->isCurrentlyConnected:Z

    iput-boolean v1, p0, Landroid/net/wifi/WifiConfiguration;->isCurrentlyConnected:Z

    .line 4211
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->mIsUserSelected:Z

    iput-boolean v1, p0, Landroid/net/wifi/WifiConfiguration;->mIsUserSelected:Z

    .line 4212
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->hasPreSharedKeyChanged()Z

    move-result v1

    iput-boolean v1, p0, Landroid/net/wifi/WifiConfiguration;->mHasPreSharedKeyChanged:Z

    .line 4213
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKey:[B

    if-eqz v1, :cond_253

    .line 4214
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKey:[B

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    goto :goto_255

    :cond_253
    new-array v1, v0, [B

    :goto_255
    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKey:[B

    .line 4215
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKeyIv:[B

    if-eqz v1, :cond_264

    .line 4216
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKeyIv:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    goto :goto_266

    :cond_264
    new-array v0, v0, [B

    :goto_266
    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKeyIv:[B

    .line 4217
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->mIpProvisioningTimedOut:Z

    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpProvisioningTimedOut:Z

    .line 4218
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->mVendorData:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mVendorData:Ljava/util/List;

    .line 4219
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->mWifi7Enabled:Z

    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mWifi7Enabled:Z

    .line 4220
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->mIsAllowedToUpdateByOtherUsers:Z

    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsAllowedToUpdateByOtherUsers:Z

    .line 4221
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->mCreatorUserId:I

    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->mCreatorUserId:I

    .line 4223
    :cond_281
    return-void
.end method

.method public static blacklist getSecurityTypeName(I)Ljava/lang/String;
    .registers 2
    .param p0, "securityType"    # I

    .line 4700
    if-ltz p0, :cond_c

    const/16 v0, 0xd

    if-ge v0, p0, :cond_7

    goto :goto_c

    .line 4703
    :cond_7
    sget-object v0, Landroid/net/wifi/WifiConfiguration;->SECURITY_TYPE_NAMES:[Ljava/lang/String;

    aget-object v0, v0, p0

    return-object v0

    .line 4701
    :cond_c
    :goto_c
    const-string v0, "unknown"

    return-object v0
.end method

.method private blacklist hasWepKeys()Z
    .registers 4

    .line 1826
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 1827
    :cond_6
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_7
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_17

    .line 1828
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aget-object v2, v2, v0

    if-eqz v2, :cond_14

    .line 1829
    const/4 v1, 0x1

    return v1

    .line 1827
    :cond_14
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 1832
    .end local v0    # "i":I
    :cond_17
    return v1
.end method

.method public static whitelist isMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;)Z
    .registers 5
    .param p0, "config"    # Landroid/net/wifi/WifiConfiguration;
    .param p1, "info"    # Landroid/net/wifi/WifiInfo;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1806
    const/4 v0, 0x0

    .line 1807
    .local v0, "metered":Z
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getMeteredHint()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 1808
    const/4 v0, 0x1

    .line 1810
    :cond_a
    if-eqz p0, :cond_11

    iget-boolean v1, p0, Landroid/net/wifi/WifiConfiguration;->meteredHint:Z

    if-eqz v1, :cond_11

    .line 1811
    const/4 v0, 0x1

    .line 1813
    :cond_11
    if-eqz p0, :cond_19

    iget v1, p0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_19

    .line 1815
    const/4 v0, 0x1

    .line 1817
    :cond_19
    if-eqz p0, :cond_21

    iget v1, p0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_21

    .line 1819
    const/4 v0, 0x0

    .line 1821
    :cond_21
    return v0
.end method

.method public static greylist-max-o isValidMacAddressForRandomization(Landroid/net/MacAddress;)Z
    .registers 2
    .param p0, "mac"    # Landroid/net/MacAddress;

    .line 1985
    if-eqz p0, :cond_1c

    invoke-static {p0}, Lcom/android/wifi/x/com/android/net/module/util/MacAddressUtils;->isMulticastAddress(Landroid/net/MacAddress;)Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p0}, Landroid/net/MacAddress;->isLocallyAssigned()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1986
    const-string v0, "02:00:00:00:00:00"

    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    const/4 v0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    .line 1985
    :goto_1d
    return v0
.end method

.method private blacklist isWpa3EnterpriseConfiguration()Z
    .registers 5

    .line 716
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-nez v0, :cond_1e

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 717
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_1e

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 718
    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 719
    return v2

    .line 721
    :cond_1e
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    if-nez v0, :cond_23

    return v2

    .line 723
    :cond_23
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-virtual {v0}, Ljava/util/BitSet;->cardinality()I

    move-result v0

    const/4 v3, 0x1

    if-le v0, v3, :cond_2d

    return v2

    .line 724
    :cond_2d
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-virtual {v0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_36

    return v2

    .line 726
    :cond_36
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {v0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_3f

    return v2

    .line 727
    :cond_3f
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_48

    return v2

    .line 728
    :cond_48
    return v3
.end method

.method static synthetic blacklist lambda$enableFils$1(ZZLandroid/net/wifi/SecurityParams;)V
    .registers 3
    .param p0, "enableFilsSha256"    # Z
    .param p1, "enableFilsSha384"    # Z
    .param p2, "params"    # Landroid/net/wifi/SecurityParams;

    .line 937
    invoke-virtual {p2, p0, p1}, Landroid/net/wifi/SecurityParams;->enableFils(ZZ)V

    return-void
.end method

.method private synthetic blacklist lambda$new$3(Landroid/net/wifi/SecurityParams;)V
    .registers 4
    .param p1, "p"    # Landroid/net/wifi/SecurityParams;

    .line 4139
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    new-instance v1, Landroid/net/wifi/SecurityParams;

    invoke-direct {v1, p1}, Landroid/net/wifi/SecurityParams;-><init>(Landroid/net/wifi/SecurityParams;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private synthetic blacklist lambda$setSecurityParams$0(Landroid/net/wifi/SecurityParams;)V
    .registers 4
    .param p1, "p"    # Landroid/net/wifi/SecurityParams;

    .line 647
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    new-instance v1, Landroid/net/wifi/SecurityParams;

    invoke-direct {v1, p1}, Landroid/net/wifi/SecurityParams;-><init>(Landroid/net/wifi/SecurityParams;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic blacklist lambda$toString$2(Ljava/lang/StringBuilder;Landroid/net/wifi/SecurityParams;)V
    .registers 3
    .param p0, "sbuf"    # Ljava/lang/StringBuilder;
    .param p1, "params"    # Landroid/net/wifi/SecurityParams;

    .line 3670
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method static synthetic blacklist lambda$writeToParcel$4(Landroid/os/Parcel;ILandroid/net/wifi/SecurityParams;)V
    .registers 3
    .param p0, "dest"    # Landroid/os/Parcel;
    .param p1, "flags"    # I
    .param p2, "params"    # Landroid/net/wifi/SecurityParams;

    .line 4265
    invoke-virtual {p0, p2, p1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method

.method private static blacklist logTimeOfDay(J)Ljava/lang/String;
    .registers 5
    .param p0, "millis"    # J

    .line 3467
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 3468
    .local v0, "c":Ljava/util/Calendar;
    const-wide/16 v1, 0x0

    cmp-long v1, p0, v1

    if-ltz v1, :cond_1b

    .line 3469
    invoke-static {p0, p1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v1

    .line 3470
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v2

    .line 3469
    invoke-static {v1, v2}, Ljava/time/LocalDateTime;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/LocalDateTime;

    move-result-object v1

    .line 3471
    .local v1, "localDateTime":Ljava/time/LocalDateTime;
    invoke-virtual {v1}, Ljava/time/LocalDateTime;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 3473
    .end local v1    # "localDateTime":Ljava/time/LocalDateTime;
    :cond_1b
    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static greylist-max-o readBitSet(Landroid/os/Parcel;)Ljava/util/BitSet;
    .registers 5
    .param p0, "src"    # Landroid/os/Parcel;

    .line 3837
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 3839
    .local v0, "cardinality":I
    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1}, Ljava/util/BitSet;-><init>()V

    .line 3840
    .local v1, "set":Ljava/util/BitSet;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v0, :cond_16

    .line 3841
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/util/BitSet;->set(I)V

    .line 3840
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 3844
    .end local v2    # "i":I
    :cond_16
    return-object v1
.end method

.method private greylist-max-o trimStringForKeyId(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "string"    # Ljava/lang/String;

    .line 3829
    const-string v0, ""

    if-nez p1, :cond_5

    .line 3830
    return-object v0

    .line 3833
    :cond_5
    const-string v1, "\""

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist updateLegacySecurityParams()V
    .registers 3

    .line 573
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 574
    :cond_9
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/SecurityParams;

    invoke-virtual {v0, p0}, Landroid/net/wifi/SecurityParams;->updateLegacyWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V

    .line 575
    return-void
.end method

.method private static greylist-max-o writeBitSet(Landroid/os/Parcel;Ljava/util/BitSet;)V
    .registers 5
    .param p0, "dest"    # Landroid/os/Parcel;
    .param p1, "set"    # Ljava/util/BitSet;

    .line 3848
    const/4 v0, -0x1

    .line 3850
    .local v0, "nextSetBit":I
    invoke-virtual {p1}, Ljava/util/BitSet;->cardinality()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 3852
    :goto_8
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p1, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    move v0, v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_16

    .line 3853
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_8

    .line 3855
    :cond_16
    return-void
.end method


# virtual methods
.method public blacklist addSecurityParams(I)V
    .registers 6
    .param p1, "securityType"    # I

    .line 673
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 674
    .local v1, "params":Landroid/net/wifi/SecurityParams;
    invoke-virtual {v1, p1}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-nez v2, :cond_19

    .line 677
    .end local v1    # "params":Landroid/net/wifi/SecurityParams;
    goto :goto_6

    .line 675
    .restart local v1    # "params":Landroid/net/wifi/SecurityParams;
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "duplicate security type "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 678
    .end local v1    # "params":Landroid/net/wifi/SecurityParams;
    :cond_32
    invoke-static {p1}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->addSecurityParams(Landroid/net/wifi/SecurityParams;)V

    .line 679
    return-void
.end method

.method public blacklist addSecurityParams(Landroid/net/wifi/SecurityParams;)V
    .registers 6
    .param p1, "newParams"    # Landroid/net/wifi/SecurityParams;

    .line 684
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 685
    .local v1, "params":Landroid/net/wifi/SecurityParams;
    invoke-virtual {v1, p1}, Landroid/net/wifi/SecurityParams;->isSameSecurityType(Landroid/net/wifi/SecurityParams;)Z

    move-result v2

    if-nez v2, :cond_19

    .line 688
    .end local v1    # "params":Landroid/net/wifi/SecurityParams;
    goto :goto_6

    .line 686
    .restart local v1    # "params":Landroid/net/wifi/SecurityParams;
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "duplicate security params "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 689
    .end local v1    # "params":Landroid/net/wifi/SecurityParams;
    :cond_32
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9f

    .line 690
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->isEnterpriseSecurityType()Z

    move-result v0

    if-eqz v0, :cond_4f

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v0

    if-eqz v0, :cond_47

    goto :goto_4f

    .line 691
    :cond_47
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "An enterprise security type cannot be added to a personal configuation."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 694
    :cond_4f
    :goto_4f
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->isEnterpriseSecurityType()Z

    move-result v0

    if-nez v0, :cond_64

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v0

    if-nez v0, :cond_5c

    goto :goto_64

    .line 695
    :cond_5c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "A personal security type cannot be added to an enterprise configuation."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 698
    :cond_64
    :goto_64
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->isOpenSecurityType()Z

    move-result v0

    if-eqz v0, :cond_79

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isOpenNetwork()Z

    move-result v0

    if-eqz v0, :cond_71

    goto :goto_79

    .line 699
    :cond_71
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "An open security type cannot be added to a non-open configuation."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 702
    :cond_79
    :goto_79
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->isOpenSecurityType()Z

    move-result v0

    if-nez v0, :cond_8e

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isOpenNetwork()Z

    move-result v0

    if-nez v0, :cond_86

    goto :goto_8e

    .line 703
    :cond_86
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "A non-open security type cannot be added to an open configuation."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 706
    :cond_8e
    :goto_8e
    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v0

    if-nez v0, :cond_97

    goto :goto_9f

    .line 707
    :cond_97
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "An OSEN security type must be the only one type."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 711
    :cond_9f
    :goto_9f
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    new-instance v1, Landroid/net/wifi/SecurityParams;

    invoke-direct {v1, p1}, Landroid/net/wifi/SecurityParams;-><init>(Landroid/net/wifi/SecurityParams;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 712
    invoke-direct {p0}, Landroid/net/wifi/WifiConfiguration;->updateLegacySecurityParams()V

    .line 713
    return-void
.end method

.method public blacklist convertLegacyFieldsToSecurityParamsIfNeeded()V
    .registers 10

    .line 747
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 748
    :cond_9
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_1a

    .line 749
    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto/16 :goto_10e

    .line 750
    :cond_1a
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v2, 0xd

    invoke-virtual {v0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    const/4 v3, 0x7

    if-eqz v0, :cond_2a

    .line 751
    invoke-virtual {p0, v3}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto/16 :goto_10e

    .line 752
    :cond_2a
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    const/4 v5, 0x5

    if-eqz v0, :cond_3a

    .line 753
    invoke-virtual {p0, v5}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto/16 :goto_10e

    .line 754
    :cond_3a
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v6, 0x11

    invoke-virtual {v0, v6}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 755
    invoke-virtual {p0, v2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto/16 :goto_10e

    .line 756
    :cond_49
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v7, 0x9

    invoke-virtual {v0, v7}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    const/4 v8, 0x6

    if-eqz v0, :cond_59

    .line 757
    invoke-virtual {p0, v8}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto/16 :goto_10e

    .line 758
    :cond_59
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_67

    .line 759
    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto/16 :goto_10e

    .line 760
    :cond_67
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_74

    .line 761
    invoke-virtual {p0, v4}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto/16 :goto_10e

    .line 762
    :cond_74
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_10b

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 763
    const/16 v4, 0xb

    invoke-virtual {v0, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_10b

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 764
    invoke-virtual {v0, v8}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_91

    goto/16 :goto_10b

    .line 766
    :cond_91
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    const/4 v4, 0x3

    if-nez v0, :cond_fd

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 767
    invoke-virtual {v0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_fd

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 768
    invoke-virtual {v0, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_fd

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 769
    const/16 v3, 0xc

    invoke-virtual {v0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_fd

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 770
    const/16 v3, 0xf

    invoke-virtual {v0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_fd

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 771
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_c9

    goto :goto_fd

    .line 777
    :cond_c9
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_d6

    .line 778
    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_10e

    .line 779
    :cond_d6
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0, v6}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_e2

    .line 780
    invoke-virtual {p0, v2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_10e

    .line 781
    :cond_e2
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_f9

    .line 782
    invoke-direct {p0}, Landroid/net/wifi/WifiConfiguration;->hasWepKeys()Z

    move-result v0

    if-eqz v0, :cond_f5

    .line 783
    invoke-virtual {p0, v3}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_10e

    .line 785
    :cond_f5
    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_10e

    .line 788
    :cond_f9
    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_10e

    .line 772
    :cond_fd
    :goto_fd
    invoke-direct {p0}, Landroid/net/wifi/WifiConfiguration;->isWpa3EnterpriseConfiguration()Z

    move-result v0

    if-eqz v0, :cond_107

    .line 773
    invoke-virtual {p0, v7}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_10e

    .line 775
    :cond_107
    invoke-virtual {p0, v4}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_10e

    .line 765
    :cond_10b
    :goto_10b
    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 790
    :goto_10e
    return-void
.end method

.method public whitelist describeContents()I
    .registers 2

    .line 4092
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist enableFils(ZZ)V
    .registers 5
    .param p1, "enableFilsSha256"    # Z
    .param p2, "enableFilsSha384"    # Z

    .line 936
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    new-instance v1, Landroid/net/wifi/WifiConfiguration$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1, p2}, Landroid/net/wifi/WifiConfiguration$$ExternalSyntheticLambda1;-><init>(ZZ)V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 938
    invoke-direct {p0}, Landroid/net/wifi/WifiConfiguration;->updateLegacySecurityParams()V

    .line 939
    return-void
.end method

.method public blacklist enableSaeH2eOnlyMode(Z)V
    .registers 5
    .param p1, "enable"    # Z

    .line 1027
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 1028
    .local v1, "p":Landroid/net/wifi/SecurityParams;
    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 1029
    invoke-virtual {v1, p1}, Landroid/net/wifi/SecurityParams;->enableSaeH2eOnlyMode(Z)V

    .line 1030
    return-void

    .line 1032
    .end local v1    # "p":Landroid/net/wifi/SecurityParams;
    :cond_1d
    goto :goto_6

    .line 1033
    :cond_1e
    return-void
.end method

.method public blacklist enableSaePkOnlyMode(Z)V
    .registers 5
    .param p1, "enable"    # Z

    .line 1044
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 1045
    .local v1, "p":Landroid/net/wifi/SecurityParams;
    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 1046
    invoke-virtual {v1, p1}, Landroid/net/wifi/SecurityParams;->enableSaePkOnlyMode(Z)V

    .line 1047
    return-void

    .line 1049
    .end local v1    # "p":Landroid/net/wifi/SecurityParams;
    :cond_1d
    goto :goto_6

    .line 1050
    :cond_1e
    return-void
.end method

.method public blacklist enableSuiteBCiphers(ZZ)V
    .registers 6
    .param p1, "enableEcdheEcdsa"    # Z
    .param p2, "enableEcdheRsa"    # Z

    .line 979
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 980
    .local v1, "p":Landroid/net/wifi/SecurityParams;
    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 981
    invoke-virtual {v1, p1, p2}, Landroid/net/wifi/SecurityParams;->enableSuiteBCiphers(ZZ)V

    .line 982
    invoke-direct {p0}, Landroid/net/wifi/WifiConfiguration;->updateLegacySecurityParams()V

    .line 983
    return-void

    .line 985
    .end local v1    # "p":Landroid/net/wifi/SecurityParams;
    :cond_20
    goto :goto_6

    .line 986
    :cond_21
    return-void
.end method

.method public whitelist getAllNetworkKeys()Ljava/util/Set;
    .registers 5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 4752
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 4753
    .local v0, "keys":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/SecurityParams;

    .line 4754
    .local v2, "securityParam":Landroid/net/wifi/SecurityParams;
    invoke-virtual {v2}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/net/wifi/WifiConfiguration;->getNetworkKeyFromSecurityType(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4755
    .end local v2    # "securityParam":Landroid/net/wifi/SecurityParams;
    goto :goto_b

    .line 4756
    :cond_23
    return-object v0
.end method

.method public whitelist getAuthType()I
    .registers 7
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3866
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0}, Ljava/util/BitSet;->cardinality()I

    move-result v0

    .line 3880
    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 3866
    const/16 v2, 0xa

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-le v0, v5, :cond_5a

    .line 3867
    invoke-virtual {v1, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 3868
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0}, Ljava/util/BitSet;->cardinality()I

    move-result v0

    if-ne v0, v4, :cond_26

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 3869
    invoke-virtual {v0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 3870
    return v4

    .line 3872
    :cond_26
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0}, Ljava/util/BitSet;->cardinality()I

    move-result v0

    if-ne v0, v3, :cond_3f

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 3873
    invoke-virtual {v0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 3874
    invoke-virtual {v0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 3875
    return v2

    .line 3878
    :cond_3f
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid auth type set: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3880
    :cond_5a
    invoke-virtual {v1, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_61

    .line 3881
    return v5

    .line 3882
    :cond_61
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 3883
    return v1

    .line 3884
    :cond_6b
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_74

    .line 3885
    return v4

    .line 3886
    :cond_74
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 3887
    return v3

    .line 3888
    :cond_7d
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_88

    .line 3889
    return v1

    .line 3890
    :cond_88
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_93

    .line 3891
    return v1

    .line 3892
    :cond_93
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_9c

    .line 3893
    return v2

    .line 3894
    :cond_9c
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_a7

    .line 3895
    return v1

    .line 3896
    :cond_a7
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_b2

    .line 3897
    return v1

    .line 3898
    :cond_b2
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_bd

    .line 3899
    return v1

    .line 3901
    :cond_bd
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist getBssidAllowlist()Ljava/util/List;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/MacAddress;",
            ">;"
        }
    .end annotation

    .line 1126
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mBssidAllowlist:Ljava/util/List;

    if-nez v0, :cond_6

    .line 1127
    const/4 v0, 0x0

    return-object v0

    .line 1129
    :cond_6
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mBssidAllowlist:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public blacklist getBssidAllowlistInternal()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/MacAddress;",
            ">;"
        }
    .end annotation

    .line 1136
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mBssidAllowlist:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getCreatorUserId()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4911
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getCreatorUserIdInternal()I

    move-result v0

    return v0
.end method

.method public blacklist getCreatorUserIdInternal()I
    .registers 4

    .line 4886
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    .line 4887
    .local v0, "userIdFromUid":I
    invoke-static {}, Lcom/android/wifi/x/com/android/wifi/flags/Flags;->multiUserWifiEnhancement()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 4888
    sget-object v1, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    if-ne v0, v1, :cond_20

    iget v1, p0, Landroid/net/wifi/WifiConfiguration;->mCreatorUserId:I

    const/4 v2, -0x2

    if-eq v1, v2, :cond_20

    .line 4890
    iget v1, p0, Landroid/net/wifi/WifiConfiguration;->mCreatorUserId:I

    goto :goto_21

    :cond_20
    move v1, v0

    .line 4888
    :goto_21
    return v1

    .line 4892
    :cond_22
    return v0
.end method

.method public blacklist getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;
    .registers 4

    .line 924
    new-instance v0, Landroid/net/wifi/SecurityParams;

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    invoke-direct {v0, v1}, Landroid/net/wifi/SecurityParams;-><init>(Landroid/net/wifi/SecurityParams;)V

    return-object v0
.end method

.method public blacklist getDefaultSecurityType()Ljava/lang/String;
    .registers 4

    .line 4647
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 4648
    sget-object v0, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v0, v0, v1

    .local v0, "key":Ljava/lang/String;
    goto/16 :goto_b6

    .line 4649
    .end local v0    # "key":Ljava/lang/String;
    :cond_f
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_a9

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 4650
    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_23

    goto/16 :goto_a9

    .line 4656
    :cond_23
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    if-ltz v0, :cond_3a

    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_3a

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    iget v1, p0, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_3a

    .line 4658
    const-string v0, "WEP"

    .restart local v0    # "key":Ljava/lang/String;
    goto/16 :goto_b6

    .line 4659
    .end local v0    # "key":Ljava/lang/String;
    :cond_3a
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 4660
    sget-object v0, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v0, v0, v1

    .restart local v0    # "key":Ljava/lang/String;
    goto/16 :goto_b6

    .line 4661
    .end local v0    # "key":Ljava/lang/String;
    :cond_4a
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_59

    .line 4662
    sget-object v0, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v0, v0, v1

    .restart local v0    # "key":Ljava/lang/String;
    goto :goto_b6

    .line 4663
    .end local v0    # "key":Ljava/lang/String;
    :cond_59
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_68

    .line 4664
    sget-object v0, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v0, v0, v1

    .restart local v0    # "key":Ljava/lang/String;
    goto :goto_b6

    .line 4665
    .end local v0    # "key":Ljava/lang/String;
    :cond_68
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_77

    .line 4666
    sget-object v0, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v0, v0, v1

    .restart local v0    # "key":Ljava/lang/String;
    goto :goto_b6

    .line 4667
    .end local v0    # "key":Ljava/lang/String;
    :cond_77
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_86

    .line 4668
    sget-object v0, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v0, v0, v1

    .restart local v0    # "key":Ljava/lang/String;
    goto :goto_b6

    .line 4669
    .end local v0    # "key":Ljava/lang/String;
    :cond_86
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_94

    .line 4670
    sget-object v0, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v0, v0, v1

    .restart local v0    # "key":Ljava/lang/String;
    goto :goto_b6

    .line 4671
    .end local v0    # "key":Ljava/lang/String;
    :cond_94
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_a3

    .line 4672
    sget-object v0, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v0, v0, v1

    .restart local v0    # "key":Ljava/lang/String;
    goto :goto_b6

    .line 4674
    .end local v0    # "key":Ljava/lang/String;
    :cond_a3
    sget-object v0, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .restart local v0    # "key":Ljava/lang/String;
    goto :goto_b6

    .line 4651
    .end local v0    # "key":Ljava/lang/String;
    :cond_a9
    :goto_a9
    invoke-direct {p0}, Landroid/net/wifi/WifiConfiguration;->isWpa3EnterpriseConfiguration()Z

    move-result v0

    if-eqz v0, :cond_b2

    .line 4652
    const-string v0, "WPA3_EAP"

    .restart local v0    # "key":Ljava/lang/String;
    goto :goto_b6

    .line 4654
    .end local v0    # "key":Ljava/lang/String;
    :cond_b2
    sget-object v0, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v0, v0, v1

    .line 4676
    .restart local v0    # "key":Ljava/lang/String;
    :goto_b6
    return-object v0
.end method

.method public whitelist getDeletionPriority()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1270
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->mDeletionPriority:I

    return v0
.end method

.method public whitelist getDppCSignKey()[B
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2140
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mDppCSignKey:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public whitelist getDppConnector()[B
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2128
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mDppConnector:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public whitelist getDppNetAccessKey()[B
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2149
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mDppNetAccessKey:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public whitelist getDppPrivateEcKey()[B
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2118
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mDppPrivateEcKey:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public blacklist getEncryptedPreSharedKey()[B
    .registers 2

    .line 4575
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKey:[B

    return-object v0
.end method

.method public blacklist getEncryptedPreSharedKeyIv()[B
    .registers 2

    .line 4585
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKeyIv:[B

    return-object v0
.end method

.method public whitelist getHttpProxy()Landroid/net/ProxyInfo;
    .registers 3

    .line 4032
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {v0}, Landroid/net/IpConfiguration;->getProxySettings()Landroid/net/IpConfiguration$ProxySettings;

    move-result-object v0

    sget-object v1, Landroid/net/IpConfiguration$ProxySettings;->NONE:Landroid/net/IpConfiguration$ProxySettings;

    if-ne v0, v1, :cond_c

    .line 4033
    const/4 v0, 0x0

    return-object v0

    .line 4035
    :cond_c
    new-instance v0, Landroid/net/ProxyInfo;

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {v1}, Landroid/net/IpConfiguration;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/ProxyInfo;-><init>(Landroid/net/ProxyInfo;)V

    return-object v0
.end method

.method public greylist getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;
    .registers 2

    .line 4000
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {v0}, Landroid/net/IpConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getIpConfiguration()Landroid/net/IpConfiguration;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3960
    new-instance v0, Landroid/net/IpConfiguration;

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-direct {v0, v1}, Landroid/net/IpConfiguration;-><init>(Landroid/net/IpConfiguration;)V

    return-object v0
.end method

.method public whitelist getKey()Ljava/lang/String;
    .registers 4

    .line 3913
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 3914
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    return-object v0

    .line 3917
    :cond_7
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getSsidAndSecurityTypeString()Ljava/lang/String;

    move-result-object v0

    .line 3918
    .local v0, "key":Ljava/lang/String;
    iget-boolean v1, p0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    if-nez v1, :cond_30

    .line 3919
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-static {v2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3922
    :cond_30
    return-object v0
.end method

.method public greylist-max-o getKeyIdForCredentials(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;
    .registers 7
    .param p1, "current"    # Landroid/net/wifi/WifiConfiguration;

    .line 3787
    const-string v0, "_"

    const-string v1, ""

    .line 3791
    .local v1, "keyMgmt":Ljava/lang/String;
    :try_start_4
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_10

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 3792
    :cond_10
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v2

    if-nez v2, :cond_1c

    .line 3793
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    iput-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 3795
    :cond_1c
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 3796
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v4, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v3, v4, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    .line 3798
    :cond_3b
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_5a

    .line 3799
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v4, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v3, v4, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    .line 3801
    :cond_5a
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_79

    .line 3802
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v4, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v3, v4, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    .line 3804
    :cond_79
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_99

    .line 3805
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v4, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v3, v4, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    .line 3807
    :cond_99
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/16 v3, 0xe

    invoke-virtual {v2, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_b9

    .line 3808
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v4, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v3, v4, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    .line 3811
    :cond_b9
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_137

    .line 3814
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_de

    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x22

    if-eq v3, v4, :cond_de

    .line 3815
    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    goto :goto_e0

    :cond_de
    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    :goto_e0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 3816
    if-eqz p1, :cond_f7

    .line 3817
    iget-object v4, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    goto :goto_f8

    :cond_f7
    const/4 v4, 0x0

    .line 3816
    :goto_f8
    invoke-virtual {v3, v4}, Landroid/net/wifi/WifiEnterpriseConfig;->getKeyId(Landroid/net/wifi/WifiEnterpriseConfig;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Landroid/net/wifi/WifiConfiguration;->trimStringForKeyId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3819
    .local v2, "keyId":Ljava/lang/String;
    iget-boolean v3, p0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez v3, :cond_10d

    .line 3820
    return-object v2

    .line 3822
    :cond_10d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    invoke-direct {p0, v4}, Landroid/net/wifi/WifiConfiguration;->trimStringForKeyId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-direct {p0, v3}, Landroid/net/wifi/WifiConfiguration;->trimStringForKeyId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 3812
    .end local v2    # "keyId":Ljava/lang/String;
    :cond_137
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Not an EAP network"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v1    # "keyMgmt":Ljava/lang/String;
    .end local p0    # "this":Landroid/net/wifi/WifiConfiguration;
    .end local p1    # "current":Landroid/net/wifi/WifiConfiguration;
    throw v0
    :try_end_13f
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_13f} :catch_13f

    .line 3823
    .restart local v1    # "keyMgmt":Ljava/lang/String;
    .restart local p0    # "this":Landroid/net/wifi/WifiConfiguration;
    .restart local p1    # "current":Landroid/net/wifi/WifiConfiguration;
    :catch_13f
    move-exception v0

    .line 3824
    .local v0, "e":Ljava/lang/NullPointerException;
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Invalid config details"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public whitelist getMacRandomizationSetting()I
    .registers 2

    .line 1948
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    return v0
.end method

.method public greylist-max-o getMoTree()Ljava/lang/String;
    .registers 2

    .line 4102
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointManagementObjectTree:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getNetworkKey()Ljava/lang/String;
    .registers 4

    .line 3933
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 3934
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    return-object v0

    .line 3937
    :cond_7
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getSsidAndSecurityTypeString()Ljava/lang/String;

    move-result-object v0

    .line 3938
    .local v0, "key":Ljava/lang/String;
    iget-boolean v1, p0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    if-nez v1, :cond_30

    .line 3939
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-static {v2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3942
    :cond_30
    return-object v0
.end method

.method public blacklist getNetworkKeyFromSecurityType(I)Ljava/lang/String;
    .registers 6
    .param p1, "securityType"    # I

    .line 4717
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    const-string v1, "-"

    if-eqz v0, :cond_20

    .line 4725
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 4727
    :cond_20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3f

    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x22

    if-eq v2, v3, :cond_3f

    .line 4728
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    goto :goto_41

    :cond_3f
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    :goto_41
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Landroid/net/wifi/WifiConfiguration;->getSecurityTypeName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4729
    .local v0, "key":Ljava/lang/String;
    iget-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    if-nez v2, :cond_74

    .line 4730
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-static {v3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4732
    :cond_74
    iget-boolean v2, p0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-eqz v2, :cond_a5

    .line 4733
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4735
    :cond_a5
    return-object v0
.end method

.method public whitelist getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3339
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    return-object v0
.end method

.method public blacklist getPasspointUniqueId()Ljava/lang/String;
    .registers 2

    .line 4490
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getPrintableSsid()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3775
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/wifi/WifiInfo;->removeDoubleQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getProfileKey()Ljava/lang/String;
    .registers 5
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4623
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_b

    .line 4624
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 4626
    :cond_b
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    if-eqz v0, :cond_12

    .line 4627
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    return-object v0

    .line 4630
    :cond_12
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getSsidAndSecurityTypeString()Ljava/lang/String;

    move-result-object v0

    .line 4631
    .local v0, "key":Ljava/lang/String;
    iget-boolean v1, p0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    const-string v2, "-"

    if-nez v1, :cond_35

    .line 4632
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getCreatorUserIdInternal()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4634
    :cond_35
    iget-boolean v1, p0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-eqz v1, :cond_66

    .line 4635
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4638
    :cond_66
    return-object v0
.end method

.method public greylist getProxySettings()Landroid/net/IpConfiguration$ProxySettings;
    .registers 2

    .line 4017
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {v0}, Landroid/net/IpConfiguration;->getProxySettings()Landroid/net/IpConfiguration$ProxySettings;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getRandomizedMacAddress()Landroid/net/MacAddress;
    .registers 2

    .line 1999
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mRandomizedMacAddress:Landroid/net/MacAddress;

    return-object v0
.end method

.method public whitelist getRecentFailureReason()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3329
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$RecentFailure;->getAssociationStatus()I

    move-result v0

    return v0
.end method

.method public blacklist getSecurityParams(I)Landroid/net/wifi/SecurityParams;
    .registers 5
    .param p1, "securityType"    # I

    .line 867
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 868
    .local v1, "p":Landroid/net/wifi/SecurityParams;
    invoke-virtual {v1, p1}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 869
    new-instance v0, Landroid/net/wifi/SecurityParams;

    invoke-direct {v0, v1}, Landroid/net/wifi/SecurityParams;-><init>(Landroid/net/wifi/SecurityParams;)V

    return-object v0

    .line 871
    .end local v1    # "p":Landroid/net/wifi/SecurityParams;
    :cond_1e
    goto :goto_6

    .line 872
    :cond_1f
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getSecurityParamsList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/wifi/SecurityParams;",
            ">;"
        }
    .end annotation

    .line 913
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getSsidAndSecurityTypeString()Ljava/lang/String;
    .registers 4

    .line 3949
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1f

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x22

    if-eq v1, v2, :cond_1f

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    goto :goto_21

    :cond_1f
    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    :goto_21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3950
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getDefaultSecurityType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3949
    return-object v0
.end method

.method public greylist getStaticIpConfiguration()Landroid/net/StaticIpConfiguration;
    .registers 2

    .line 3982
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {v0}, Landroid/net/IpConfiguration;->getStaticIpConfiguration()Landroid/net/StaticIpConfiguration;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getStoredCreatorUserId()I
    .registers 2

    .line 4899
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->mCreatorUserId:I

    return v0
.end method

.method public blacklist getSubscriptionGroup()Landroid/os/ParcelUuid;
    .registers 2

    .line 4772
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    return-object v0
.end method

.method public whitelist getVendorData()Ljava/util/List;
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/wifi/OuiKeyedData;",
            ">;"
        }
    .end annotation

    .line 4787
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 4790
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mVendorData:Ljava/util/List;

    return-object v0

    .line 4788
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist hasEncryptedPreSharedKey()Z
    .registers 3

    .line 4552
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKey:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKeyIv:[B

    if-nez v0, :cond_a

    goto :goto_16

    .line 4553
    :cond_a
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKey:[B

    array-length v0, v0

    if-nez v0, :cond_14

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKeyIv:[B

    array-length v0, v0

    if-eqz v0, :cond_15

    :cond_14
    const/4 v1, 0x1

    :cond_15
    return v1

    .line 4552
    :cond_16
    :goto_16
    return v1
.end method

.method public whitelist hasNoInternetAccess()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1540
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverConnected()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->validatedInternetAccess:Z

    if-nez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public blacklist hasPreSharedKeyChanged()Z
    .registers 2

    .line 4597
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mHasPreSharedKeyChanged:Z

    return v0
.end method

.method public blacklist isAllowedToUpdateByOtherUsers()Z
    .registers 2

    .line 4866
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsAllowedToUpdateByOtherUsers:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist isAutoJoinInAdvancedProtectionModeEnabled()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4936
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mAllowedAutoJoinInAdvancedProtection:Z

    return v0
.end method

.method public whitelist isDppConfigurator()Z
    .registers 2

    .line 2108
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsDppConfigurator:Z

    return v0
.end method

.method public greylist isEnterprise()Z
    .registers 5

    .line 3454
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 3455
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_f

    goto :goto_2b

    .line 3458
    :cond_f
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/SecurityParams;

    .line 3459
    .local v2, "p":Landroid/net/wifi/SecurityParams;
    invoke-virtual {v2}, Landroid/net/wifi/SecurityParams;->isEnterpriseSecurityType()Z

    move-result v3

    if-eqz v3, :cond_29

    .line 3460
    const/4 v0, 0x1

    return v0

    .line 3462
    .end local v2    # "p":Landroid/net/wifi/SecurityParams;
    :cond_29
    goto :goto_15

    .line 3463
    :cond_2a
    return v1

    .line 3456
    :cond_2b
    :goto_2b
    return v1
.end method

.method public whitelist isEphemeral()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1634
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    return v0
.end method

.method public blacklist isFilsSha256Enabled()Z
    .registers 5

    .line 948
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 949
    .local v1, "p":Landroid/net/wifi/SecurityParams;
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedKeyManagement()Ljava/util/BitSet;

    move-result-object v2

    const/16 v3, 0xf

    invoke-virtual {v2, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 950
    const/4 v0, 0x1

    return v0

    .line 952
    .end local v1    # "p":Landroid/net/wifi/SecurityParams;
    :cond_20
    goto :goto_6

    .line 953
    :cond_21
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isFilsSha384Enabled()Z
    .registers 5

    .line 963
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 964
    .local v1, "p":Landroid/net/wifi/SecurityParams;
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedKeyManagement()Ljava/util/BitSet;

    move-result-object v2

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 965
    const/4 v0, 0x1

    return v0

    .line 967
    .end local v1    # "p":Landroid/net/wifi/SecurityParams;
    :cond_20
    goto :goto_6

    .line 968
    :cond_21
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isIpProvisioningTimedOut()Z
    .registers 2

    .line 1520
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpProvisioningTimedOut:Z

    return v0
.end method

.method public greylist-max-o isLinked(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 4
    .param p1, "config"    # Landroid/net/wifi/WifiConfiguration;

    .line 3437
    if-eqz p1, :cond_24

    .line 3438
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    if-eqz v0, :cond_24

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    if-eqz v0, :cond_24

    .line 3439
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    .line 3440
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 3441
    const/4 v0, 0x1

    return v0

    .line 3445
    :cond_24
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist isNoInternetAccessExpected()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1560
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    return v0
.end method

.method public greylist-max-o isOpenNetwork()Z
    .registers 5

    .line 1840
    invoke-direct {p0}, Landroid/net/wifi/WifiConfiguration;->hasWepKeys()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 1841
    return v1

    .line 1843
    :cond_8
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/SecurityParams;

    .line 1844
    .local v2, "p":Landroid/net/wifi/SecurityParams;
    invoke-virtual {v2}, Landroid/net/wifi/SecurityParams;->isOpenSecurityType()Z

    move-result v3

    if-nez v3, :cond_21

    .line 1845
    return v1

    .line 1847
    .end local v2    # "p":Landroid/net/wifi/SecurityParams;
    :cond_21
    goto :goto_e

    .line 1848
    :cond_22
    const/4 v0, 0x1

    return v0
.end method

.method public whitelist isPasspoint()Z
    .registers 3

    .line 3425
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    .line 3426
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v0, :cond_27

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 3428
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_27

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    .line 3429
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_27

    const/4 v0, 0x1

    goto :goto_28

    :cond_27
    const/4 v0, 0x0

    .line 3425
    :goto_28
    return v0
.end method

.method public whitelist isRepeaterEnabled()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1741
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsRepeaterEnabled:Z

    return v0
.end method

.method public blacklist isSecurityType(I)Z
    .registers 5
    .param p1, "securityType"    # I

    .line 896
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 897
    .local v1, "p":Landroid/net/wifi/SecurityParams;
    invoke-virtual {v1, p1}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 898
    const/4 v0, 0x1

    return v0

    .line 900
    .end local v1    # "p":Landroid/net/wifi/SecurityParams;
    :cond_1a
    goto :goto_6

    .line 901
    :cond_1b
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist isSendDhcpHostnameEnabled()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2039
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsSendDhcpHostnameEnabled:Z

    return v0
.end method

.method public blacklist isSuiteBCipherEcdheEcdsaEnabled()Z
    .registers 5

    .line 995
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 996
    .local v1, "p":Landroid/net/wifi/SecurityParams;
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedSuiteBCiphers()Ljava/util/BitSet;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 997
    const/4 v0, 0x1

    return v0

    .line 999
    .end local v1    # "p":Landroid/net/wifi/SecurityParams;
    :cond_1f
    goto :goto_6

    .line 1000
    :cond_20
    return v2
.end method

.method public blacklist isSuiteBCipherEcdheRsaEnabled()Z
    .registers 5

    .line 1010
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 1011
    .local v1, "p":Landroid/net/wifi/SecurityParams;
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedSuiteBCiphers()Ljava/util/BitSet;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 1012
    return v3

    .line 1014
    .end local v1    # "p":Landroid/net/wifi/SecurityParams;
    :cond_1e
    goto :goto_6

    .line 1015
    :cond_1f
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isUserSelected()Z
    .registers 2

    .line 4526
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsUserSelected:Z

    return v0
.end method

.method public whitelist isWifi7Enabled()Z
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4823
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mWifi7Enabled:Z

    return v0
.end method

.method public blacklist isWpaPersonalOnlyConfiguration()Z
    .registers 4

    .line 736
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    .line 737
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    .line 738
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_1b

    move v1, v2

    goto :goto_1c

    :cond_1b
    nop

    .line 736
    :goto_1c
    return v1
.end method

.method public blacklist needsPreSharedKey()Z
    .registers 4

    .line 4536
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 4537
    .local v1, "params":Landroid/net/wifi/SecurityParams;
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-nez v2, :cond_29

    .line 4538
    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-nez v2, :cond_29

    .line 4539
    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_28

    goto :goto_29

    .line 4542
    .end local v1    # "params":Landroid/net/wifi/SecurityParams;
    :cond_28
    goto :goto_6

    .line 4540
    .restart local v1    # "params":Landroid/net/wifi/SecurityParams;
    :cond_29
    :goto_29
    const/4 v0, 0x1

    return v0

    .line 4543
    .end local v1    # "params":Landroid/net/wifi/SecurityParams;
    :cond_2b
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist setAllowedToUpdateByOtherUsers(Z)V
    .registers 4
    .param p1, "isAllowed"    # Z

    .line 4849
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    if-nez v0, :cond_f

    if-nez p1, :cond_7

    goto :goto_f

    .line 4850
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "private network can\'t update by other user"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4852
    :cond_f
    :goto_f
    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mIsAllowedToUpdateByOtherUsers:Z

    .line 4853
    return-void
.end method

.method public blacklist setAutoJoinInAdvancedProtectionModeEnabled(Z)V
    .registers 2
    .param p1, "enabled"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4924
    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mAllowedAutoJoinInAdvancedProtection:Z

    .line 4925
    return-void
.end method

.method public whitelist setBssidAllowlist(Ljava/util/List;)V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/MacAddress;",
            ">;)V"
        }
    .end annotation

    .line 1108
    .local p1, "bssidAllowlist":Ljava/util/List;, "Ljava/util/List<Landroid/net/MacAddress;>;"
    if-nez p1, :cond_6

    .line 1109
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mBssidAllowlist:Ljava/util/List;

    .line 1110
    return-void

    .line 1112
    :cond_6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mBssidAllowlist:Ljava/util/List;

    .line 1113
    return-void
.end method

.method public blacklist setCreatorUserId(I)V
    .registers 2
    .param p1, "creatorUserId"    # I

    .line 4875
    iput p1, p0, Landroid/net/wifi/WifiConfiguration;->mCreatorUserId:I

    .line 4876
    return-void
.end method

.method public whitelist setDeletionPriority(I)V
    .registers 4
    .param p1, "priority"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 1253
    if-ltz p1, :cond_5

    .line 1256
    iput p1, p0, Landroid/net/wifi/WifiConfiguration;->mDeletionPriority:I

    .line 1257
    return-void

    .line 1254
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Deletion priority must be non-negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setDppConfigurator([B)V
    .registers 3
    .param p1, "ecKey"    # [B

    .line 2097
    if-eqz p1, :cond_d

    .line 2098
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mDppPrivateEcKey:[B

    .line 2099
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsDppConfigurator:Z

    .line 2101
    :cond_d
    return-void
.end method

.method public blacklist setDppConnectionKeys([B[B[B)V
    .registers 6
    .param p1, "connector"    # [B
    .param p2, "cSignKey"    # [B
    .param p3, "netAccessKey"    # [B

    .line 2081
    if-eqz p1, :cond_20

    if-eqz p2, :cond_20

    if-nez p3, :cond_7

    goto :goto_20

    .line 2085
    :cond_7
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mDppConnector:[B

    .line 2086
    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mDppCSignKey:[B

    .line 2087
    invoke-virtual {p3}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mDppNetAccessKey:[B

    .line 2088
    return-void

    .line 2082
    :cond_20
    :goto_20
    const-string v0, "WifiConfiguration"

    const-string v1, "One of DPP key is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2083
    return-void
.end method

.method public blacklist setEncryptedPreSharedKey([B[B)V
    .registers 3
    .param p1, "encryptedPreSharedKey"    # [B
    .param p2, "encryptedPreSharedKeyIv"    # [B

    .line 4564
    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKey:[B

    .line 4565
    iput-object p2, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKeyIv:[B

    .line 4566
    return-void
.end method

.method public blacklist setHasPreSharedKeyChanged(Z)V
    .registers 4
    .param p1, "changed"    # Z

    .line 4607
    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mHasPreSharedKeyChanged:Z

    .line 4608
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mHasPreSharedKeyChanged:Z

    if-eqz v0, :cond_f

    .line 4609
    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKey:[B

    .line 4610
    new-array v0, v0, [B

    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKeyIv:[B

    .line 4612
    :cond_f
    return-void
.end method

.method public whitelist setHttpProxy(Landroid/net/ProxyInfo;)V
    .registers 7
    .param p1, "httpProxy"    # Landroid/net/ProxyInfo;

    .line 4049
    if-nez p1, :cond_10

    .line 4050
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    sget-object v1, Landroid/net/IpConfiguration$ProxySettings;->NONE:Landroid/net/IpConfiguration$ProxySettings;

    invoke-virtual {v0, v1}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    .line 4051
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/IpConfiguration;->setHttpProxy(Landroid/net/ProxyInfo;)V

    .line 4052
    return-void

    .line 4056
    :cond_10
    sget-object v0, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 4057
    sget-object v0, Landroid/net/IpConfiguration$ProxySettings;->PAC:Landroid/net/IpConfiguration$ProxySettings;

    .line 4059
    .local v0, "proxySettingCopy":Landroid/net/IpConfiguration$ProxySettings;
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPort()I

    move-result v2

    invoke-static {v1, v2}, Landroid/net/ProxyInfo;->buildPacProxy(Landroid/net/Uri;I)Landroid/net/ProxyInfo;

    move-result-object v1

    .local v1, "httpProxyCopy":Landroid/net/ProxyInfo;
    goto :goto_47

    .line 4061
    .end local v0    # "proxySettingCopy":Landroid/net/IpConfiguration$ProxySettings;
    .end local v1    # "httpProxyCopy":Landroid/net/ProxyInfo;
    :cond_2b
    sget-object v0, Landroid/net/IpConfiguration$ProxySettings;->STATIC:Landroid/net/IpConfiguration$ProxySettings;

    .line 4063
    .restart local v0    # "proxySettingCopy":Landroid/net/IpConfiguration$ProxySettings;
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getExclusionList()[Ljava/lang/String;

    move-result-object v1

    .line 4064
    .local v1, "exclusionList":[Ljava/lang/String;
    if-nez v1, :cond_36

    .line 4065
    const/4 v2, 0x0

    new-array v1, v2, [Ljava/lang/String;

    .line 4067
    :cond_36
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPort()I

    move-result v3

    .line 4068
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 4067
    invoke-static {v2, v3, v4}, Landroid/net/ProxyInfo;->buildDirectProxy(Ljava/lang/String;ILjava/util/List;)Landroid/net/ProxyInfo;

    move-result-object v2

    move-object v1, v2

    .line 4070
    .local v1, "httpProxyCopy":Landroid/net/ProxyInfo;
    :goto_47
    invoke-virtual {v1}, Landroid/net/ProxyInfo;->isValid()Z

    move-result v2

    if-nez v2, :cond_65

    .line 4071
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ProxyInfo is not valid: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiConfiguration"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4073
    :cond_65
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {v2, v0}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    .line 4074
    iget-object v2, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {v2, v1}, Landroid/net/IpConfiguration;->setHttpProxy(Landroid/net/ProxyInfo;)V

    .line 4075
    return-void
.end method

.method public greylist setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V
    .registers 3
    .param p1, "ipAssignment"    # Landroid/net/IpConfiguration$IpAssignment;

    .line 4007
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {v0, p1}, Landroid/net/IpConfiguration;->setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V

    .line 4008
    return-void
.end method

.method public whitelist setIpConfiguration(Landroid/net/IpConfiguration;)V
    .registers 3
    .param p1, "ipConfiguration"    # Landroid/net/IpConfiguration;

    .line 3970
    if-nez p1, :cond_8

    new-instance v0, Landroid/net/IpConfiguration;

    invoke-direct {v0}, Landroid/net/IpConfiguration;-><init>()V

    move-object p1, v0

    .line 3971
    :cond_8
    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    .line 3972
    return-void
.end method

.method public blacklist setIpProvisioningTimedOut(Z)V
    .registers 2
    .param p1, "value"    # Z

    .line 1513
    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mIpProvisioningTimedOut:Z

    .line 1514
    return-void
.end method

.method public blacklist setIsUserSelected(Z)Z
    .registers 2
    .param p1, "isUserSelected"    # Z

    .line 4518
    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mIsUserSelected:Z

    return p1
.end method

.method public whitelist setMacRandomizationSetting(I)V
    .registers 2
    .param p1, "macRandomizationSetting"    # I

    .line 1941
    iput p1, p0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 1942
    return-void
.end method

.method public whitelist setNetworkSelectionStatus(Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;)V
    .registers 2
    .param p1, "status"    # Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3348
    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    .line 3349
    return-void
.end method

.method public greylist-max-o setPasspointManagementObjectTree(Ljava/lang/String;)V
    .registers 2
    .param p1, "passpointManagementObjectTree"    # Ljava/lang/String;

    .line 4097
    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointManagementObjectTree:Ljava/lang/String;

    .line 4098
    return-void
.end method

.method public blacklist setPasspointUniqueId(Ljava/lang/String;)V
    .registers 2
    .param p1, "uniqueId"    # Ljava/lang/String;

    .line 4482
    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    .line 4483
    return-void
.end method

.method public greylist setProxy(Landroid/net/IpConfiguration$ProxySettings;Landroid/net/ProxyInfo;)V
    .registers 4
    .param p1, "settings"    # Landroid/net/IpConfiguration$ProxySettings;
    .param p2, "proxy"    # Landroid/net/ProxyInfo;

    .line 4083
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {v0, p1}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    .line 4084
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {v0, p2}, Landroid/net/IpConfiguration;->setHttpProxy(Landroid/net/ProxyInfo;)V

    .line 4085
    return-void
.end method

.method public greylist setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V
    .registers 3
    .param p1, "proxySettings"    # Landroid/net/IpConfiguration$ProxySettings;

    .line 4023
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {v0, p1}, Landroid/net/IpConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    .line 4024
    return-void
.end method

.method public greylist-max-o setRandomizedMacAddress(Landroid/net/MacAddress;)V
    .registers 4
    .param p1, "mac"    # Landroid/net/MacAddress;

    .line 2007
    if-nez p1, :cond_a

    .line 2008
    const-string v0, "WifiConfiguration"

    const-string v1, "setRandomizedMacAddress received null MacAddress."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2009
    return-void

    .line 2011
    :cond_a
    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mRandomizedMacAddress:Landroid/net/MacAddress;

    .line 2012
    return-void
.end method

.method public whitelist setRepeaterEnabled(Z)V
    .registers 2
    .param p1, "isRepeaterEnabled"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1729
    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mIsRepeaterEnabled:Z

    .line 1730
    return-void
.end method

.method public whitelist setSecurityParams(I)V
    .registers 3
    .param p1, "securityType"    # I

    .line 602
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 603
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiConfiguration;->addSecurityParams(I)V

    .line 604
    return-void
.end method

.method public blacklist setSecurityParams(Landroid/net/wifi/SecurityParams;)V
    .registers 3
    .param p1, "params"    # Landroid/net/wifi/SecurityParams;

    .line 630
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 631
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiConfiguration;->addSecurityParams(Landroid/net/wifi/SecurityParams;)V

    .line 632
    return-void
.end method

.method public blacklist setSecurityParams(Ljava/util/BitSet;)V
    .registers 4
    .param p1, "givenAllowedKeyManagement"    # Ljava/util/BitSet;

    .line 613
    if-eqz p1, :cond_13

    .line 617
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 618
    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/BitSet;

    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    .line 619
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->convertLegacyFieldsToSecurityParamsIfNeeded()V

    .line 620
    return-void

    .line 614
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid allowed key management mask."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setSecurityParams(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/SecurityParams;",
            ">;)V"
        }
    .end annotation

    .line 643
    .local p1, "securityParamsList":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/SecurityParams;>;"
    if-eqz p1, :cond_1f

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 646
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    .line 647
    new-instance v0, Landroid/net/wifi/WifiConfiguration$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Landroid/net/wifi/WifiConfiguration$$ExternalSyntheticLambda2;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    invoke-interface {p1, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 648
    invoke-direct {p0}, Landroid/net/wifi/WifiConfiguration;->updateLegacySecurityParams()V

    .line 649
    return-void

    .line 644
    :cond_1f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "An empty security params list is invalid."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setSecurityParamsEnabled(IZ)V
    .registers 6
    .param p1, "securityType"    # I
    .param p2, "enable"    # Z

    .line 812
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 813
    .local v1, "p":Landroid/net/wifi/SecurityParams;
    invoke-virtual {v1, p1}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 814
    invoke-virtual {v1, p2}, Landroid/net/wifi/SecurityParams;->setEnabled(Z)V

    .line 815
    return-void

    .line 817
    .end local v1    # "p":Landroid/net/wifi/SecurityParams;
    :cond_1c
    goto :goto_6

    .line 818
    :cond_1d
    return-void
.end method

.method public blacklist setSecurityParamsIsAddedByAutoUpgrade(IZ)V
    .registers 6
    .param p1, "securityType"    # I
    .param p2, "isAddedByAutoUpgrade"    # Z

    .line 839
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/SecurityParams;

    .line 840
    .local v1, "p":Landroid/net/wifi/SecurityParams;
    invoke-virtual {v1, p1}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 841
    invoke-virtual {v1, p2}, Landroid/net/wifi/SecurityParams;->setIsAddedByAutoUpgrade(Z)V

    .line 842
    return-void

    .line 844
    .end local v1    # "p":Landroid/net/wifi/SecurityParams;
    :cond_1c
    goto :goto_6

    .line 845
    :cond_1d
    return-void
.end method

.method public whitelist setSendDhcpHostnameEnabled(Z)V
    .registers 2
    .param p1, "enabled"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2029
    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mIsSendDhcpHostnameEnabled:Z

    .line 2030
    return-void
.end method

.method public greylist setStaticIpConfiguration(Landroid/net/StaticIpConfiguration;)V
    .registers 3
    .param p1, "staticIpConfiguration"    # Landroid/net/StaticIpConfiguration;

    .line 3989
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {v0, p1}, Landroid/net/IpConfiguration;->setStaticIpConfiguration(Landroid/net/StaticIpConfiguration;)V

    .line 3990
    return-void
.end method

.method public blacklist setSubscriptionGroup(Landroid/os/ParcelUuid;)V
    .registers 2
    .param p1, "subscriptionGroup"    # Landroid/os/ParcelUuid;

    .line 4764
    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    .line 4765
    return-void
.end method

.method public whitelist setVendorData(Ljava/util/List;)V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/OuiKeyedData;",
            ">;)V"
        }
    .end annotation

    .line 4807
    .local p1, "vendorData":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/OuiKeyedData;>;"
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 4810
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4811
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mVendorData:Ljava/util/List;

    .line 4812
    return-void

    .line 4808
    :cond_11
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setWifi7Enabled(Z)V
    .registers 2
    .param p1, "enabled"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 4835
    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->mWifi7Enabled:Z

    .line 4836
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 21

    .line 3479
    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 3480
    .local v1, "sbuf":Ljava/lang/StringBuilder;
    iget v2, v0, Landroid/net/wifi/WifiConfiguration;->status:I

    if-nez v2, :cond_11

    .line 3481
    const-string v2, "* "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1b

    .line 3482
    :cond_11
    iget v2, v0, Landroid/net/wifi/WifiConfiguration;->status:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1b

    .line 3483
    const-string v2, "- DSBLE "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3485
    :cond_1b
    :goto_1b
    const-string v2, "ID: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " SSID: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3486
    const-string v3, " PROVIDER-NAME: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3487
    const-string v3, " BSSID: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " FQDN: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3488
    const-string v3, " HOME-PROVIDER-NETWORK: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v0, Landroid/net/wifi/WifiConfiguration;->isHomeProviderNetwork:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3489
    const-string v3, " PRIO: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Landroid/net/wifi/WifiConfiguration;->priority:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3490
    const-string v3, " HIDDEN: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3491
    const-string v3, " PMF: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v0, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3492
    const-string v3, " CarrierId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3493
    const-string v3, " SubscriptionId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3494
    const-string v3, " SubscriptionGroup: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/net/wifi/WifiConfiguration;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3495
    const-string v3, " Currently Connected: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v0, Landroid/net/wifi/WifiConfiguration;->isCurrentlyConnected:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3496
    const-string v3, " User Selected: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v0, Landroid/net/wifi/WifiConfiguration;->mIsUserSelected:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3497
    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3500
    const-string v2, " NetworkSelectionStatus "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    .line 3501
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkStatusString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3502
    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3503
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionDisableReason()I

    move-result v2

    if-lez v2, :cond_124

    .line 3504
    const-string v2, " mNetworkSelectionDisableReason "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    .line 3505
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionDisableReasonString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3506
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3508
    const/4 v2, 0x0

    .line 3509
    .local v2, "index":I
    :goto_f9
    const/16 v5, 0x10

    if-ge v2, v5, :cond_124

    .line 3510
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    invoke-virtual {v5, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableReasonCounter(I)I

    move-result v5

    if-eqz v5, :cond_121

    .line 3511
    nop

    .line 3512
    invoke-static {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionDisableReasonString(I)Ljava/lang/String;

    move-result-object v5

    .line 3511
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 3513
    const-string v6, " counter:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    .line 3514
    invoke-virtual {v6, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableReasonCounter(I)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 3515
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3509
    :cond_121
    add-int/lit8 v2, v2, 0x1

    goto :goto_f9

    .line 3519
    .end local v2    # "index":I
    :cond_124
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoice()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_14a

    .line 3520
    const-string v2, " connect choice: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoice()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3521
    const-string v2, " connect choice rssi: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    .line 3522
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoiceRssi()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3524
    :cond_14a
    const-string v2, " hasEverConnected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    .line 3525
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverConnected()Z

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3526
    const-string v2, " hasNeverDetectedCaptivePortal: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    .line 3527
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasNeverDetectedCaptivePortal()Z

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3528
    const-string v2, " hasEverValidatedInternetAccess: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    .line 3529
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverValidatedInternetAccess()Z

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3530
    const-string v2, " mCandidateSecurityParams: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    .line 3531
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 3532
    const-string v2, " mLastUsedSecurityParams: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    .line 3533
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getLastUsedSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 3535
    iget v2, v0, Landroid/net/wifi/WifiConfiguration;->numAssociation:I

    if-lez v2, :cond_1b4

    .line 3536
    const-string v2, " numAssociation "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, v0, Landroid/net/wifi/WifiConfiguration;->numAssociation:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3538
    :cond_1b4
    iget v2, v0, Landroid/net/wifi/WifiConfiguration;->numNoInternetAccessReports:I

    if-lez v2, :cond_1c6

    .line 3539
    const-string v2, " numNoInternetAccessReports "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3540
    iget v2, v0, Landroid/net/wifi/WifiConfiguration;->numNoInternetAccessReports:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3542
    :cond_1c6
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->validatedInternetAccess:Z

    if-eqz v2, :cond_1cf

    const-string v2, " validatedInternetAccess"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3543
    :cond_1cf
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    if-eqz v2, :cond_1d9

    .line 3544
    const-string v2, " shared"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1de

    .line 3546
    :cond_1d9
    const-string v2, " not-shared"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3548
    :goto_1de
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-eqz v2, :cond_1e7

    const-string v2, " ephemeral"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3549
    :cond_1e7
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->osu:Z

    if-eqz v2, :cond_1f0

    const-string v2, " osu"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3550
    :cond_1f0
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    if-eqz v2, :cond_1f9

    const-string v2, " trusted"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3551
    :cond_1f9
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    if-eqz v2, :cond_202

    const-string v2, " restricted"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3552
    :cond_202
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    if-eqz v2, :cond_20b

    const-string v2, " oemPaid"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3553
    :cond_20b
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    if-eqz v2, :cond_214

    const-string v2, " oemPrivate"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3554
    :cond_214
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    if-eqz v2, :cond_21d

    const-string v2, " carrierMerged"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3555
    :cond_21d
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-eqz v2, :cond_226

    const-string v2, " fromWifiNetworkSuggestion"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3556
    :cond_226
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    if-eqz v2, :cond_22f

    const-string v2, " fromWifiNetworkSpecifier"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3557
    :cond_22f
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->meteredHint:Z

    if-eqz v2, :cond_238

    const-string v2, " meteredHint"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3558
    :cond_238
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->mIsRepeaterEnabled:Z

    if-eqz v2, :cond_241

    const-string v2, " repeaterEnabled"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3559
    :cond_241
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->useExternalScores:Z

    if-eqz v2, :cond_24a

    const-string v2, " useExternalScores"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3560
    :cond_24a
    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->validatedInternetAccess:Z

    if-nez v2, :cond_276

    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-nez v2, :cond_276

    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    if-nez v2, :cond_276

    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    if-nez v2, :cond_276

    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    if-nez v2, :cond_276

    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    if-nez v2, :cond_276

    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez v2, :cond_276

    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    if-nez v2, :cond_276

    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->meteredHint:Z

    if-nez v2, :cond_276

    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->useExternalScores:Z

    if-nez v2, :cond_276

    iget-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    if-eqz v2, :cond_279

    .line 3564
    :cond_276
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3566
    :cond_279
    iget v2, v0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    if-eqz v2, :cond_28c

    .line 3567
    const-string v2, " meteredOverride "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, v0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3569
    :cond_28c
    const-string v2, " macRandomizationSetting: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, v0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3570
    const-string v2, " mRandomizedMacAddress: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->mRandomizedMacAddress:Landroid/net/MacAddress;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3571
    const-string v2, " randomizedMacExpirationTimeMs: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3572
    iget-wide v5, v0, Landroid/net/wifi/WifiConfiguration;->randomizedMacExpirationTimeMs:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    const-string v6, "<none>"

    if-nez v5, :cond_2bc

    move-object v5, v6

    goto :goto_2c2

    .line 3573
    :cond_2bc
    iget-wide v9, v0, Landroid/net/wifi/WifiConfiguration;->randomizedMacExpirationTimeMs:J

    invoke-static {v9, v10}, Landroid/net/wifi/WifiConfiguration;->logTimeOfDay(J)Ljava/lang/String;

    move-result-object v5

    .line 3572
    :goto_2c2
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3573
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3574
    const-string v2, " randomizedMacLastModifiedTimeMs: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3575
    iget-wide v9, v0, Landroid/net/wifi/WifiConfiguration;->randomizedMacLastModifiedTimeMs:J

    cmp-long v5, v9, v7

    if-nez v5, :cond_2d6

    goto :goto_2dc

    .line 3576
    :cond_2d6
    iget-wide v5, v0, Landroid/net/wifi/WifiConfiguration;->randomizedMacLastModifiedTimeMs:J

    invoke-static {v5, v6}, Landroid/net/wifi/WifiConfiguration;->logTimeOfDay(J)Ljava/lang/String;

    move-result-object v6

    .line 3575
    :goto_2dc
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3576
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3577
    const-string v2, " persistentMacRandomizationSeed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, v0, Landroid/net/wifi/WifiConfiguration;->persistentMacRandomizationSeed:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3578
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3579
    const-string v2, " mIsSendDhcpHostnameEnabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v5, v0, Landroid/net/wifi/WifiConfiguration;->mIsSendDhcpHostnameEnabled:Z

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3580
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3581
    const-string v2, " deletionPriority: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, v0, Landroid/net/wifi/WifiConfiguration;->mDeletionPriority:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3582
    const-string v2, " KeyMgmt:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3583
    const/4 v2, 0x0

    .local v2, "k":I
    :goto_316
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v5}, Ljava/util/BitSet;->size()I

    move-result v5

    const-string v6, "??"

    const-string v9, " "

    if-ge v2, v5, :cond_340

    .line 3584
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v5, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v5

    if-eqz v5, :cond_33d

    .line 3585
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3586
    sget-object v5, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    array-length v5, v5

    if-ge v2, v5, :cond_33a

    .line 3587
    sget-object v5, Landroid/net/wifi/WifiConfiguration$KeyMgmt;->strings:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_33d

    .line 3589
    :cond_33a
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3583
    :cond_33d
    :goto_33d
    add-int/lit8 v2, v2, 0x1

    goto :goto_316

    .line 3593
    .end local v2    # "k":I
    :cond_340
    const-string v2, " Protocols:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3594
    const/4 v2, 0x0

    .local v2, "p":I
    :goto_346
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-virtual {v5}, Ljava/util/BitSet;->size()I

    move-result v5

    if-ge v2, v5, :cond_36c

    .line 3595
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-virtual {v5, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v5

    if-eqz v5, :cond_369

    .line 3596
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3597
    sget-object v5, Landroid/net/wifi/WifiConfiguration$Protocol;->strings:[Ljava/lang/String;

    array-length v5, v5

    if-ge v2, v5, :cond_366

    .line 3598
    sget-object v5, Landroid/net/wifi/WifiConfiguration$Protocol;->strings:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_369

    .line 3600
    :cond_366
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3594
    :cond_369
    :goto_369
    add-int/lit8 v2, v2, 0x1

    goto :goto_346

    .line 3604
    .end local v2    # "p":I
    :cond_36c
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3605
    const-string v2, " AuthAlgorithms:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3606
    const/4 v2, 0x0

    .local v2, "a":I
    :goto_375
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v5}, Ljava/util/BitSet;->size()I

    move-result v5

    if-ge v2, v5, :cond_39b

    .line 3607
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v5, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v5

    if-eqz v5, :cond_398

    .line 3608
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3609
    sget-object v5, Landroid/net/wifi/WifiConfiguration$AuthAlgorithm;->strings:[Ljava/lang/String;

    array-length v5, v5

    if-ge v2, v5, :cond_395

    .line 3610
    sget-object v5, Landroid/net/wifi/WifiConfiguration$AuthAlgorithm;->strings:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_398

    .line 3612
    :cond_395
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3606
    :cond_398
    :goto_398
    add-int/lit8 v2, v2, 0x1

    goto :goto_375

    .line 3616
    .end local v2    # "a":I
    :cond_39b
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3617
    const-string v2, " PairwiseCiphers:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3618
    const/4 v2, 0x0

    .local v2, "pc":I
    :goto_3a4
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {v5}, Ljava/util/BitSet;->size()I

    move-result v5

    if-ge v2, v5, :cond_3ca

    .line 3619
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {v5, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v5

    if-eqz v5, :cond_3c7

    .line 3620
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3621
    sget-object v5, Landroid/net/wifi/WifiConfiguration$PairwiseCipher;->strings:[Ljava/lang/String;

    array-length v5, v5

    if-ge v2, v5, :cond_3c4

    .line 3622
    sget-object v5, Landroid/net/wifi/WifiConfiguration$PairwiseCipher;->strings:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3c7

    .line 3624
    :cond_3c4
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3618
    :cond_3c7
    :goto_3c7
    add-int/lit8 v2, v2, 0x1

    goto :goto_3a4

    .line 3628
    .end local v2    # "pc":I
    :cond_3ca
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3629
    const-string v2, " GroupCiphers:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3630
    const/4 v2, 0x0

    .local v2, "gc":I
    :goto_3d3
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    invoke-virtual {v5}, Ljava/util/BitSet;->size()I

    move-result v5

    if-ge v2, v5, :cond_3f9

    .line 3631
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    invoke-virtual {v5, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v5

    if-eqz v5, :cond_3f6

    .line 3632
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3633
    sget-object v5, Landroid/net/wifi/WifiConfiguration$GroupCipher;->strings:[Ljava/lang/String;

    array-length v5, v5

    if-ge v2, v5, :cond_3f3

    .line 3634
    sget-object v5, Landroid/net/wifi/WifiConfiguration$GroupCipher;->strings:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3f6

    .line 3636
    :cond_3f3
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3630
    :cond_3f6
    :goto_3f6
    add-int/lit8 v2, v2, 0x1

    goto :goto_3d3

    .line 3640
    .end local v2    # "gc":I
    :cond_3f9
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3641
    const-string v2, " GroupMgmtCiphers:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3642
    const/4 v2, 0x0

    .local v2, "gmc":I
    :goto_402
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedGroupManagementCiphers:Ljava/util/BitSet;

    invoke-virtual {v5}, Ljava/util/BitSet;->size()I

    move-result v5

    if-ge v2, v5, :cond_428

    .line 3643
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedGroupManagementCiphers:Ljava/util/BitSet;

    invoke-virtual {v5, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v5

    if-eqz v5, :cond_425

    .line 3644
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3645
    sget-object v5, Landroid/net/wifi/WifiConfiguration$GroupMgmtCipher;->strings:[Ljava/lang/String;

    array-length v5, v5

    if-ge v2, v5, :cond_422

    .line 3646
    sget-object v5, Landroid/net/wifi/WifiConfiguration$GroupMgmtCipher;->strings:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_425

    .line 3648
    :cond_422
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3642
    :cond_425
    :goto_425
    add-int/lit8 v2, v2, 0x1

    goto :goto_402

    .line 3652
    .end local v2    # "gmc":I
    :cond_428
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3653
    const-string v2, " SuiteBCiphers:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3654
    const/4 v2, 0x0

    .local v2, "sbc":I
    :goto_431
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedSuiteBCiphers:Ljava/util/BitSet;

    invoke-virtual {v5}, Ljava/util/BitSet;->size()I

    move-result v5

    if-ge v2, v5, :cond_457

    .line 3655
    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->allowedSuiteBCiphers:Ljava/util/BitSet;

    invoke-virtual {v5, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v5

    if-eqz v5, :cond_454

    .line 3656
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3657
    sget-object v5, Landroid/net/wifi/WifiConfiguration$SuiteBCipher;->strings:[Ljava/lang/String;

    array-length v5, v5

    if-ge v2, v5, :cond_451

    .line 3658
    sget-object v5, Landroid/net/wifi/WifiConfiguration$SuiteBCipher;->strings:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_454

    .line 3660
    :cond_451
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3654
    :cond_454
    :goto_454
    add-int/lit8 v2, v2, 0x1

    goto :goto_431

    .line 3664
    .end local v2    # "sbc":I
    :cond_457
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " PSK/SAE: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3665
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    if-eqz v2, :cond_469

    .line 3666
    const/16 v2, 0x2a

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3669
    :cond_469
    const-string v2, "\nSecurityParams List:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3670
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    new-instance v5, Landroid/net/wifi/WifiConfiguration$$ExternalSyntheticLambda4;

    invoke-direct {v5, v1}, Landroid/net/wifi/WifiConfiguration$$ExternalSyntheticLambda4;-><init>(Ljava/lang/StringBuilder;)V

    invoke-interface {v2, v5}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 3672
    const-string v2, "\nEnterprise config:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3673
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 3675
    const-string v2, "IP config:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3676
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3678
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4a7

    .line 3679
    const-string v2, " networkSelectionBSSID="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    .line 3680
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object v5

    .line 3679
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3682
    :cond_4a7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 3683
    .local v5, "now_ms":J
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableTime()J

    move-result-wide v10

    const-wide/16 v12, -0x1

    cmp-long v2, v10, v12

    const-string v10, "sec "

    const-wide/16 v14, 0x3e8

    if-eqz v2, :cond_4e3

    .line 3685
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3686
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableTime()J

    move-result-wide v16

    sub-long v16, v5, v16

    .line 3687
    .local v16, "diff":J
    cmp-long v2, v16, v7

    if-gtz v2, :cond_4d0

    .line 3688
    const-string v2, " blackListed since <incorrect>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4e3

    .line 3690
    :cond_4d0
    const-string v2, " blackListed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    div-long v18, v16, v14

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3693
    .end local v16    # "diff":J
    :cond_4e3
    :goto_4e3
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableEndTime()J

    move-result-wide v16

    cmp-long v2, v16, v12

    if-eqz v2, :cond_514

    .line 3695
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3696
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableEndTime()J

    move-result-wide v11

    sub-long/2addr v11, v5

    .line 3697
    .local v11, "diff":J
    cmp-long v2, v11, v7

    if-gtz v2, :cond_501

    .line 3698
    const-string v2, " blockListed remaining time <incorrect>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_514

    .line 3700
    :cond_501
    const-string v2, " blocklist end in: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    div-long v13, v11, v14

    invoke-static {v13, v14}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3701
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3704
    .end local v11    # "diff":J
    :cond_514
    :goto_514
    iget v2, v0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    if-eqz v2, :cond_523

    const-string v2, " cuid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v10, v0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3705
    :cond_523
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    if-eqz v2, :cond_532

    const-string v2, " cname="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v10, v0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3706
    :cond_532
    iget v2, v0, Landroid/net/wifi/WifiConfiguration;->lastUpdateUid:I

    if-eqz v2, :cond_541

    const-string v2, " luid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v10, v0, Landroid/net/wifi/WifiConfiguration;->lastUpdateUid:I

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3707
    :cond_541
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->lastUpdateName:Ljava/lang/String;

    if-eqz v2, :cond_550

    const-string v2, " lname="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v10, v0, Landroid/net/wifi/WifiConfiguration;->lastUpdateName:Ljava/lang/String;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3708
    :cond_550
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->updateIdentifier:Ljava/lang/String;

    if-eqz v2, :cond_55f

    const-string v2, " updateIdentifier="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v10, v0, Landroid/net/wifi/WifiConfiguration;->updateIdentifier:Ljava/lang/String;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3709
    :cond_55f
    const-string v2, " lcuid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v10, v0, Landroid/net/wifi/WifiConfiguration;->lastConnectUid:I

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3710
    const-string v2, " allowAutojoin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v10, v0, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 3711
    const-string v2, " mAllowedAutoJoinInAdvancedProtection="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v10, v0, Landroid/net/wifi/WifiConfiguration;->mAllowedAutoJoinInAdvancedProtection:Z

    .line 3712
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 3713
    const-string v2, " noInternetAccessExpected="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v10, v0, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 3714
    const-string v2, " mostRecentlyConnected="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v10, v0, Landroid/net/wifi/WifiConfiguration;->isMostRecentlyConnected:Z

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 3716
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3718
    iget-wide v10, v0, Landroid/net/wifi/WifiConfiguration;->lastConnected:J

    cmp-long v2, v10, v7

    if-eqz v2, :cond_5b4

    .line 3719
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3720
    const-string v2, "lastConnected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v10, v0, Landroid/net/wifi/WifiConfiguration;->lastConnected:J

    invoke-static {v10, v11}, Landroid/net/wifi/WifiConfiguration;->logTimeOfDay(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3721
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3723
    :cond_5b4
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3724
    iget-wide v10, v0, Landroid/net/wifi/WifiConfiguration;->lastUpdated:J

    cmp-long v2, v10, v7

    if-eqz v2, :cond_5d2

    .line 3725
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3726
    const-string v2, "lastUpdated: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v7, v0, Landroid/net/wifi/WifiConfiguration;->lastUpdated:J

    invoke-static {v7, v8}, Landroid/net/wifi/WifiConfiguration;->logTimeOfDay(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3727
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3729
    :cond_5d2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3730
    const-string v2, "numRebootsSinceLastUse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v7, v0, Landroid/net/wifi/WifiConfiguration;->numRebootsSinceLastUse:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3731
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    if-eqz v2, :cond_60b

    .line 3732
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5f2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_60b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 3733
    .local v7, "key":Ljava/lang/String;
    const-string v8, " linked: "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3734
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3735
    .end local v7    # "key":Ljava/lang/String;
    goto :goto_5f2

    .line 3737
    :cond_60b
    const-string v2, "recentFailure: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "Association Rejection code: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    .line 3738
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$RecentFailure;->getAssociationStatus()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", last update time: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    .line 3739
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$RecentFailure;->getLastUpdateTimeSinceBootMillis()J

    move-result-wide v7

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3740
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->mBssidAllowlist:Ljava/util/List;

    if-eqz v2, :cond_65f

    .line 3741
    const-string v2, "bssidAllowList: ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3742
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->mBssidAllowlist:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_643
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_659

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/MacAddress;

    .line 3743
    .local v3, "bssid":Landroid/net/MacAddress;
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3744
    .end local v3    # "bssid":Landroid/net/MacAddress;
    goto :goto_643

    .line 3745
    :cond_659
    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_664

    .line 3747
    :cond_65f
    const-string v2, "bssidAllowlist unset"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3749
    :goto_664
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3750
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->mVendorData:Ljava/util/List;

    if-eqz v2, :cond_67f

    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->mVendorData:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_67f

    .line 3751
    const-string v2, "vendorData: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/net/wifi/WifiConfiguration;->mVendorData:Ljava/util/List;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_684

    .line 3753
    :cond_67f
    const-string v2, "vendorData unset"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3755
    :goto_684
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3756
    const-string v2, "IsDppConfigurator: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v0, Landroid/net/wifi/WifiConfiguration;->mIsDppConfigurator:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3757
    const-string v2, "HasEncryptedPreSharedKey: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->hasEncryptedPreSharedKey()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3758
    const-string v2, " setWifi7Enabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v0, Landroid/net/wifi/WifiConfiguration;->mWifi7Enabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3759
    const-string v2, " mIsAllowedToUpdateByOtherUsers="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v0, Landroid/net/wifi/WifiConfiguration;->mIsAllowedToUpdateByOtherUsers:Z

    .line 3760
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3761
    const-string v2, " mCreatorUserId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Landroid/net/wifi/WifiConfiguration;->mCreatorUserId:I

    .line 3762
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3763
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 9
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 4231
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4232
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->status:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4233
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mNetworkSelectionStatus:Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    invoke-virtual {v0, p1, p2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->writeToParcel(Landroid/os/Parcel;I)V

    .line 4234
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4235
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4236
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->apBand:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4237
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->apChannel:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4238
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4239
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4240
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->isHomeProviderNetwork:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4241
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->roamingConsortiumIds:[J

    array-length v0, v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4242
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->roamingConsortiumIds:[J

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_3d
    if-ge v3, v1, :cond_47

    aget-wide v4, v0, v3

    .line 4243
    .local v4, "roamingConsortiumId":J
    invoke-virtual {p1, v4, v5}, Landroid/os/Parcel;->writeLong(J)V

    .line 4242
    .end local v4    # "roamingConsortiumId":J
    add-int/lit8 v3, v3, 0x1

    goto :goto_3d

    .line 4245
    :cond_47
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4246
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    array-length v1, v0

    :goto_4f
    if-ge v2, v1, :cond_59

    aget-object v3, v0, v2

    .line 4247
    .local v3, "wepKey":Ljava/lang/String;
    invoke-virtual {p1, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4246
    .end local v3    # "wepKey":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_4f

    .line 4249
    :cond_59
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4250
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->priority:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4251
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->mDeletionPriority:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4252
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4253
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4254
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->updateIdentifier:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4256
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-static {p1, v0}, Landroid/net/wifi/WifiConfiguration;->writeBitSet(Landroid/os/Parcel;Ljava/util/BitSet;)V

    .line 4257
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-static {p1, v0}, Landroid/net/wifi/WifiConfiguration;->writeBitSet(Landroid/os/Parcel;Ljava/util/BitSet;)V

    .line 4258
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-static {p1, v0}, Landroid/net/wifi/WifiConfiguration;->writeBitSet(Landroid/os/Parcel;Ljava/util/BitSet;)V

    .line 4259
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-static {p1, v0}, Landroid/net/wifi/WifiConfiguration;->writeBitSet(Landroid/os/Parcel;Ljava/util/BitSet;)V

    .line 4260
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    invoke-static {p1, v0}, Landroid/net/wifi/WifiConfiguration;->writeBitSet(Landroid/os/Parcel;Ljava/util/BitSet;)V

    .line 4261
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedGroupManagementCiphers:Ljava/util/BitSet;

    invoke-static {p1, v0}, Landroid/net/wifi/WifiConfiguration;->writeBitSet(Landroid/os/Parcel;Ljava/util/BitSet;)V

    .line 4262
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedSuiteBCiphers:Ljava/util/BitSet;

    invoke-static {p1, v0}, Landroid/net/wifi/WifiConfiguration;->writeBitSet(Landroid/os/Parcel;Ljava/util/BitSet;)V

    .line 4264
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4265
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSecurityParamsList:Ljava/util/List;

    new-instance v1, Landroid/net/wifi/WifiConfiguration$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1, p2}, Landroid/net/wifi/WifiConfiguration$$ExternalSyntheticLambda3;-><init>(Landroid/os/Parcel;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 4267
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 4269
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpConfiguration:Landroid/net/IpConfiguration;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 4270
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->dhcpServer:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4271
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4272
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->validatedInternetAccess:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4273
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->isLegacyPasspointConfig:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4274
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4275
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4276
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4277
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4278
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4279
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4280
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4281
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->meteredHint:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4282
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsRepeaterEnabled:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4283
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4284
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->useExternalScores:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4285
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4286
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->lastConnectUid:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4287
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->lastUpdateUid:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4288
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4289
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->lastUpdateName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4290
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->numScorerOverride:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4291
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->numScorerOverrideAndSwitchedNetwork:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4292
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->numAssociation:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4293
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4294
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->numNoInternetAccessReports:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4295
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4296
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4297
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointManagementObjectTree:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4298
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$RecentFailure;->getAssociationStatus()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4299
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$RecentFailure;->getLastUpdateTimeSinceBootMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 4300
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mRandomizedMacAddress:Landroid/net/MacAddress;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 4301
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4302
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsSendDhcpHostnameEnabled:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4303
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->osu:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4304
    iget-wide v0, p0, Landroid/net/wifi/WifiConfiguration;->randomizedMacExpirationTimeMs:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 4305
    iget-wide v0, p0, Landroid/net/wifi/WifiConfiguration;->randomizedMacLastModifiedTimeMs:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 4306
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4307
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mPasspointUniqueId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4308
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4309
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4310
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mSubscriptionGroup:Landroid/os/ParcelUuid;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 4311
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mBssidAllowlist:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 4312
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsDppConfigurator:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4313
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mDppPrivateEcKey:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 4314
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mDppConnector:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 4315
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mDppCSignKey:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 4316
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mDppNetAccessKey:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 4317
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->isCurrentlyConnected:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4318
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsUserSelected:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4319
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mHasPreSharedKeyChanged:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4320
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKey:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 4321
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mEncryptedPreSharedKeyIv:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 4322
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIpProvisioningTimedOut:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4323
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->mVendorData:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 4324
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mWifi7Enabled:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4325
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mIsAllowedToUpdateByOtherUsers:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4326
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->persistentMacRandomizationSeed:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4327
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->mCreatorUserId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 4328
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->mAllowedAutoJoinInAdvancedProtection:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 4329
    return-void
.end method
