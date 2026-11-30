.class public Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;
.super Ljava/lang/Object;
.source "SupplicantStaNetworkHalHidlImpl.java"


# static fields
.field private static final GSM_AUTH_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

.field public static final ID_STRING_KEY_CONFIG_KEY:Ljava/lang/String; = "configKey"

.field public static final ID_STRING_KEY_CREATOR_UID:Ljava/lang/String; = "creatorUid"

.field public static final ID_STRING_KEY_FQDN:Ljava/lang/String; = "fqdn"

.field private static final UMTS_AUTH_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

.field private static final UMTS_AUTS_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;


# instance fields
.field private mAdvanceKeyMgmtFeatures:Ljava/util/BitSet;

.field private mBssid:[B

.field private final mContext:Landroid/content/Context;

.field private mEapAltSubjectMatch:Ljava/lang/String;

.field private mEapAnonymousIdentity:Ljava/util/ArrayList;

.field private mEapCACert:Ljava/lang/String;

.field private mEapCAPath:Ljava/lang/String;

.field private mEapClientCert:Ljava/lang/String;

.field private mEapDomainSuffixMatch:Ljava/lang/String;

.field private mEapEngine:Z

.field private mEapEngineID:Ljava/lang/String;

.field private mEapIdentity:Ljava/util/ArrayList;

.field private mEapMethod:I

.field private mEapPassword:Ljava/util/ArrayList;

.field private mEapPhase2Method:I

.field private mEapPrivateKeyId:Ljava/lang/String;

.field private mEapSubjectMatch:Ljava/lang/String;

.field private mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

.field private mISupplicantStaNetworkCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback;

.field private mIdStr:Ljava/lang/String;

.field private final mIfaceName:Ljava/lang/String;

.field private mKeyMgmtMask:I

.field private final mLock:Ljava/lang/Object;

.field private mNetworkId:I

.field private mOcsp:I

.field private mPsk:[B

.field private mPskPassphrase:Ljava/lang/String;

.field private mRequirePmf:Z

.field private mScanSsid:Z

.field private mSsid:Ljava/util/ArrayList;

.field private mVerboseLoggingEnabled:Z

.field private mWapiCertSuite:Ljava/lang/String;

.field private mWepKey:Ljava/util/ArrayList;

.field private mWepTxKeyIdx:I

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method public static synthetic $r8$lambda$2PoXvGqSEg4_KK9zaCYinEEKrcA(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getWepTxKeyIdx$21(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$2qYrQuWjFYot0ExoruMsrJB3ufo(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getEapMethod$24(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$2yVgWXcgHWVLOhQ9VMe4A-vqoLI(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;[B)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getBssid$2(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;[B)V

    return-void
.end method

.method public static synthetic $r8$lambda$AWrwmqAzrowfuvtW18-16A0AD9w(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getPskPassphrase$17(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Brm7urOVYf_lHgSaWPDOoWpMFd0(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getWepKey$20(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$D0flvN447g90Txqn7TbBhMywyrM(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getEapDomainSuffixMatch$37(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EvQvxh2AOhdnOe9tiKHE4SshfuQ(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getEapPrivateKeyId$32(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$G8q-WklMl5fWOBcQrkMBRkW_vk4(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getEapIdentity$26(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GgH7palz5roIULoP5YaiDVuSErU(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getEapEngineID$36(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HqixJ_72M2JUDXIenVKDMkLbySA(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getKeyMgmt_1_3$5(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$KIZn0JAK9Q8UxnuviEaO_bjK5DM(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getEapPhase2Method$25(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$OLv_kTjQcfrKQUGPVtGptVcKRfo(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getEapCACert$29(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$O_MLSbA_gbBW6fKI8Uf4-wssEfI(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getEapPassword$28(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PJ8mej1k3QK5RW4ph-RLmymIgW0(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getEapSubjectMatch$33(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Un-V8StS2PX7eI8DDFDwpxBlmVw(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getKeyMgmt$4(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Uqy8QRWSTo1S5DF9FYiCZW_ikYQ(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getWapiCertSuite$23(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VoR30BI4ZLYoKvnUlD3utMRGuF0(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getOcsp$39(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZdvPkIren4LZdE8KSlqHAEUfSjE(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getSsid$1(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_T8fpvy2LTVGgq9fDLrBUOO5Bx0(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getEapAnonymousIdentity$27(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_diR-BBTmsgi8UdSnkGUHLKkDi0(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getIdStr$38(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cOaBqlvXauXvwY13rTgjZf90g6A(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Z)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getScanSsid$3(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$eShVgcTCvVVqW6hJa8qcvARNmxs(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Z)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getRequirePmf$22(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$hO3mQfgRfpCeoG1gO24_yej_V3w(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getEapAltSubjectMatch$34(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kUb4B3rPFiC6eYKUVSEoO4wMmKc(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;[B)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getPsk$19(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;[B)V

    return-void
.end method

.method public static synthetic $r8$lambda$nEbbdypj3u7sYH_e1SMFRBV8aT4(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getEapClientCert$31(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$q8uKlJRj-lqkxk2yEttfXa8DPYU(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getId$0(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$xi1-pev7uLq4Or3eXeUST_wsk1Q(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Z)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getEapEngine$35(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$y76GlNxYW5YFt25fPAr7yi_f3Sc(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->lambda$getEapCAPath$30(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmIfaceName(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mIfaceName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;)Lcom/android/server/wifi/WifiMonitor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 79
    const-string v0, ":([0-9a-fA-F]+):([0-9a-fA-F]+)"

    .line 80
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->GSM_AUTH_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

    .line 85
    const-string v0, "^:([0-9a-fA-F]+):([0-9a-fA-F]+):([0-9a-fA-F]+)$"

    .line 86
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->UMTS_AUTH_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

    .line 91
    const-string v0, "^:([0-9a-fA-F]+)$"

    .line 92
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->UMTS_AUTS_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;Ljava/lang/String;Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/WifiGlobals;Ljava/util/BitSet;)V
    .registers 8

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 102
    iput-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mVerboseLoggingEnabled:Z

    .line 143
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    .line 144
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mContext:Landroid/content/Context;

    .line 145
    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mIfaceName:Ljava/lang/String;

    .line 146
    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 147
    iput-object p5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 148
    iput-object p6, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mAdvanceKeyMgmtFeatures:Ljava/util/BitSet;

    return-void
.end method

.method private addFastTransitionFlags(Ljava/util/BitSet;)Ljava/util/BitSet;
    .registers 4

    .line 3783
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3784
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f020081

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    if-nez p0, :cond_16

    .line 3786
    monitor-exit v0

    return-object p1

    :catchall_14
    move-exception p0

    goto :goto_34

    .line 3788
    :cond_16
    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/BitSet;

    const/4 v1, 0x1

    .line 3789
    invoke-virtual {p1, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-eqz v1, :cond_27

    const/4 v1, 0x6

    .line 3790
    invoke-virtual {p0, v1}, Ljava/util/BitSet;->set(I)V

    :cond_27
    const/4 v1, 0x2

    .line 3792
    invoke-virtual {p1, v1}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    if-eqz p1, :cond_32

    const/4 p1, 0x7

    .line 3793
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    .line 3795
    :cond_32
    monitor-exit v0

    return-object p0

    .line 3796
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_14

    throw p0
.end method

.method private addPskSaeUpgradableTypeFlagsIfSupported(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;)Ljava/util/BitSet;
    .registers 6

    .line 3853
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x2

    .line 3854
    :try_start_4
    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 3855
    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_4d

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 3856
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x40

    if-ne v1, v2, :cond_2b

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    const-string v1, "[0-9A-Fa-f]{64}"

    .line 3857
    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4d

    goto :goto_2b

    :catchall_29
    move-exception p0

    goto :goto_4f

    :cond_2b
    :goto_2b
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 3858
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeUpgradeOffloadEnabled()Z

    move-result p1

    if-nez p1, :cond_34

    goto :goto_4d

    .line 3861
    :cond_34
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_2StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;

    move-result-object p0

    if-nez p0, :cond_3c

    .line 3863
    monitor-exit v0

    return-object p2

    .line 3866
    :cond_3c
    invoke-virtual {p2}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/BitSet;

    const/4 p1, 0x1

    .line 3867
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    const/16 p1, 0x8

    .line 3868
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    .line 3869
    monitor-exit v0

    return-object p0

    .line 3859
    :cond_4d
    :goto_4d
    monitor-exit v0

    return-object p2

    .line 3870
    :goto_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_4 .. :try_end_50} :catchall_29

    throw p0
.end method

.method private addSha256KeyMgmtFlags(Ljava/util/BitSet;)Ljava/util/BitSet;
    .registers 4

    .line 3815
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3816
    :try_start_3
    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/BitSet;

    .line 3819
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_2StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;

    move-result-object p0

    if-nez p0, :cond_13

    .line 3822
    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception p0

    goto :goto_2d

    :cond_13
    const/4 p0, 0x1

    .line 3825
    invoke-virtual {p1, p0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 p0, 0xb

    .line 3826
    invoke-virtual {v1, p0}, Ljava/util/BitSet;->set(I)V

    :cond_1f
    const/4 p0, 0x2

    .line 3828
    invoke-virtual {p1, p0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    if-eqz p0, :cond_2b

    const/16 p0, 0xc

    .line 3829
    invoke-virtual {v1, p0}, Ljava/util/BitSet;->set(I)V

    .line 3831
    :cond_2b
    monitor-exit v0

    return-object v1

    .line 3832
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_11

    throw p0
.end method

.method private checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z
    .registers 5

    .line 3763
    const-string v0, "Can\'t call "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3764
    :try_start_5
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    if-nez p0, :cond_24

    .line 3765
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", ISupplicantStaNetwork is null"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 3766
    monitor-exit v1

    return p0

    :catchall_22
    move-exception p0

    goto :goto_27

    :cond_24
    const/4 p0, 0x1

    .line 3768
    monitor-exit v1

    return p0

    .line 3769
    :goto_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_22

    throw p0
.end method

.method private checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z
    .registers 7

    .line 3714
    const-string v0, "ISupplicantStaNetwork."

    const-string v1, "ISupplicantStaNetwork."

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 3715
    :try_start_7
    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-eqz v3, :cond_2b

    .line 3716
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 3717
    monitor-exit v2

    return p0

    :catchall_29
    move-exception p0

    goto :goto_4a

    .line 3719
    :cond_2b
    iget-boolean p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_47

    .line 3720
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getTag()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " succeeded"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_47
    const/4 p0, 0x1

    .line 3722
    monitor-exit v2

    return p0

    .line 3724
    :goto_4a
    monitor-exit v2
    :try_end_4b
    .catchall {:try_start_7 .. :try_end_4b} :catchall_29

    throw p0
.end method

.method private checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Ljava/lang/String;)Z
    .registers 7

    .line 3734
    const-string v0, "ISupplicantStaNetwork."

    const-string v1, "ISupplicantStaNetwork."

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 3735
    :try_start_7
    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;->code:I

    if-eqz v3, :cond_29

    .line 3737
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 3738
    monitor-exit v2

    return p0

    :catchall_27
    move-exception p0

    goto :goto_46

    .line 3740
    :cond_29
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_43

    .line 3741
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " succeeded"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_43
    const/4 p0, 0x1

    .line 3743
    monitor-exit v2

    return p0

    .line 3745
    :goto_46
    monitor-exit v2
    :try_end_47
    .catchall {:try_start_7 .. :try_end_47} :catchall_27

    throw p0
.end method

.method public static createNetworkExtra(Ljava/util/Map;)Ljava/lang/String;
    .registers 5

    .line 3893
    const-string v0, "Unable to serialize networkExtra: "

    const-string v1, "SupplicantStaNetworkHal"

    const/4 v2, 0x0

    :try_start_5
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v3, "UTF-8"

    invoke-static {p0, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_14} :catch_17
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_5 .. :try_end_14} :catch_15

    return-object p0

    :catch_15
    move-exception p0

    goto :goto_19

    :catch_17
    move-exception p0

    goto :goto_2d

    .line 3898
    :goto_19
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 3895
    :goto_2d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method

.method private enableSuiteBEapOpenSslCiphers()Z
    .registers 5

    .line 1685
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1687
    :try_start_3
    const-string v1, "setEapOpenSslCiphers"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_34

    .line 1692
    :cond_10
    :try_start_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_2StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 1697
    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;->enableSuiteBEapOpenSslCiphers()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v1

    .line 1698
    const-string v3, "setEapOpenSslCiphers"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_20} :catch_22
    .catchall {:try_start_10 .. :try_end_20} :catchall_e

    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_e

    return p0

    :catch_22
    move-exception v1

    goto :goto_2d

    .line 1700
    :cond_24
    :try_start_24
    const-string v1, "SupplicantStaNetworkHal"

    const-string v3, "Supplicant HAL version does not support setEapOpenSslCiphers"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_2b} :catch_22
    .catchall {:try_start_24 .. :try_end_2b} :catchall_e

    .line 1701
    :try_start_2b
    monitor-exit v0

    return v2

    .line 1704
    :goto_2d
    const-string v3, "setEapOpenSslCiphers"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1705
    monitor-exit v0

    return v2

    .line 1707
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_2b .. :try_end_35} :catchall_e

    throw p0
.end method

.method private enableTlsSuiteBEapPhase1Param(Z)Z
    .registers 5

    .line 1658
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1660
    :try_start_3
    const-string v1, "setEapPhase1Params"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_34

    .line 1665
    :cond_10
    :try_start_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_2StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 1670
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;->enableTlsSuiteBEapPhase1Param(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1671
    const-string v1, "setEapPhase1Params"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_20} :catch_22
    .catchall {:try_start_10 .. :try_end_20} :catchall_e

    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_e

    return p0

    :catch_22
    move-exception p1

    goto :goto_2d

    .line 1673
    :cond_24
    :try_start_24
    const-string p1, "SupplicantStaNetworkHal"

    const-string v1, "Supplicant HAL version does not support setEapPhase1Params"

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_2b} :catch_22
    .catchall {:try_start_24 .. :try_end_2b} :catchall_e

    .line 1674
    :try_start_2b
    monitor-exit v0

    return v2

    .line 1677
    :goto_2d
    const-string v1, "setEapPhase1Params"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1678
    monitor-exit v0

    return v2

    .line 1680
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_2b .. :try_end_35} :catchall_e

    throw p0
.end method

.method private getBssid()Z
    .registers 6

    .line 2226
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2228
    :try_start_3
    const-string v1, "getBssid"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2230
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2231
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda5;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getBssid(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getBssidCallback;)V

    .line 2240
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 2242
    const-string v3, "getBssid"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2243
    monitor-exit v0

    return v2

    .line 2245
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getEapAltSubjectMatch()Z
    .registers 6

    .line 3058
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3060
    :try_start_3
    const-string v1, "getEapAltSubjectMatch"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 3062
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3063
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda16;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getEapAltSubjectMatch(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapAltSubjectMatchCallback;)V

    .line 3072
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 3074
    const-string v3, "getEapAltSubjectMatch"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3075
    monitor-exit v0

    return v2

    .line 3077
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getEapAnonymousIdentity()Z
    .registers 6

    .line 2877
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2879
    :try_start_3
    const-string v1, "getEapAnonymousIdentity"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2881
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2882
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda9;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getEapAnonymousIdentity(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapAnonymousIdentityCallback;)V

    .line 2891
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 2893
    const-string v3, "getEapAnonymousIdentity"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2894
    monitor-exit v0

    return v2

    .line 2896
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getEapCACert()Z
    .registers 6

    .line 2940
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2942
    :try_start_3
    const-string v1, "getEapCACert"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2944
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2945
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda13;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getEapCACert(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapCACertCallback;)V

    .line 2953
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 2955
    const-string v3, "getEapCACert"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2956
    monitor-exit v0

    return v2

    .line 2958
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getEapCAPath()Z
    .registers 6

    .line 2963
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2965
    :try_start_3
    const-string v1, "getEapCAPath"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2967
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2968
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda23;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda23;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getEapCAPath(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapCAPathCallback;)V

    .line 2976
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 2978
    const-string v3, "getEapCAPath"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2979
    monitor-exit v0

    return v2

    .line 2981
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getEapClientCert()Z
    .registers 6

    .line 2986
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2988
    :try_start_3
    const-string v1, "getEapClientCert"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2990
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2991
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda11;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getEapClientCert(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapClientCertCallback;)V

    .line 3000
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 3002
    const-string v3, "getEapClientCert"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3003
    monitor-exit v0

    return v2

    .line 3005
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getEapDomainSuffixMatch()Z
    .registers 6

    .line 3129
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3131
    :try_start_3
    const-string v1, "getEapDomainSuffixMatch"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 3133
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3134
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda10;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getEapDomainSuffixMatch(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapDomainSuffixMatchCallback;)V

    .line 3143
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 3145
    const-string v3, "getEapDomainSuffixMatch"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3146
    monitor-exit v0

    return v2

    .line 3148
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getEapEngine()Z
    .registers 6

    .line 3082
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3084
    :try_start_3
    const-string v1, "getEapEngine"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 3086
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3087
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda7;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getEapEngine(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapEngineCallback;)V

    .line 3096
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 3098
    const-string v3, "getEapEngine"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3099
    monitor-exit v0

    return v2

    .line 3101
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getEapEngineID()Z
    .registers 6

    .line 3106
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3108
    :try_start_3
    const-string v1, "getEapEngineID"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 3110
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3111
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda20;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda20;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getEapEngineID(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapEngineIDCallback;)V

    .line 3119
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 3121
    const-string v3, "getEapEngineID"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3122
    monitor-exit v0

    return v2

    .line 3124
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getEapIdentity()Z
    .registers 6

    .line 2853
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2855
    :try_start_3
    const-string v1, "getEapIdentity"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2857
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2858
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getEapIdentity(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapIdentityCallback;)V

    .line 2867
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 2869
    const-string v3, "getEapIdentity"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2870
    monitor-exit v0

    return v2

    .line 2872
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getEapMethod()Z
    .registers 6

    .line 2805
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2807
    :try_start_3
    const-string v1, "getEapMethod"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2809
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2810
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda17;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getEapMethod(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapMethodCallback;)V

    .line 2819
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 2821
    const-string v3, "getEapMethod"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2822
    monitor-exit v0

    return v2

    .line 2824
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getEapPassword()Z
    .registers 6

    .line 2916
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2918
    :try_start_3
    const-string v1, "getEapPassword"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2920
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2921
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda24;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda24;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getEapPassword(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapPasswordCallback;)V

    .line 2930
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 2932
    const-string v3, "getEapPassword"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2933
    monitor-exit v0

    return v2

    .line 2935
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getEapPhase2Method()Z
    .registers 6

    .line 2829
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2831
    :try_start_3
    const-string v1, "getEapPhase2Method"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2833
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2834
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda14;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getEapPhase2Method(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapPhase2MethodCallback;)V

    .line 2843
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 2845
    const-string v3, "getEapPhase2Method"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2846
    monitor-exit v0

    return v2

    .line 2848
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getEapPrivateKeyId()Z
    .registers 6

    .line 3010
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3012
    :try_start_3
    const-string v1, "getEapPrivateKeyId"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 3014
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3015
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda27;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda27;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getEapPrivateKeyId(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapPrivateKeyIdCallback;)V

    .line 3024
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 3026
    const-string v3, "getEapPrivateKeyId"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3027
    monitor-exit v0

    return v2

    .line 3029
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getEapSubjectMatch()Z
    .registers 6

    .line 3034
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3036
    :try_start_3
    const-string v1, "getEapSubjectMatch"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 3038
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3039
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda19;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getEapSubjectMatch(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getEapSubjectMatchCallback;)V

    .line 3048
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 3050
    const-string v3, "getEapSubjectMatch"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3051
    monitor-exit v0

    return v2

    .line 3053
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getId()Z
    .registers 6

    .line 1394
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1396
    :try_start_3
    const-string v1, "getId"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 1398
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 1399
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda6;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantNetwork;->getId(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantNetwork$getIdCallback;)V

    .line 1407
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 1409
    const-string v3, "getId"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1410
    monitor-exit v0

    return v2

    .line 1412
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getIdStr()Z
    .registers 6

    .line 3153
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3155
    :try_start_3
    const-string v1, "getIdStr"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 3157
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3158
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getIdStr(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getIdStrCallback;)V

    .line 3166
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 3168
    const-string v3, "getIdStr"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3169
    monitor-exit v0

    return v2

    .line 3171
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getKeyMgmt()Z
    .registers 6

    .line 2274
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2276
    :try_start_3
    const-string v1, "getKeyMgmt"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_3f

    .line 2277
    :cond_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 2278
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getKeyMgmt_1_3()Z

    move-result p0

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_e

    return p0

    .line 2281
    :cond_1c
    :try_start_1c
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2282
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda21;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda21;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getKeyMgmt(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getKeyMgmtCallback;)V

    .line 2291
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_35} :catch_37
    .catchall {:try_start_1c .. :try_end_35} :catchall_e

    :try_start_35
    monitor-exit v0

    return p0

    :catch_37
    move-exception v1

    .line 2293
    const-string v3, "getKeyMgmt"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2294
    monitor-exit v0

    return v2

    .line 2297
    :goto_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_35 .. :try_end_40} :catchall_e

    throw p0
.end method

.method private getKeyMgmt_1_3()Z
    .registers 6

    .line 2301
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 2305
    :try_start_4
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v2
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_8} :catch_27
    .catchall {:try_start_4 .. :try_end_8} :catchall_c

    if-nez v2, :cond_e

    .line 2306
    :try_start_a
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_c

    return v1

    :catchall_c
    move-exception p0

    goto :goto_2f

    .line 2307
    :cond_e
    :try_start_e
    new-instance v3, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v3, v4}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2308
    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v2, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->getKeyMgmt_1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork$getKeyMgmt_1_3Callback;)V

    .line 2317
    iget-object v2, v3, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_25} :catch_27
    .catchall {:try_start_e .. :try_end_25} :catchall_c

    :try_start_25
    monitor-exit v0

    return p0

    :catch_27
    move-exception v2

    .line 2319
    const-string v3, "getKeyMgmt_1_3"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2320
    monitor-exit v0

    return v1

    .line 2322
    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_25 .. :try_end_30} :catchall_c

    throw p0
.end method

.method private getOcsp()Z
    .registers 6

    .line 3571
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3573
    :try_start_3
    const-string v1, "getOcsp"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_41

    .line 3578
    :cond_10
    :try_start_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v1

    if-eqz v1, :cond_31

    .line 3580
    new-instance v3, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v3, v4}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3581
    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda8;

    invoke-direct {v4, p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->getOcsp(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork$getOcspCallback;)V

    .line 3608
    iget-object v1, v3, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_2d} :catch_2f
    .catchall {:try_start_10 .. :try_end_2d} :catchall_e

    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_e

    return p0

    :catch_2f
    move-exception v1

    goto :goto_3a

    .line 3610
    :cond_31
    :try_start_31
    const-string v1, "SupplicantStaNetworkHal"

    const-string v3, "Cannot get ISupplicantStaNetwork V1.3"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_38} :catch_2f
    .catchall {:try_start_31 .. :try_end_38} :catchall_e

    .line 3611
    :try_start_38
    monitor-exit v0

    return v2

    .line 3614
    :goto_3a
    const-string v3, "getOcsp"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3615
    monitor-exit v0

    return v2

    .line 3617
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_38 .. :try_end_42} :catchall_e

    throw p0
.end method

.method private getPsk()Z
    .registers 6

    .line 2678
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2680
    :try_start_3
    const-string v1, "getPsk"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2682
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2683
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda25;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda25;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getPsk(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getPskCallback;)V

    .line 2691
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 2693
    const-string v3, "getPsk"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2694
    monitor-exit v0

    return v2

    .line 2696
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getPskPassphrase()Z
    .registers 6

    .line 2623
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2625
    :try_start_3
    const-string v1, "getPskPassphrase"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2627
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2628
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda18;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getPskPassphrase(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getPskPassphraseCallback;)V

    .line 2637
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 2639
    const-string v3, "getPskPassphrase"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2640
    monitor-exit v0

    return v2

    .line 2642
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getRequirePmf()Z
    .registers 6

    .line 2749
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2751
    :try_start_3
    const-string v1, "getRequirePmf"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2753
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2754
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda15;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getRequirePmf(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getRequirePmfCallback;)V

    .line 2763
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 2765
    const-string v3, "getRequirePmf"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2766
    monitor-exit v0

    return v2

    .line 2768
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getScanSsid()Z
    .registers 6

    .line 2250
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2252
    :try_start_3
    const-string v1, "getScanSsid"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2254
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2255
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getScanSsid(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getScanSsidCallback;)V

    .line 2264
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 2266
    const-string v3, "getScanSsid"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2267
    monitor-exit v0

    return v2

    .line 2269
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getSsid()Z
    .registers 6

    .line 2202
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2204
    :try_start_3
    const-string v1, "getSsid"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2206
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2207
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda12;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getSsid(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getSsidCallback;)V

    .line 2216
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 2218
    const-string v3, "getSsid"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2219
    monitor-exit v0

    return v2

    .line 2221
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getTag()Ljava/lang/String;
    .registers 3

    .line 3706
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SupplicantStaNetworkHal["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getV1_2StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;
    .registers 2

    .line 821
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 822
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getSupplicantStaNetworkForV1_2Mockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_9
    move-exception p0

    .line 823
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method private getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;
    .registers 2

    .line 827
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 828
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getSupplicantStaNetworkForV1_3Mockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_9
    move-exception p0

    .line 829
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method private getV1_4StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;
    .registers 2

    .line 833
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 834
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getSupplicantStaNetworkForV1_4Mockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_9
    move-exception p0

    .line 835
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method private getWapiCertSuite()Z
    .registers 6

    .line 2773
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2775
    :try_start_3
    const-string v1, "getWapiCertSuite"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_41

    .line 2779
    :cond_10
    :try_start_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v1

    if-eqz v1, :cond_31

    .line 2781
    new-instance v3, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v3, v4}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2782
    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda26;

    invoke-direct {v4, p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda26;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->getWapiCertSuite(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork$getWapiCertSuiteCallback;)V

    .line 2791
    iget-object v1, v3, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_2d} :catch_2f
    .catchall {:try_start_10 .. :try_end_2d} :catchall_e

    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_e

    return p0

    :catch_2f
    move-exception v1

    goto :goto_3a

    .line 2793
    :cond_31
    :try_start_31
    const-string v1, "SupplicantStaNetworkHal"

    const-string v3, "Cannot get ISupplicantStaNetwork V1.3"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_38} :catch_2f
    .catchall {:try_start_31 .. :try_end_38} :catchall_e

    .line 2794
    :try_start_38
    monitor-exit v0

    return v2

    .line 2797
    :goto_3a
    const-string v3, "getWapiCertSuite"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2798
    monitor-exit v0

    return v2

    .line 2800
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_38 .. :try_end_42} :catchall_e

    throw p0
.end method

.method private getWepKey(I)Z
    .registers 7

    .line 2701
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2703
    :try_start_3
    const-string v1, "keyIdx"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2705
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2706
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, p1, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getWepKey(ILcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getWepKeyCallback;)V

    .line 2715
    iget-object p1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception p1

    .line 2717
    const-string v1, "keyIdx"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2718
    monitor-exit v0

    return v2

    .line 2720
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private getWepTxKeyIdx()Z
    .registers 6

    .line 2725
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2727
    :try_start_3
    const-string v1, "getWepTxKeyIdx"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 2729
    :cond_10
    :try_start_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 2730
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    new-instance v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda22;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$$ExternalSyntheticLambda22;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->getWepTxKeyIdx(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$getWepTxKeyIdxCallback;)V

    .line 2739
    iget-object v1, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_2b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    :catch_2b
    move-exception v1

    .line 2741
    const-string v3, "getWepTxKeyIdx"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2742
    monitor-exit v0

    return v2

    .line 2744
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_e

    throw p0
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 6

    .line 3773
    const-string v0, "ISupplicantStaNetwork."

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 3774
    :try_start_6
    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    .line 3775
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with exception"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3776
    monitor-exit v1

    return-void

    :catchall_20
    move-exception p0

    monitor-exit v1
    :try_end_22
    .catchall {:try_start_6 .. :try_end_22} :catchall_20

    throw p0
.end method

.method private synthetic lambda$getBssid$2(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;[B)V
    .registers 5

    .line 2233
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2234
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2235
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mBssid:[B

    return-void

    .line 2237
    :cond_16
    const-string p1, "getBssid"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getEapAltSubjectMatch$34(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 5

    .line 3065
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3066
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 3067
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapAltSubjectMatch:Ljava/lang/String;

    return-void

    .line 3069
    :cond_16
    const-string p1, "getEapAltSubjectMatch"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getEapAnonymousIdentity$27(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 2884
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2885
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2886
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapAnonymousIdentity:Ljava/util/ArrayList;

    return-void

    .line 2888
    :cond_16
    const-string p1, "getEapAnonymousIdentity"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getEapCACert$29(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 5

    .line 2946
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2947
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2948
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapCACert:Ljava/lang/String;

    return-void

    .line 2950
    :cond_16
    const-string p1, "getEapCACert"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getEapCAPath$30(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 5

    .line 2969
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2970
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2971
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapCAPath:Ljava/lang/String;

    return-void

    .line 2973
    :cond_16
    const-string p1, "getEapCAPath"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getEapClientCert$31(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 5

    .line 2993
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2994
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2995
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapClientCert:Ljava/lang/String;

    return-void

    .line 2997
    :cond_16
    const-string p1, "getEapClientCert"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getEapDomainSuffixMatch$37(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 5

    .line 3136
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3137
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 3138
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapDomainSuffixMatch:Ljava/lang/String;

    return-void

    .line 3140
    :cond_16
    const-string p1, "getEapDomainSuffixMatch"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getEapEngine$35(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Z)V
    .registers 5

    .line 3089
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3090
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 3091
    iput-boolean p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapEngine:Z

    return-void

    .line 3093
    :cond_16
    const-string p1, "getEapEngine"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getEapEngineID$36(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 5

    .line 3112
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3113
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 3114
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapEngineID:Ljava/lang/String;

    return-void

    .line 3116
    :cond_16
    const-string p1, "getEapEngineID"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getEapIdentity$26(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 2860
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2861
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2862
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapIdentity:Ljava/util/ArrayList;

    return-void

    .line 2864
    :cond_16
    const-string p1, "getEapIdentity"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getEapMethod$24(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 5

    .line 2812
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2813
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2814
    iput p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapMethod:I

    return-void

    .line 2816
    :cond_16
    const-string p1, "getEapMethod"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getEapPassword$28(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 2923
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2924
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2925
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapPassword:Ljava/util/ArrayList;

    return-void

    .line 2927
    :cond_16
    const-string p1, "getEapPassword"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getEapPhase2Method$25(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 5

    .line 2836
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2837
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2838
    iput p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapPhase2Method:I

    return-void

    .line 2840
    :cond_16
    const-string p1, "getEapPhase2Method"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getEapPrivateKeyId$32(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 5

    .line 3017
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3018
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 3019
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapPrivateKeyId:Ljava/lang/String;

    return-void

    .line 3021
    :cond_16
    const-string p1, "getEapPrivateKeyId"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getEapSubjectMatch$33(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 5

    .line 3041
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3042
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 3043
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapSubjectMatch:Ljava/lang/String;

    return-void

    .line 3045
    :cond_16
    const-string p1, "getEapSubjectMatch"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getId$0(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 5

    .line 1400
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 1401
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 1402
    iput p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mNetworkId:I

    return-void

    .line 1404
    :cond_16
    const-string p1, "getId"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getIdStr$38(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 5

    .line 3159
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3160
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 3161
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mIdStr:Ljava/lang/String;

    return-void

    .line 3163
    :cond_16
    const-string p1, "getIdStr"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getKeyMgmt$4(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 5

    .line 2284
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2285
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2286
    iput p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mKeyMgmtMask:I

    return-void

    .line 2288
    :cond_16
    const-string p1, "getKeyMgmt"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getKeyMgmt_1_3$5(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 5

    .line 2310
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2311
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2312
    iput p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mKeyMgmtMask:I

    return-void

    .line 2314
    :cond_16
    const-string p1, "getKeyMgmt_1_3"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getOcsp$39(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 7

    .line 3583
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_8

    move v0, v2

    goto :goto_9

    :cond_8
    move v0, v1

    :goto_9
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3584
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_3c

    .line 3585
    iput v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mOcsp:I

    if-eq p3, v2, :cond_39

    const/4 p1, 0x2

    if-eq p3, p1, :cond_36

    const/4 p1, 0x3

    if-eq p3, p1, :cond_33

    .line 3601
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Invalid HAL OCSP value "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantStaNetworkHal"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3597
    :cond_33
    iput p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mOcsp:I

    return-void

    .line 3593
    :cond_36
    iput p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mOcsp:I

    return-void

    .line 3589
    :cond_39
    iput v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mOcsp:I

    return-void

    .line 3605
    :cond_3c
    const-string p1, "getOcsp"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getPsk$19(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;[B)V
    .registers 5

    .line 2684
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2685
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2686
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mPsk:[B

    return-void

    .line 2688
    :cond_16
    const-string p1, "getPsk"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getPskPassphrase$17(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 5

    .line 2630
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2631
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2632
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mPskPassphrase:Ljava/lang/String;

    return-void

    .line 2634
    :cond_16
    const-string p1, "getPskPassphrase"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getRequirePmf$22(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Z)V
    .registers 5

    .line 2756
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2757
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2758
    iput-boolean p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mRequirePmf:Z

    return-void

    .line 2760
    :cond_16
    const-string p1, "getRequirePmf"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getScanSsid$3(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Z)V
    .registers 5

    .line 2257
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2258
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2259
    iput-boolean p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mScanSsid:Z

    return-void

    .line 2261
    :cond_16
    const-string p1, "getScanSsid"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getSsid$1(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 2209
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2210
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2211
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mSsid:Ljava/util/ArrayList;

    return-void

    .line 2213
    :cond_16
    const-string p1, "getSsid"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getWapiCertSuite$23(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)V
    .registers 5

    .line 2784
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2785
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2786
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWapiCertSuite:Ljava/lang/String;

    return-void

    .line 2788
    :cond_16
    const-string p1, "getWapiCertSuite"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getWepKey$20(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 2708
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2709
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2710
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWepKey:Ljava/util/ArrayList;

    return-void

    .line 2712
    :cond_16
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "keyIdx,  failed: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->debugMessage:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantStaNetworkHal"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private synthetic lambda$getWepTxKeyIdx$21(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 5

    .line 2732
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 2733
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2734
    iput p3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWepTxKeyIdx:I

    return-void

    .line 2736
    :cond_16
    const-string p1, "getWepTxKeyIdx"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private loadWifiEnterpriseConfig(Ljava/lang/String;Landroid/net/wifi/WifiEnterpriseConfig;)Z
    .registers 6

    .line 538
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p1

    const/4 v0, 0x0

    if-nez p2, :cond_b

    .line 539
    :try_start_6
    monitor-exit p1

    return v0

    :catchall_8
    move-exception p0

    goto/16 :goto_158

    .line 541
    :cond_b
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapMethod()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_14f

    .line 542
    iget v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapMethod:I

    invoke-static {v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantToWifiConfigurationEapMethod(I)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setEapMethod(I)V

    .line 549
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapPhase2Method()Z

    move-result v1

    if-eqz v1, :cond_146

    .line 550
    iget v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapPhase2Method:I

    .line 551
    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantToWifiConfigurationEapPhase2Method(I)I

    move-result v0

    .line 550
    invoke-virtual {p2, v0}, Landroid/net/wifi/WifiEnterpriseConfig;->setPhase2Method(I)V

    .line 558
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapIdentity()Z

    move-result v0

    if-eqz v0, :cond_43

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapIdentity:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_43

    .line 559
    const-string v0, "identity"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapIdentity:Ljava/util/ArrayList;

    .line 561
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->stringFromByteArrayList(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v1

    .line 559
    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 564
    :cond_43
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapAnonymousIdentity()Z

    move-result v0

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapAnonymousIdentity:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_5c

    .line 565
    const-string v0, "anonymous_identity"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapAnonymousIdentity:Ljava/util/ArrayList;

    .line 567
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->stringFromByteArrayList(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v1

    .line 565
    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 570
    :cond_5c
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapPassword()Z

    move-result v0

    if-eqz v0, :cond_75

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapPassword:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_75

    .line 571
    const-string v0, "password"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapPassword:Ljava/util/ArrayList;

    .line 573
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->stringFromByteArrayList(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v1

    .line 571
    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 576
    :cond_75
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapClientCert()Z

    move-result v0

    if-eqz v0, :cond_8a

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapClientCert:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8a

    .line 577
    const-string v0, "client_cert"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapClientCert:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 580
    :cond_8a
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapCACert()Z

    move-result v0

    if-eqz v0, :cond_9f

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapCACert:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9f

    .line 581
    const-string v0, "ca_cert"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapCACert:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 584
    :cond_9f
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getOcsp()Z

    move-result v0

    if-eqz v0, :cond_aa

    .line 585
    iget v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mOcsp:I

    invoke-virtual {p2, v0}, Landroid/net/wifi/WifiEnterpriseConfig;->setOcsp(I)V

    .line 588
    :cond_aa
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapSubjectMatch()Z

    move-result v0

    if-eqz v0, :cond_bf

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapSubjectMatch:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_bf

    .line 589
    const-string v0, "subject_match"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapSubjectMatch:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 592
    :cond_bf
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapEngineID()Z

    move-result v0

    if-eqz v0, :cond_d4

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapEngineID:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d4

    .line 593
    const-string v0, "engine_id"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapEngineID:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 596
    :cond_d4
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapEngine()Z

    move-result v0

    if-eqz v0, :cond_f0

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapEngineID:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f0

    .line 597
    const-string v0, "engine"

    .line 599
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapEngine:Z

    if-eqz v1, :cond_eb

    .line 600
    const-string v1, "1"

    goto :goto_ed

    .line 601
    :cond_eb
    const-string v1, "0"

    .line 597
    :goto_ed
    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 604
    :cond_f0
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapPrivateKeyId()Z

    move-result v0

    if-eqz v0, :cond_105

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapPrivateKeyId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_105

    .line 605
    const-string v0, "key_id"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapPrivateKeyId:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 608
    :cond_105
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapAltSubjectMatch()Z

    move-result v0

    if-eqz v0, :cond_11a

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapAltSubjectMatch:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11a

    .line 609
    const-string v0, "altsubject_match"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapAltSubjectMatch:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 613
    :cond_11a
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapDomainSuffixMatch()Z

    move-result v0

    if-eqz v0, :cond_12f

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapDomainSuffixMatch:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12f

    .line 614
    const-string v0, "domain_suffix_match"

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapDomainSuffixMatch:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 618
    :cond_12f
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapCAPath()Z

    move-result v0

    if-eqz v0, :cond_144

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapCAPath:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_144

    .line 619
    const-string v0, "ca_path"

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapCAPath:Ljava/lang/String;

    invoke-virtual {p2, v0, p0}, Landroid/net/wifi/WifiEnterpriseConfig;->setFieldValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 621
    :cond_144
    monitor-exit p1

    return v2

    .line 554
    :cond_146
    const-string p0, "SupplicantStaNetworkHal"

    const-string p2, "failed to get eap phase2 method"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 555
    monitor-exit p1

    return v0

    .line 545
    :cond_14f
    const-string p0, "SupplicantStaNetworkHal"

    const-string p2, "failed to get eap method. Assumimg not an enterprise network"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    monitor-exit p1

    return v2

    .line 622
    :goto_158
    monitor-exit p1
    :try_end_159
    .catchall {:try_start_6 .. :try_end_159} :catchall_8

    throw p0
.end method

.method public static parseNetworkExtra(Ljava/lang/String;)Ljava/util/Map;
    .registers 7

    .line 3908
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 3916
    :cond_8
    :try_start_8
    new-instance v0, Lorg/json/JSONObject;

    const-string v2, "UTF-8"

    invoke-static {p0, v2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 3917
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 3918
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 3919
    :cond_1c
    :goto_1c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_38

    .line 3920
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 3921
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 3922
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_1c

    .line 3923
    check-cast v4, Ljava/lang/String;

    invoke-interface {p0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_35
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_8 .. :try_end_35} :catch_36
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_35} :catch_39

    goto :goto_1c

    :catch_36
    move-exception p0

    goto :goto_3a

    :cond_38
    return-object p0

    :catch_39
    return-object v1

    .line 3928
    :goto_3a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unable to deserialize networkExtra: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStaNetworkHal"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback;)Z
    .registers 5

    .line 1425
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1427
    :try_start_3
    const-string v1, "registerCallback"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 1429
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1430
    const-string v1, "registerCallback"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 1432
    const-string v1, "registerCallback"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1433
    monitor-exit v0

    return v2

    .line 1435
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private registerCallback_1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetworkCallback;)Z
    .registers 6

    .line 1441
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1444
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_4StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;

    move-result-object v1

    .line 1445
    const-string v2, "registerCallback_1_4"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_14

    monitor-exit v0

    return v3

    :catchall_12
    move-exception p0

    goto :goto_2c

    :cond_14
    if-nez v1, :cond_18

    .line 1446
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_12

    return v3

    .line 1449
    :cond_18
    :try_start_18
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;->registerCallback_1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetworkCallback;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;

    move-result-object p1

    .line 1450
    const-string v1, "registerCallback_1_4"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_22} :catch_24
    .catchall {:try_start_18 .. :try_end_22} :catchall_12

    :try_start_22
    monitor-exit v0

    return p0

    :catch_24
    move-exception p1

    .line 1452
    const-string v1, "registerCallback_1_4"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1453
    monitor-exit v0

    return v3

    .line 1455
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_22 .. :try_end_2d} :catchall_12

    throw p0
.end method

.method private removeFastTransitionFlags(Ljava/util/BitSet;)Ljava/util/BitSet;
    .registers 3

    .line 3803
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 3804
    :try_start_3
    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/BitSet;

    const/4 v0, 0x6

    .line 3805
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->clear(I)V

    const/4 v0, 0x7

    .line 3806
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->clear(I)V

    .line 3807
    monitor-exit p0

    return-object p1

    :catchall_13
    move-exception p1

    .line 3808
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p1
.end method

.method private removePskSaeUpgradableTypeFlags(Ljava/util/BitSet;)Ljava/util/BitSet;
    .registers 3

    const/4 p0, 0x1

    .line 3878
    invoke-virtual {p1, p0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    if-eqz p0, :cond_19

    const/16 p0, 0x8

    .line 3879
    invoke-virtual {p1, p0}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_19

    .line 3882
    :cond_10
    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/BitSet;

    .line 3883
    invoke-virtual {p1, p0}, Ljava/util/BitSet;->clear(I)V

    :cond_19
    :goto_19
    return-object p1
.end method

.method private removeSha256KeyMgmtFlags(Ljava/util/BitSet;)Ljava/util/BitSet;
    .registers 3

    .line 3839
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 3840
    :try_start_3
    invoke-virtual {p1}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/BitSet;

    const/16 v0, 0xb

    .line 3841
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->clear(I)V

    const/16 v0, 0xc

    .line 3842
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->clear(I)V

    .line 3843
    monitor-exit p0

    return-object p1

    :catchall_15
    move-exception p1

    .line 3844
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method private saveSuiteBConfig(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 6

    .line 632
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    .line 633
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object p1

    .line 634
    const-string v0, "SupplicantStaNetworkHal"

    const/4 v1, 0x0

    if-nez p1, :cond_13

    .line 635
    const-string p0, "No available security params."

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 640
    :cond_13
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->getAllowedGroupCiphers()Ljava/util/BitSet;

    move-result-object v2

    .line 641
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v3

    if-eqz v3, :cond_2d

    .line 642
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->wifiConfigurationToSupplicantGroupCipherMask(Ljava/util/BitSet;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setGroupCipher(I)Z

    move-result v2

    if-nez v2, :cond_2d

    .line 644
    const-string p0, "failed to set Group Cipher"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 648
    :cond_2d
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->getAllowedPairwiseCiphers()Ljava/util/BitSet;

    move-result-object v2

    .line 649
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v3

    if-eqz v3, :cond_47

    .line 650
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->wifiConfigurationToSupplicantPairwiseCipherMask(Ljava/util/BitSet;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setPairwiseCipher(I)Z

    move-result v2

    if-nez v2, :cond_47

    .line 652
    const-string p0, "failed to set PairwiseCipher"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 656
    :cond_47
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->getAllowedGroupManagementCiphers()Ljava/util/BitSet;

    move-result-object v2

    .line 657
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v3

    if-eqz v3, :cond_61

    .line 658
    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->wifiConfigurationToSupplicantGroupMgmtCipherMask(Ljava/util/BitSet;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setGroupMgmtCipher(I)Z

    move-result v2

    if-nez v2, :cond_61

    .line 660
    const-string p0, "failed to set GroupMgmtCipher"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 664
    :cond_61
    invoke-virtual {p1}, Landroid/net/wifi/SecurityParams;->getAllowedSuiteBCiphers()Ljava/util/BitSet;

    move-result-object p1

    const/4 v2, 0x1

    .line 665
    invoke-virtual {p1, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    if-eqz v3, :cond_78

    .line 666
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->enableTlsSuiteBEapPhase1Param(Z)Z

    move-result p0

    if-nez p0, :cond_8a

    .line 667
    const-string p0, "failed to set TLSSuiteB"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 670
    :cond_78
    invoke-virtual {p1, v1}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    if-eqz p1, :cond_8a

    .line 671
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->enableSuiteBEapOpenSslCiphers()Z

    move-result p0

    if-nez p0, :cond_8a

    .line 672
    const-string p0, "failed to set OpensslCipher"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_8a
    return v2
.end method

.method private saveWifiEnterpriseConfig(Ljava/lang/String;Landroid/net/wifi/WifiEnterpriseConfig;)Z
    .registers 8

    .line 688
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p2, :cond_b

    .line 689
    :try_start_6
    monitor-exit v0

    return v1

    :catchall_8
    move-exception p0

    goto/16 :goto_332

    .line 691
    :cond_b
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v2

    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->wifiConfigurationToSupplicantEapMethod(I)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapMethod(I)Z

    move-result v2

    if-nez v2, :cond_38

    .line 692
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap method: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 693
    monitor-exit v0

    return v1

    .line 697
    :cond_38
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getPhase2Method()I

    move-result v2

    .line 696
    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->wifiConfigurationToSupplicantEapPhase2Method(I)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapPhase2Method(I)Z

    move-result v2

    if-nez v2, :cond_65

    .line 698
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap phase 2 method: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 699
    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getPhase2Method()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 698
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 700
    monitor-exit v0

    return v1

    .line 704
    :cond_65
    const-string v2, "identity"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 705
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_96

    .line 706
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapIdentity(Ljava/util/ArrayList;)Z

    move-result v3

    if-nez v3, :cond_96

    .line 707
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap identity: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 708
    monitor-exit v0

    return v1

    .line 711
    :cond_96
    const-string v2, "anonymous_identity"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 712
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_e8

    .line 713
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_4StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;

    move-result-object v3

    if-eqz v3, :cond_c3

    .line 714
    const-string v3, "decorated_username_prefix"

    .line 715
    invoke-virtual {p2, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 717
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_c3

    .line 718
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 721
    :cond_c3
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapAnonymousIdentity(Ljava/util/ArrayList;)Z

    move-result v3

    if-nez v3, :cond_e8

    .line 722
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap anonymous identity: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 723
    monitor-exit v0

    return v1

    .line 727
    :cond_e8
    const-string v2, "password"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 728
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_116

    .line 729
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapPassword(Ljava/util/ArrayList;)Z

    move-result v2

    if-nez v2, :cond_116

    .line 730
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap password"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 731
    monitor-exit v0

    return v1

    .line 734
    :cond_116
    const-string v2, "client_cert"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 735
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_143

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapClientCert(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_143

    .line 736
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap client cert: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 737
    monitor-exit v0

    return v1

    .line 740
    :cond_143
    const-string v2, "ca_cert"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 741
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_170

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapCACert(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_170

    .line 742
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap ca cert: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    monitor-exit v0

    return v1

    .line 746
    :cond_170
    const-string v2, "subject_match"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 747
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_19d

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapSubjectMatch(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_19d

    .line 748
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap subject match: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 749
    monitor-exit v0

    return v1

    .line 752
    :cond_19d
    const-string v2, "engine_id"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 753
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1ca

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapEngineID(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1ca

    .line 754
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap engine id: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 755
    monitor-exit v0

    return v1

    .line 758
    :cond_1ca
    const-string v2, "engine"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 759
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1fd

    .line 760
    const-string v3, "1"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 759
    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapEngine(Z)Z

    move-result v3

    if-nez v3, :cond_1fd

    .line 761
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap engine: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 762
    monitor-exit v0

    return v1

    .line 765
    :cond_1fd
    const-string v2, "key_id"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 766
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_22a

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapPrivateKeyId(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_22a

    .line 767
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap private key: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 768
    monitor-exit v0

    return v1

    .line 771
    :cond_22a
    const-string v2, "altsubject_match"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 772
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_257

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapAltSubjectMatch(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_257

    .line 773
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap alt subject match: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 774
    monitor-exit v0

    return v1

    .line 777
    :cond_257
    const-string v2, "domain_suffix_match"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 778
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_284

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapDomainSuffixMatch(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_284

    .line 779
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap domain suffix match: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 780
    monitor-exit v0

    return v1

    .line 783
    :cond_284
    const-string v2, "ca_path"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 784
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2b1

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapCAPath(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2b1

    .line 785
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap ca path: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 786
    monitor-exit v0

    return v1

    .line 790
    :cond_2b1
    const-string v2, "proactive_key_caching"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 791
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2e4

    .line 792
    const-string v3, "1"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapProactiveKeyCaching(Z)Z

    move-result v3

    if-nez v3, :cond_2e4

    .line 793
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set proactive key caching: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 794
    monitor-exit v0

    return v1

    .line 802
    :cond_2e4
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v2

    if-eqz v2, :cond_2fd

    invoke-virtual {p2}, Landroid/net/wifi/WifiEnterpriseConfig;->getOcsp()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setOcsp(I)Z

    move-result v2

    if-nez v2, :cond_2fd

    .line 803
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "failed to set ocsp"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 804
    monitor-exit v0

    return v1

    .line 807
    :cond_2fd
    const-string v2, "eap_erp"

    invoke-virtual {p2, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 808
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_330

    const-string v2, "1"

    invoke-virtual {p2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_330

    .line 809
    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setEapErp(Z)Z

    move-result p0

    if-nez p0, :cond_330

    .line 810
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set eap erp"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 811
    monitor-exit v0

    return v1

    .line 816
    :cond_330
    monitor-exit v0

    return v3

    .line 817
    :goto_332
    monitor-exit v0
    :try_end_333
    .catchall {:try_start_6 .. :try_end_333} :catchall_8

    throw p0
.end method

.method private sendNetworkEapIdentityResponse(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    .registers 6

    .line 3502
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3504
    :try_start_3
    const-string v1, "sendNetworkEapIdentityResponse"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_34

    .line 3509
    :cond_10
    :try_start_10
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getSupplicantStaNetworkForV1_1Mockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaNetwork;

    move-result-object v1

    if-eqz v1, :cond_1f

    if-eqz p2, :cond_1f

    .line 3512
    invoke-interface {v1, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaNetwork;->sendNetworkEapIdentityResponse_1_1(Ljava/util/ArrayList;Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    goto :goto_25

    :catch_1d
    move-exception p1

    goto :goto_2d

    .line 3515
    :cond_1f
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {p2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->sendNetworkEapIdentityResponse(Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 3519
    :goto_25
    const-string p2, "sendNetworkEapIdentityResponse"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_2b} :catch_1d
    .catchall {:try_start_10 .. :try_end_2b} :catchall_e

    :try_start_2b
    monitor-exit v0

    return p0

    .line 3521
    :goto_2d
    const-string p2, "sendNetworkEapIdentityResponse"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3522
    monitor-exit v0

    return v2

    .line 3524
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_2b .. :try_end_35} :catchall_e

    throw p0
.end method

.method private sendNetworkEapSimGsmAuthResponse(Ljava/util/ArrayList;)Z
    .registers 5

    .line 3274
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3276
    :try_start_3
    const-string v1, "sendNetworkEapSimGsmAuthResponse"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 3278
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    .line 3279
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->sendNetworkEapSimGsmAuthResponse(Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 3280
    const-string v1, "sendNetworkEapSimGsmAuthResponse"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 3282
    const-string v1, "sendNetworkEapSimGsmAuthResponse"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3283
    monitor-exit v0

    return v2

    .line 3285
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private sendNetworkEapSimUmtsAuthResponse(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimUmtsAuthParams;)Z
    .registers 5

    .line 3350
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3352
    :try_start_3
    const-string v1, "sendNetworkEapSimUmtsAuthResponse"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 3354
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    .line 3355
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->sendNetworkEapSimUmtsAuthResponse(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimUmtsAuthParams;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 3356
    const-string v1, "sendNetworkEapSimUmtsAuthResponse"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 3358
    const-string v1, "sendNetworkEapSimUmtsAuthResponse"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3359
    monitor-exit v0

    return v2

    .line 3361
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private sendNetworkEapSimUmtsAutsResponse([B)Z
    .registers 5

    .line 3393
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3395
    :try_start_3
    const-string v1, "sendNetworkEapSimUmtsAutsResponse"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 3397
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    .line 3398
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->sendNetworkEapSimUmtsAutsResponse([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 3399
    const-string v1, "sendNetworkEapSimUmtsAutsResponse"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 3401
    const-string v1, "sendNetworkEapSimUmtsAutsResponse"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3402
    monitor-exit v0

    return v2

    .line 3404
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setAuthAlg(I)Z
    .registers 5

    .line 1579
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1581
    :try_start_3
    const-string v1, "setAuthAlg"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_32

    .line 1584
    :cond_10
    :try_start_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v1

    if-eqz v1, :cond_1d

    .line 1588
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->setAuthAlg_1_3(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    goto :goto_23

    :catch_1b
    move-exception p1

    goto :goto_2b

    .line 1590
    :cond_1d
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setAuthAlg(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1592
    :goto_23
    const-string v1, "setAuthAlg"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_1b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    .line 1594
    :goto_2b
    const-string v1, "setAuthAlg"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1595
    monitor-exit v0

    return v2

    .line 1597
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_29 .. :try_end_33} :catchall_e

    throw p0
.end method

.method private setBssid([B)Z
    .registers 5

    .line 1492
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1494
    :try_start_3
    const-string v1, "setBssid"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 1496
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setBssid([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1497
    const-string v1, "setBssid"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 1499
    const-string v1, "setBssid"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1500
    monitor-exit v0

    return v2

    .line 1502
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setEapAltSubjectMatch(Ljava/lang/String;)Z
    .registers 5

    .line 2064
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2066
    :try_start_3
    const-string v1, "setEapAltSubjectMatch"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 2068
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setEapAltSubjectMatch(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2069
    const-string v1, "setEapAltSubjectMatch"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 2071
    const-string v1, "setEapAltSubjectMatch"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2072
    monitor-exit v0

    return v2

    .line 2074
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setEapCACert(Ljava/lang/String;)Z
    .registers 5

    .line 1989
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1991
    :try_start_3
    const-string v1, "setEapCACert"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 1993
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setEapCACert(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1994
    const-string v1, "setEapCACert"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 1996
    const-string v1, "setEapCACert"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1997
    monitor-exit v0

    return v2

    .line 1999
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setEapCAPath(Ljava/lang/String;)Z
    .registers 5

    .line 2004
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2006
    :try_start_3
    const-string v1, "setEapCAPath"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 2008
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setEapCAPath(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2009
    const-string v1, "setEapCAPath"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 2011
    const-string v1, "setEapCAPath"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2012
    monitor-exit v0

    return v2

    .line 2014
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setEapClientCert(Ljava/lang/String;)Z
    .registers 5

    .line 2019
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2021
    :try_start_3
    const-string v1, "setEapClientCert"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 2023
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setEapClientCert(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2024
    const-string v1, "setEapClientCert"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 2026
    const-string v1, "setEapClientCert"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2027
    monitor-exit v0

    return v2

    .line 2029
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setEapDomainSuffixMatch(Ljava/lang/String;)Z
    .registers 5

    .line 2109
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2111
    :try_start_3
    const-string v1, "setEapDomainSuffixMatch"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 2113
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setEapDomainSuffixMatch(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2114
    const-string v1, "setEapDomainSuffixMatch"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 2116
    const-string v1, "setEapDomainSuffixMatch"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2117
    monitor-exit v0

    return v2

    .line 2119
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setEapEngine(Z)Z
    .registers 5

    .line 2079
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2081
    :try_start_3
    const-string v1, "setEapEngine"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 2083
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setEapEngine(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2084
    const-string v1, "setEapEngine"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 2086
    const-string v1, "setEapEngine"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2087
    monitor-exit v0

    return v2

    .line 2089
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setEapEngineID(Ljava/lang/String;)Z
    .registers 5

    .line 2094
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2096
    :try_start_3
    const-string v1, "setEapEngineID"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 2098
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setEapEngineID(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2099
    const-string v1, "setEapEngineID"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 2101
    const-string v1, "setEapEngineID"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2102
    monitor-exit v0

    return v2

    .line 2104
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setEapErp(Z)Z
    .registers 5

    .line 2178
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2180
    :try_start_3
    const-string v1, "setEapErp"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 2185
    :cond_10
    :try_start_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 2188
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->setEapErp(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2189
    const-string v1, "setEapErp"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_20} :catch_22
    .catchall {:try_start_10 .. :try_end_20} :catchall_e

    :try_start_20
    monitor-exit v0

    return p0

    :catch_22
    move-exception p1

    goto :goto_26

    .line 2191
    :cond_24
    monitor-exit v0

    return v2

    .line 2194
    :goto_26
    const-string v1, "setEapErp"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2195
    monitor-exit v0

    return v2

    .line 2197
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_20 .. :try_end_2e} :catchall_e

    throw p0
.end method

.method private setEapIdentity(Ljava/util/ArrayList;)Z
    .registers 5

    .line 1944
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1946
    :try_start_3
    const-string v1, "setEapIdentity"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 1948
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setEapIdentity(Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1949
    const-string v1, "setEapIdentity"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 1951
    const-string v1, "setEapIdentity"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1952
    monitor-exit v0

    return v2

    .line 1954
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setEapMethod(I)Z
    .registers 5

    .line 1914
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1916
    :try_start_3
    const-string v1, "setEapMethod"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 1918
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setEapMethod(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1919
    const-string v1, "setEapMethod"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 1921
    const-string v1, "setEapMethod"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1922
    monitor-exit v0

    return v2

    .line 1924
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setEapPassword(Ljava/util/ArrayList;)Z
    .registers 5

    .line 1974
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1976
    :try_start_3
    const-string v1, "setEapPassword"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 1978
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setEapPassword(Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1979
    const-string v1, "setEapPassword"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 1981
    const-string v1, "setEapPassword"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1982
    monitor-exit v0

    return v2

    .line 1984
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setEapPhase2Method(I)Z
    .registers 5

    .line 1929
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1931
    :try_start_3
    const-string v1, "setEapPhase2Method"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 1933
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setEapPhase2Method(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1934
    const-string v1, "setEapPhase2Method"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 1936
    const-string v1, "setEapPhase2Method"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1937
    monitor-exit v0

    return v2

    .line 1939
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setEapPrivateKeyId(Ljava/lang/String;)Z
    .registers 5

    .line 2034
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2036
    :try_start_3
    const-string v1, "setEapPrivateKeyId"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 2038
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setEapPrivateKeyId(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2039
    const-string v1, "setEapPrivateKeyId"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 2041
    const-string v1, "setEapPrivateKeyId"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2042
    monitor-exit v0

    return v2

    .line 2044
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setEapProactiveKeyCaching(Z)Z
    .registers 5

    .line 2124
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2126
    :try_start_3
    const-string v1, "setEapProactiveKeyCaching"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 2128
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setProactiveKeyCaching(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2129
    const-string v1, "setEapProactiveKeyCaching"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 2131
    const-string v1, "setEapProactiveKeyCaching"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2132
    monitor-exit v0

    return v2

    .line 2134
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setEapSubjectMatch(Ljava/lang/String;)Z
    .registers 5

    .line 2049
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2051
    :try_start_3
    const-string v1, "setEapSubjectMatch"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 2053
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setEapSubjectMatch(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2054
    const-string v1, "setEapSubjectMatch"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 2056
    const-string v1, "setEapSubjectMatch"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2057
    monitor-exit v0

    return v2

    .line 2059
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setGroupCipher(I)Z
    .registers 7

    .line 1620
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1622
    :try_start_3
    const-string v1, "setGroupCipher"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_60

    .line 1623
    :cond_10
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_27

    .line 1624
    const-string v1, "SupplicantStaNetworkHal"

    const-string v3, "setGroupCipher: 0x%x"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_e

    .line 1629
    :cond_27
    :try_start_27
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_2StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;

    move-result-object v1

    .line 1631
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v3

    .line 1632
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_4StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;

    move-result-object v4

    if-eqz v4, :cond_3d

    .line 1635
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setGroupCipher_1_4(I)Z

    move-result p0
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_39} :catch_3b
    .catchall {:try_start_27 .. :try_end_39} :catchall_e

    :try_start_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_e

    return p0

    :catch_3b
    move-exception p1

    goto :goto_59

    :cond_3d
    if-eqz v3, :cond_44

    .line 1639
    :try_start_3f
    invoke-interface {v3, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->setGroupCipher_1_3(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    goto :goto_51

    :cond_44
    if-eqz v1, :cond_4b

    .line 1643
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;->setGroupCipher_1_2(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    goto :goto_51

    .line 1645
    :cond_4b
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setGroupCipher(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1648
    :goto_51
    const-string v1, "setGroupCipher"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_57
    .catch Landroid/os/RemoteException; {:try_start_3f .. :try_end_57} :catch_3b
    .catchall {:try_start_3f .. :try_end_57} :catchall_e

    :try_start_57
    monitor-exit v0

    return p0

    .line 1650
    :goto_59
    const-string v1, "setGroupCipher"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1651
    monitor-exit v0

    return v2

    .line 1653
    :goto_60
    monitor-exit v0
    :try_end_61
    .catchall {:try_start_57 .. :try_end_61} :catchall_e

    throw p0
.end method

.method private setGroupCipher_1_4(I)Z
    .registers 5

    .line 1602
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1604
    :try_start_3
    const-string v1, "setGroupCipher_1_4"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 1606
    :cond_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_4StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;

    move-result-object v1

    if-nez v1, :cond_18

    .line 1607
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    return v2

    .line 1610
    :cond_18
    :try_start_18
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;->setGroupCipher_1_4(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;

    move-result-object p1

    const-string v1, "setGroupCipher_1_4"

    .line 1609
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_22} :catch_24
    .catchall {:try_start_18 .. :try_end_22} :catchall_e

    :try_start_22
    monitor-exit v0

    return p0

    :catch_24
    move-exception p1

    .line 1613
    const-string v1, "setGroupCipher_1_4"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1614
    monitor-exit v0

    return v2

    .line 1616
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_22 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private setGroupMgmtCipher(I)Z
    .registers 5

    .line 1769
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1771
    :try_start_3
    const-string v1, "setGroupMgmtCipher"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 1776
    :cond_10
    :try_start_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_2StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 1781
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;->setGroupMgmtCipher(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1782
    const-string v1, "setGroupMgmtCipher"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_20} :catch_22
    .catchall {:try_start_10 .. :try_end_20} :catchall_e

    :try_start_20
    monitor-exit v0

    return p0

    :catch_22
    move-exception p1

    goto :goto_26

    .line 1784
    :cond_24
    monitor-exit v0

    return v2

    .line 1787
    :goto_26
    const-string v1, "setGroupMgmtCipher"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1788
    monitor-exit v0

    return v2

    .line 1790
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_20 .. :try_end_2e} :catchall_e

    throw p0
.end method

.method private setIdStr(Ljava/lang/String;)Z
    .registers 5

    .line 2139
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2141
    :try_start_3
    const-string v1, "setIdStr"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 2143
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setIdStr(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2144
    const-string v1, "setIdStr"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 2146
    const-string v1, "setIdStr"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2147
    monitor-exit v0

    return v2

    .line 2149
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setKeyMgmt(I)Z
    .registers 6

    .line 1522
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1524
    :try_start_3
    const-string v1, "setKeyMgmt"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_3d

    .line 1528
    :cond_10
    :try_start_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_2StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;

    move-result-object v1

    .line 1530
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v3

    if-eqz v3, :cond_21

    .line 1535
    invoke-interface {v3, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->setKeyMgmt_1_3(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    goto :goto_2e

    :catch_1f
    move-exception p1

    goto :goto_36

    :cond_21
    if-eqz v1, :cond_28

    .line 1540
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;->setKeyMgmt_1_2(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    goto :goto_2e

    .line 1542
    :cond_28
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setKeyMgmt(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1544
    :goto_2e
    const-string v1, "setKeyMgmt"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_34} :catch_1f
    .catchall {:try_start_10 .. :try_end_34} :catchall_e

    :try_start_34
    monitor-exit v0

    return p0

    .line 1546
    :goto_36
    const-string v1, "setKeyMgmt"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1547
    monitor-exit v0

    return v2

    .line 1549
    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_34 .. :try_end_3e} :catchall_e

    throw p0
.end method

.method private setOcsp(I)Z
    .registers 5

    .line 3529
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3531
    :try_start_3
    const-string v1, "setOcsp"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_3e

    :cond_10
    const/4 v1, 0x1

    if-eq p1, v1, :cond_1a

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1a

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1a

    move v1, v2

    .line 3552
    :cond_1a
    :try_start_1a
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object p1

    if-eqz p1, :cond_2e

    .line 3556
    invoke-interface {p1, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->setOcsp(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 3557
    const-string v1, "setOcsp"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_2a
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_2a} :catch_2c
    .catchall {:try_start_1a .. :try_end_2a} :catchall_e

    :try_start_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_e

    return p0

    :catch_2c
    move-exception p1

    goto :goto_37

    .line 3559
    :cond_2e
    :try_start_2e
    const-string p1, "SupplicantStaNetworkHal"

    const-string v1, "Cannot get ISupplicantStaNetwork V1.3"

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_35} :catch_2c
    .catchall {:try_start_2e .. :try_end_35} :catchall_e

    .line 3560
    :try_start_35
    monitor-exit v0

    return v2

    .line 3563
    :goto_37
    const-string v1, "setOcsp"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3564
    monitor-exit v0

    return v2

    .line 3566
    :goto_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_35 .. :try_end_3f} :catchall_e

    throw p0
.end method

.method private setPairwiseCipher(I)Z
    .registers 7

    .line 1731
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1733
    :try_start_3
    const-string v1, "setPairwiseCipher"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_60

    .line 1734
    :cond_10
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_27

    .line 1735
    const-string v1, "SupplicantStaNetworkHal"

    const-string v3, "setPairwiseCipher: 0x%x"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_e

    .line 1740
    :cond_27
    :try_start_27
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_2StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;

    move-result-object v1

    .line 1742
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v3

    .line 1743
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_4StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;

    move-result-object v4

    if-eqz v4, :cond_3d

    .line 1746
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setPairwiseCipher_1_4(I)Z

    move-result p0
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_39} :catch_3b
    .catchall {:try_start_27 .. :try_end_39} :catchall_e

    :try_start_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_e

    return p0

    :catch_3b
    move-exception p1

    goto :goto_59

    :cond_3d
    if-eqz v3, :cond_44

    .line 1750
    :try_start_3f
    invoke-interface {v3, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->setPairwiseCipher_1_3(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    goto :goto_51

    :cond_44
    if-eqz v1, :cond_4b

    .line 1754
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;->setPairwiseCipher_1_2(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    goto :goto_51

    .line 1756
    :cond_4b
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    .line 1757
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setPairwiseCipher(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1759
    :goto_51
    const-string v1, "setPairwiseCipher"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_57
    .catch Landroid/os/RemoteException; {:try_start_3f .. :try_end_57} :catch_3b
    .catchall {:try_start_3f .. :try_end_57} :catchall_e

    :try_start_57
    monitor-exit v0

    return p0

    .line 1761
    :goto_59
    const-string v1, "setPairwiseCipher"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1762
    monitor-exit v0

    return v2

    .line 1764
    :goto_60
    monitor-exit v0
    :try_end_61
    .catchall {:try_start_57 .. :try_end_61} :catchall_e

    throw p0
.end method

.method private setPairwiseCipher_1_4(I)Z
    .registers 5

    .line 1712
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1714
    :try_start_3
    const-string v1, "setPairwiseCipher_1_4"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2c

    .line 1716
    :cond_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_4StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;

    move-result-object v1

    if-nez v1, :cond_18

    .line 1717
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    return v2

    .line 1720
    :cond_18
    :try_start_18
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;->setPairwiseCipher_1_4(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;

    move-result-object p1

    const-string v1, "setPairwiseCipher_1_4"

    .line 1719
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_22} :catch_24
    .catchall {:try_start_18 .. :try_end_22} :catchall_e

    :try_start_22
    monitor-exit v0

    return p0

    :catch_24
    move-exception p1

    .line 1723
    const-string v1, "setPairwiseCipher_1_4"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1724
    monitor-exit v0

    return v2

    .line 1726
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_22 .. :try_end_2d} :catchall_e

    throw p0
.end method

.method private setProto(I)Z
    .registers 5

    .line 1554
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1556
    :try_start_3
    const-string v1, "setProto"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_32

    .line 1559
    :cond_10
    :try_start_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v1

    if-eqz v1, :cond_1d

    .line 1565
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->setProto_1_3(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    goto :goto_23

    :catch_1b
    move-exception p1

    goto :goto_2b

    .line 1567
    :cond_1d
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setProto(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1569
    :goto_23
    const-string v1, "setProto"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_29} :catch_1b
    .catchall {:try_start_10 .. :try_end_29} :catchall_e

    :try_start_29
    monitor-exit v0

    return p0

    .line 1571
    :goto_2b
    const-string v1, "setProto"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1572
    monitor-exit v0

    return v2

    .line 1574
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_29 .. :try_end_33} :catchall_e

    throw p0
.end method

.method private setPsk([B)Z
    .registers 6

    .line 1810
    const-string v0, "ISupplicantStaNetwork.setPsk failed: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1812
    :try_start_5
    const-string v2, "setPsk"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_12

    monitor-exit v1
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_10

    return v3

    :catchall_10
    move-exception p0

    goto :goto_3e

    .line 1814
    :cond_12
    :try_start_12
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setPsk([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1815
    const-string v2, "setPsk"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_1e} :catch_22
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_12 .. :try_end_1e} :catch_20
    .catchall {:try_start_12 .. :try_end_1e} :catchall_10

    :try_start_1e
    monitor-exit v1

    return p0

    :catch_20
    move-exception p0

    goto :goto_24

    :catch_22
    move-exception p1

    goto :goto_37

    .line 1820
    :goto_24
    const-string p1, "SupplicantStaNetworkHal"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1821
    monitor-exit v1

    return v3

    .line 1817
    :goto_37
    const-string v0, "setPsk"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1818
    monitor-exit v1

    return v3

    .line 1823
    :goto_3e
    monitor-exit v1
    :try_end_3f
    .catchall {:try_start_1e .. :try_end_3f} :catchall_10

    throw p0
.end method

.method private setPskPassphrase(Ljava/lang/String;)Z
    .registers 5

    .line 1795
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1797
    :try_start_3
    const-string v1, "setPskPassphrase"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 1799
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setPskPassphrase(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1800
    const-string v1, "setPskPassphrase"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 1802
    const-string v1, "setPskPassphrase"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1803
    monitor-exit v0

    return v2

    .line 1805
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setRequirePmf(Z)Z
    .registers 7

    .line 1858
    const-string v0, "setRequirePmf: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1860
    :try_start_5
    const-string v2, "setRequirePmf"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_12

    monitor-exit v1

    return v3

    :catchall_10
    move-exception p0

    goto :goto_3d

    .line 1861
    :cond_12
    iget-boolean v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_27

    .line 1862
    const-string v2, "SupplicantStaNetworkHal"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_10

    .line 1865
    :cond_27
    :try_start_27
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setRequirePmf(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1866
    const-string v0, "setRequirePmf"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_33} :catch_35
    .catchall {:try_start_27 .. :try_end_33} :catchall_10

    :try_start_33
    monitor-exit v1

    return p0

    :catch_35
    move-exception p1

    .line 1868
    const-string v0, "setRequirePmf"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1869
    monitor-exit v1

    return v3

    .line 1871
    :goto_3d
    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_33 .. :try_end_3e} :catchall_10

    throw p0
.end method

.method private setSaeH2eMode(B)Z
    .registers 5

    .line 3648
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3650
    :try_start_3
    const-string v1, "setSaeH2eMode"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_34

    .line 3654
    :cond_10
    :try_start_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_4StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 3657
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;->setSaeH2eMode(B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;

    move-result-object p1

    .line 3658
    const-string v1, "setSaeH2eMode"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_20} :catch_22
    .catchall {:try_start_10 .. :try_end_20} :catchall_e

    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_e

    return p0

    :catch_22
    move-exception p1

    goto :goto_2d

    .line 3660
    :cond_24
    :try_start_24
    const-string p1, "SupplicantStaNetworkHal"

    const-string v1, "Cannot get ISupplicantStaNetwork V1.4"

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_2b} :catch_22
    .catchall {:try_start_24 .. :try_end_2b} :catchall_e

    .line 3661
    :try_start_2b
    monitor-exit v0

    return v2

    .line 3664
    :goto_2d
    const-string v1, "setSaeH2eMode"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3665
    monitor-exit v0

    return v2

    .line 3667
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_2b .. :try_end_35} :catchall_e

    throw p0
.end method

.method private setSaePassword(Ljava/lang/String;)Z
    .registers 5

    .line 2154
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2156
    :try_start_3
    const-string v1, "setSaePassword"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_2d

    .line 2161
    :cond_10
    :try_start_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_2StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 2164
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;->setSaePassword(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2165
    const-string v1, "setSaePassword"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_20} :catch_22
    .catchall {:try_start_10 .. :try_end_20} :catchall_e

    :try_start_20
    monitor-exit v0

    return p0

    :catch_22
    move-exception p1

    goto :goto_26

    .line 2167
    :cond_24
    monitor-exit v0

    return v2

    .line 2170
    :goto_26
    const-string v1, "setSaePassword"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2171
    monitor-exit v0

    return v2

    .line 2173
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_20 .. :try_end_2e} :catchall_e

    throw p0
.end method

.method private setScanSsid(Z)Z
    .registers 5

    .line 1507
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1509
    :try_start_3
    const-string v1, "setScanSsid"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 1511
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setScanSsid(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1512
    const-string v1, "setScanSsid"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 1514
    const-string v1, "setScanSsid"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1515
    monitor-exit v0

    return v2

    .line 1517
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setSsid(Ljava/util/ArrayList;)Z
    .registers 5

    .line 1460
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1462
    :try_start_3
    const-string v1, "setSsid"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 1464
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setSsid(Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1465
    const-string v1, "setSsid"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 1467
    const-string v1, "setSsid"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1468
    monitor-exit v0

    return v2

    .line 1470
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setUpdateIdentifier(I)Z
    .registers 5

    .line 1876
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1878
    :try_start_3
    const-string v1, "setUpdateIdentifier"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 1880
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setUpdateIdentifier(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1881
    const-string v1, "setUpdateIdentifier"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 1883
    const-string v1, "setUpdateIdentifier"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1884
    monitor-exit v0

    return v2

    .line 1886
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setWapiCertSuite(Ljava/lang/String;)Z
    .registers 5

    .line 1891
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1893
    :try_start_3
    const-string v1, "setWapiCertSuite"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_34

    .line 1896
    :cond_10
    :try_start_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 1899
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->setWapiCertSuite(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1900
    const-string v1, "setWapiCertSuite"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_20} :catch_22
    .catchall {:try_start_10 .. :try_end_20} :catchall_e

    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_e

    return p0

    :catch_22
    move-exception p1

    goto :goto_2d

    .line 1902
    :cond_24
    :try_start_24
    const-string p1, "SupplicantStaNetworkHal"

    const-string v1, "Cannot get ISupplicantStaNetwork V1.3"

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_2b} :catch_22
    .catchall {:try_start_24 .. :try_end_2b} :catchall_e

    .line 1903
    :try_start_2b
    monitor-exit v0

    return v2

    .line 1906
    :goto_2d
    const-string v1, "setWapiCertSuite"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1907
    monitor-exit v0

    return v2

    .line 1909
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_2b .. :try_end_35} :catchall_e

    throw p0
.end method

.method private setWepKey(ILjava/util/ArrayList;)Z
    .registers 6

    .line 1828
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1830
    :try_start_3
    const-string v1, "setWepKey"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 1832
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setWepKey(ILjava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1833
    const-string p2, "setWepKey"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 1835
    const-string p2, "setWepKey"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1836
    monitor-exit v0

    return v2

    .line 1838
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setWepTxKeyIdx(I)Z
    .registers 5

    .line 1843
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1845
    :try_start_3
    const-string v1, "setWepTxKeyIdx"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 1847
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setWepTxKeyIdx(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1848
    const-string v1, "setWepTxKeyIdx"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 1850
    const-string v1, "setWepTxKeyIdx"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1851
    monitor-exit v0

    return v2

    .line 1853
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private static supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I
    .registers 5

    and-int v0, p0, p1

    if-ne v0, p1, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    .line 1155
    :goto_7
    invoke-virtual {p2, p3, v0}, Ljava/util/BitSet;->set(IZ)V

    not-int p1, p1

    and-int/2addr p0, p1

    return p0
.end method

.method private static supplicantToWifiConfigurationEapMethod(I)I
    .registers 3

    packed-switch p0, :pswitch_data_28

    .line 1123
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invalid eap method value from supplicant: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStaNetworkHal"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_18
    const/4 p0, 0x7

    return p0

    :pswitch_1a
    const/4 p0, 0x6

    return p0

    :pswitch_1c
    const/4 p0, 0x5

    return p0

    :pswitch_1e
    const/4 p0, 0x4

    return p0

    :pswitch_20
    const/4 p0, 0x3

    return p0

    :pswitch_22
    const/4 p0, 0x2

    return p0

    :pswitch_24
    const/4 p0, 0x1

    return p0

    :pswitch_26
    const/4 p0, 0x0

    return p0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_26
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
    .end packed-switch
.end method

.method private static supplicantToWifiConfigurationEapPhase2Method(I)I
    .registers 3

    packed-switch p0, :pswitch_data_28

    .line 1147
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invalid eap phase2 method value from supplicant: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStaNetworkHal"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_18
    const/4 p0, 0x7

    return p0

    :pswitch_1a
    const/4 p0, 0x6

    return p0

    :pswitch_1c
    const/4 p0, 0x5

    return p0

    :pswitch_1e
    const/4 p0, 0x4

    return p0

    :pswitch_20
    const/4 p0, 0x3

    return p0

    :pswitch_22
    const/4 p0, 0x2

    return p0

    :pswitch_24
    const/4 p0, 0x1

    return p0

    :pswitch_26
    const/4 p0, 0x0

    return p0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_26
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
    .end packed-switch
.end method

.method private static supplicantToWifiConfigurationKeyMgmtMask(I)Ljava/util/BitSet;
    .registers 5

    .line 1161
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    const/4 v1, 0x4

    const/4 v2, 0x0

    .line 1162
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/4 v1, 0x2

    const/4 v2, 0x1

    .line 1165
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    .line 1168
    invoke-static {p0, v2, v0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/4 v1, 0x3

    const/16 v2, 0x8

    .line 1171
    invoke-static {p0, v2, v0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const v1, 0x8000

    const/4 v3, 0x5

    .line 1174
    invoke-static {p0, v1, v0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/16 v1, 0x40

    const/4 v3, 0x6

    .line 1177
    invoke-static {p0, v1, v0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/16 v1, 0x20

    const/4 v3, 0x7

    .line 1180
    invoke-static {p0, v1, v0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/16 v1, 0x400

    .line 1183
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/high16 v1, 0x400000

    const/16 v2, 0x9

    .line 1186
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/high16 v1, 0x20000

    const/16 v2, 0xa

    .line 1189
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/16 v1, 0x100

    const/16 v2, 0xb

    .line 1192
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/16 v1, 0x80

    const/16 v2, 0xc

    .line 1195
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/16 v1, 0x1000

    const/16 v2, 0xd

    .line 1198
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/16 v1, 0x2000

    const/16 v2, 0xe

    .line 1201
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/high16 v1, 0x40000

    const/16 v2, 0xf

    .line 1204
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/high16 v1, 0x80000

    const/16 v2, 0x10

    .line 1207
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    if-nez p0, :cond_7b

    return-object v0

    .line 1211
    :cond_7b
    const-string v0, "invalid key mgmt mask from supplicant: "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private tryRegisterCallback(ILjava/lang/String;)Z
    .registers 4

    .line 517
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_4StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 518
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->tryRegisterCallback_1_4(ILjava/lang/String;)Z

    move-result p0

    return p0

    .line 521
    :cond_b
    new-instance v0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$SupplicantStaNetworkHalCallback;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$SupplicantStaNetworkHalCallback;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;ILjava/lang/String;)V

    iput-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetworkCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback;

    .line 523
    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback;)Z

    move-result p0

    if-nez p0, :cond_21

    .line 524
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "Failed to register callback"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_21
    const/4 p0, 0x1

    return p0
.end method

.method private tryRegisterCallback_1_4(ILjava/lang/String;)Z
    .registers 5

    .line 503
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_4StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 505
    :cond_8
    new-instance v0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$SupplicantStaNetworkHalCallbackV1_4;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl$SupplicantStaNetworkHalCallbackV1_4;-><init>(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;ILjava/lang/String;)V

    .line 507
    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->registerCallback_1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetworkCallback;)Z

    move-result p1

    if-nez p1, :cond_1b

    .line 508
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "Failed to register V1.4 callback"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 511
    :cond_1b
    iput-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetworkCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetworkCallback;

    const/4 p0, 0x1

    return p0
.end method

.method private static wifiConfigurationToSupplicantAuthAlgMask(Ljava/util/BitSet;)I
    .registers 4

    const/4 v0, 0x0

    .line 946
    invoke-virtual {p0, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    :goto_5
    const/4 v2, -0x1

    if-eq v1, v2, :cond_2c

    if-eqz v1, :cond_23

    const/4 v2, 0x1

    if-eq v1, v2, :cond_20

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1d

    const/4 v2, 0x3

    if-ne v1, v2, :cond_16

    or-int/lit8 v0, v0, 0x10

    goto :goto_25

    .line 963
    :cond_16
    const-string p0, "Invalid authAlgMask bit in wificonfig: "

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_1d
    or-int/lit8 v0, v0, 0x4

    goto :goto_25

    :cond_20
    or-int/lit8 v0, v0, 0x2

    goto :goto_25

    :cond_23
    or-int/lit8 v0, v0, 0x1

    :goto_25
    add-int/lit8 v1, v1, 0x1

    .line 947
    invoke-virtual {p0, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    goto :goto_5

    :cond_2c
    return v0
.end method

.method private static wifiConfigurationToSupplicantEapMethod(I)I
    .registers 3

    packed-switch p0, :pswitch_data_28

    .line 1363
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invalid eap method value from WifiConfiguration: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStaNetworkHal"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_18
    const/4 p0, 0x7

    return p0

    :pswitch_1a
    const/4 p0, 0x6

    return p0

    :pswitch_1c
    const/4 p0, 0x5

    return p0

    :pswitch_1e
    const/4 p0, 0x4

    return p0

    :pswitch_20
    const/4 p0, 0x3

    return p0

    :pswitch_22
    const/4 p0, 0x2

    return p0

    :pswitch_24
    const/4 p0, 0x1

    return p0

    :pswitch_26
    const/4 p0, 0x0

    return p0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_26
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
    .end packed-switch
.end method

.method private static wifiConfigurationToSupplicantEapPhase2Method(I)I
    .registers 3

    packed-switch p0, :pswitch_data_28

    .line 1387
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invalid eap phase2 method value from WifiConfiguration: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStaNetworkHal"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_18
    const/4 p0, 0x7

    return p0

    :pswitch_1a
    const/4 p0, 0x6

    return p0

    :pswitch_1c
    const/4 p0, 0x5

    return p0

    :pswitch_1e
    const/4 p0, 0x4

    return p0

    :pswitch_20
    const/4 p0, 0x3

    return p0

    :pswitch_22
    const/4 p0, 0x2

    return p0

    :pswitch_24
    const/4 p0, 0x1

    return p0

    :pswitch_26
    const/4 p0, 0x0

    return p0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_26
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
    .end packed-switch
.end method

.method private wifiConfigurationToSupplicantGroupCipherMask(Ljava/util/BitSet;)I
    .registers 7

    const/4 v0, 0x0

    .line 972
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    :goto_5
    const/4 v2, -0x1

    if-eq v1, v2, :cond_66

    .line 974
    const-string v2, "SupplicantStaNetworkHal"

    packed-switch v1, :pswitch_data_68

    .line 1019
    const-string p0, "Invalid GroupCipherMask bit in wificonfig: "

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    .line 1011
    :pswitch_14
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_4StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;

    move-result-object v3

    if-eqz v3, :cond_1d

    or-int/lit8 v0, v0, 0x40

    goto :goto_5f

    .line 1015
    :cond_1d
    const-string v3, "Ignore GCMP_128 cipher for the HAL older than 1.4."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5f

    .line 1003
    :pswitch_23
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v3

    if-eqz v3, :cond_2c

    or-int/lit16 v0, v0, 0x80

    goto :goto_5f

    .line 1007
    :cond_2c
    const-string v3, "Ignore SMS4 cipher for the HAL older than 1.3."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5f

    .line 991
    :pswitch_32
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_2StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;

    move-result-object v3

    if-nez v3, :cond_3e

    .line 992
    const-string v3, "Ignore GCMP_256 cipher for the HAL older than 1.2."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5f

    .line 995
    :cond_3e
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mAdvanceKeyMgmtFeatures:Ljava/util/BitSet;

    const/16 v4, 0x1c

    invoke-virtual {v3, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    if-nez v3, :cond_4e

    .line 996
    const-string v3, "Ignore unsupporting GCMP_256 cipher."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5f

    :cond_4e
    or-int/lit16 v0, v0, 0x100

    goto :goto_5f

    :pswitch_51
    or-int/lit16 v0, v0, 0x4000

    goto :goto_5f

    :pswitch_54
    or-int/lit8 v0, v0, 0x10

    goto :goto_5f

    :pswitch_57
    or-int/lit8 v0, v0, 0x8

    goto :goto_5f

    :pswitch_5a
    or-int/lit8 v0, v0, 0x4

    goto :goto_5f

    :pswitch_5d
    or-int/lit8 v0, v0, 0x2

    :goto_5f
    add-int/lit8 v1, v1, 0x1

    .line 973
    invoke-virtual {p1, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    goto :goto_5

    :cond_66
    return v0

    nop

    :pswitch_data_68
    .packed-switch 0x0
        :pswitch_5d
        :pswitch_5a
        :pswitch_57
        :pswitch_54
        :pswitch_51
        :pswitch_32
        :pswitch_23
        :pswitch_14
    .end packed-switch
.end method

.method private static wifiConfigurationToSupplicantGroupMgmtCipherMask(Ljava/util/BitSet;)I
    .registers 4

    const/4 v0, 0x0

    .line 1030
    invoke-virtual {p0, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    :goto_5
    const/4 v2, -0x1

    if-eq v1, v2, :cond_26

    if-eqz v1, :cond_1d

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1a

    const/4 v2, 0x2

    if-ne v1, v2, :cond_13

    or-int/lit16 v0, v0, 0x1000

    goto :goto_1f

    .line 1046
    :cond_13
    const-string p0, "Invalid GroupMgmtCipherMask bit in wificonfig: "

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_1a
    or-int/lit16 v0, v0, 0x800

    goto :goto_1f

    :cond_1d
    or-int/lit16 v0, v0, 0x2000

    :goto_1f
    add-int/lit8 v1, v1, 0x1

    .line 1031
    invoke-virtual {p0, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    goto :goto_5

    :cond_26
    return v0
.end method

.method private static wifiConfigurationToSupplicantKeyMgmtMask(Ljava/util/BitSet;)I
    .registers 4

    const/4 v0, 0x0

    .line 846
    invoke-virtual {p0, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    :goto_5
    const/4 v2, -0x1

    if-eq v1, v2, :cond_4a

    packed-switch v1, :pswitch_data_4c

    .line 908
    :pswitch_b
    const-string p0, "Invalid protoMask bit in keyMgmt: "

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :pswitch_12
    const/high16 v2, 0x80000

    :goto_14
    or-int/2addr v0, v2

    goto :goto_43

    :pswitch_16
    const/high16 v2, 0x40000

    goto :goto_14

    :pswitch_19
    or-int/lit16 v0, v0, 0x2000

    goto :goto_43

    :pswitch_1c
    or-int/lit16 v0, v0, 0x1000

    goto :goto_43

    :pswitch_1f
    or-int/lit16 v0, v0, 0x80

    goto :goto_43

    :pswitch_22
    or-int/lit16 v0, v0, 0x100

    goto :goto_43

    :pswitch_25
    const/high16 v2, 0x20000

    goto :goto_14

    :pswitch_28
    const/high16 v2, 0x400000

    goto :goto_14

    :pswitch_2b
    or-int/lit16 v0, v0, 0x400

    goto :goto_43

    :pswitch_2e
    or-int/lit8 v0, v0, 0x20

    goto :goto_43

    :pswitch_31
    or-int/lit8 v0, v0, 0x40

    goto :goto_43

    :pswitch_34
    const v2, 0x8000

    goto :goto_14

    :pswitch_38
    or-int/lit8 v0, v0, 0x8

    goto :goto_43

    :pswitch_3b
    or-int/lit8 v0, v0, 0x1

    goto :goto_43

    :pswitch_3e
    or-int/lit8 v0, v0, 0x2

    goto :goto_43

    :pswitch_41
    or-int/lit8 v0, v0, 0x4

    :goto_43
    add-int/lit8 v1, v1, 0x1

    .line 847
    invoke-virtual {p0, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    goto :goto_5

    :cond_4a
    return v0

    nop

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_b
        :pswitch_34
        :pswitch_31
        :pswitch_2e
        :pswitch_2b
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_16
        :pswitch_12
    .end packed-switch
.end method

.method private wifiConfigurationToSupplicantPairwiseCipherMask(Ljava/util/BitSet;)I
    .registers 7

    const/4 v0, 0x0

    .line 1055
    invoke-virtual {p1, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    :goto_5
    const/4 v2, -0x1

    if-eq v1, v2, :cond_6e

    if-eqz v1, :cond_65

    const/4 v2, 0x1

    if-eq v1, v2, :cond_62

    const/4 v2, 0x2

    if-eq v1, v2, :cond_5f

    const/4 v2, 0x3

    .line 1057
    const-string v3, "SupplicantStaNetworkHal"

    if-eq v1, v2, :cond_40

    const/4 v2, 0x4

    if-eq v1, v2, :cond_31

    const/4 v2, 0x5

    if-ne v1, v2, :cond_2a

    .line 1088
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_4StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;

    move-result-object v2

    if-eqz v2, :cond_24

    or-int/lit8 v0, v0, 0x40

    goto :goto_67

    .line 1092
    :cond_24
    const-string v2, "Ignore GCMP_128 cipher for the HAL older than 1.4."

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_67

    .line 1096
    :cond_2a
    const-string p0, "Invalid pairwiseCipherMask bit in wificonfig: "

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    .line 1080
    :cond_31
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v2

    if-eqz v2, :cond_3a

    or-int/lit16 v0, v0, 0x80

    goto :goto_67

    .line 1084
    :cond_3a
    const-string v2, "Ignore SMS4 cipher for the HAL older than 1.3."

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_67

    .line 1068
    :cond_40
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_2StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;

    move-result-object v2

    if-nez v2, :cond_4c

    .line 1069
    const-string v2, "Ignore GCMP_256 cipher for the HAL older than 1.2."

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_67

    .line 1072
    :cond_4c
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mAdvanceKeyMgmtFeatures:Ljava/util/BitSet;

    const/16 v4, 0x1c

    invoke-virtual {v2, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-nez v2, :cond_5c

    .line 1073
    const-string v2, "Ignore unsupporting GCMP_256 cipher."

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_67

    :cond_5c
    or-int/lit16 v0, v0, 0x100

    goto :goto_67

    :cond_5f
    or-int/lit8 v0, v0, 0x10

    goto :goto_67

    :cond_62
    or-int/lit8 v0, v0, 0x8

    goto :goto_67

    :cond_65
    or-int/lit8 v0, v0, 0x1

    :goto_67
    add-int/lit8 v1, v1, 0x1

    .line 1056
    invoke-virtual {p1, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    goto :goto_5

    :cond_6e
    return v0
.end method

.method private static wifiConfigurationToSupplicantProtoMask(Ljava/util/BitSet;Lcom/android/server/wifi/WifiGlobals;Z)I
    .registers 6

    const/4 v0, 0x0

    .line 918
    invoke-virtual {p0, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    :goto_5
    const/4 v2, -0x1

    if-eq v1, v2, :cond_34

    if-eqz v1, :cond_23

    const/4 v2, 0x1

    if-eq v1, v2, :cond_20

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1d

    const/4 v2, 0x3

    if-ne v1, v2, :cond_16

    or-int/lit8 v0, v0, 0x4

    goto :goto_2d

    .line 937
    :cond_16
    const-string p0, "Invalid protoMask bit in wificonfig: "

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_1d
    or-int/lit8 v0, v0, 0x8

    goto :goto_2d

    :cond_20
    or-int/lit8 v0, v0, 0x2

    goto :goto_2d

    :cond_23
    if-nez p2, :cond_2b

    .line 922
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiGlobals;->isWpaPersonalDeprecated()Z

    move-result v2

    if-nez v2, :cond_2d

    :cond_2b
    or-int/lit8 v0, v0, 0x1

    :cond_2d
    :goto_2d
    add-int/lit8 v1, v1, 0x1

    .line 919
    invoke-virtual {p0, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    goto :goto_5

    :cond_34
    return v0
.end method


# virtual methods
.method public disable()Z
    .registers 5

    .line 3191
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3193
    :try_start_3
    const-string v1, "disable"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 3195
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->disable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v1

    .line 3196
    const-string v3, "disable"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception v1

    .line 3198
    const-string v3, "disable"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3199
    monitor-exit v0

    return v2

    .line 3201
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method public enable(Z)Z
    .registers 5

    .line 3176
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3178
    :try_start_3
    const-string v1, "enable"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 3180
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->enable(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 3181
    const-string v1, "enable"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 3183
    const-string v1, "enable"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3184
    monitor-exit v0

    return v2

    .line 3186
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method enableVerboseLogging(ZZ)V
    .registers 3

    .line 156
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p2

    .line 157
    :try_start_3
    iput-boolean p1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mVerboseLoggingEnabled:Z

    .line 158
    monitor-exit p2

    return-void

    :catchall_7
    move-exception p0

    monitor-exit p2
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public fetchEapAnonymousIdentity()Ljava/lang/String;
    .registers 3

    .line 2906
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2907
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getEapAnonymousIdentity()Z

    move-result v1

    if-nez v1, :cond_e

    const/4 p0, 0x0

    .line 2908
    monitor-exit v0

    return-object p0

    :catchall_c
    move-exception p0

    goto :goto_16

    .line 2910
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mEapAnonymousIdentity:Ljava/util/ArrayList;

    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->stringFromByteArrayList(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 2911
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_c

    throw p0
.end method

.method public getNetworkId()I
    .registers 2

    .line 1417
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getId()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, -0x1

    return p0

    .line 1420
    :cond_8
    iget p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mNetworkId:I

    return p0
.end method

.method protected getSupplicantStaNetworkForV1_1Mockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaNetwork;
    .registers 1

    .line 3430
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 3431
    :cond_6
    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaNetwork;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaNetwork;

    move-result-object p0

    return-object p0
.end method

.method protected getSupplicantStaNetworkForV1_2Mockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;
    .registers 1

    .line 3443
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 3444
    :cond_6
    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;

    move-result-object p0

    return-object p0
.end method

.method protected getSupplicantStaNetworkForV1_3Mockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;
    .registers 1

    .line 3456
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 3457
    :cond_6
    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object p0

    return-object p0
.end method

.method protected getSupplicantStaNetworkForV1_4Mockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;
    .registers 1

    .line 3469
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 3470
    :cond_6
    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;

    move-result-object p0

    return-object p0
.end method

.method public loadWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Ljava/util/Map;)Z
    .registers 9

    .line 172
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p1, :cond_b

    .line 173
    :try_start_6
    monitor-exit v0

    return v1

    :catchall_8
    move-exception p0

    goto/16 :goto_16d

    :cond_b
    const/4 v2, 0x0

    .line 175
    iput-object v2, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 176
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getSsid()Z

    move-result v3

    if-eqz v3, :cond_164

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mSsid:Ljava/util/ArrayList;

    invoke-static {v3}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_164

    .line 177
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mSsid:Ljava/util/ArrayList;

    .line 178
    invoke-static {v3}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v3

    invoke-static {v3}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    const/4 v3, -0x1

    .line 184
    iput v3, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 185
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getId()Z

    move-result v4

    if-eqz v4, :cond_15b

    .line 186
    iget v4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mNetworkId:I

    iput v4, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 192
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionBSSID(Ljava/lang/String;)V

    .line 193
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getBssid()Z

    move-result v4

    if-eqz v4, :cond_5b

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mBssid:[B

    invoke-static {v4}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([B)Z

    move-result v4

    if-nez v4, :cond_5b

    .line 194
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mBssid:[B

    .line 195
    invoke-static {v5}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v5

    .line 194
    invoke-virtual {v4, v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionBSSID(Ljava/lang/String;)V

    .line 198
    :cond_5b
    iput-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    .line 199
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getScanSsid()Z

    move-result v4

    if-eqz v4, :cond_67

    .line 200
    iget-boolean v4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mScanSsid:Z

    iput-boolean v4, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    .line 203
    :cond_67
    iput-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    .line 204
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getRequirePmf()Z

    move-result v4

    if-eqz v4, :cond_73

    .line 205
    iget-boolean v4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mRequirePmf:Z

    iput-boolean v4, p1, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    .line 208
    :cond_73
    iput v3, p1, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    .line 209
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getWepTxKeyIdx()Z

    move-result v3

    if-eqz v3, :cond_7f

    .line 210
    iget v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWepTxKeyIdx:I

    iput v3, p1, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    :cond_7f
    move v3, v1

    :goto_80
    const/4 v4, 0x4

    if-ge v3, v4, :cond_a2

    .line 213
    iget-object v4, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aput-object v2, v4, v3

    .line 214
    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getWepKey(I)Z

    move-result v4

    if-eqz v4, :cond_9f

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWepKey:Ljava/util/ArrayList;

    invoke-static {v4}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v4

    if-nez v4, :cond_9f

    .line 215
    iget-object v4, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWepKey:Ljava/util/ArrayList;

    invoke-static {v5}, Lcom/android/server/wifi/util/NativeUtil;->bytesToHexOrQuotedString(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v3

    :cond_9f
    add-int/lit8 v3, v3, 0x1

    goto :goto_80

    .line 220
    :cond_a2
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getKeyMgmt()Z

    move-result v3

    if-eqz v3, :cond_cc

    .line 221
    iget v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mKeyMgmtMask:I

    invoke-static {v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->supplicantToWifiConfigurationKeyMgmtMask(I)Ljava/util/BitSet;

    move-result-object v3

    .line 222
    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->removeFastTransitionFlags(Ljava/util/BitSet;)Ljava/util/BitSet;

    move-result-object v3

    .line 223
    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->removeSha256KeyMgmtFlags(Ljava/util/BitSet;)Ljava/util/BitSet;

    move-result-object v3

    .line 224
    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->removePskSaeUpgradableTypeFlags(Ljava/util/BitSet;)Ljava/util/BitSet;

    move-result-object v3

    .line 225
    invoke-virtual {p1, v3}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(Ljava/util/BitSet;)V

    const/16 v4, 0xf

    .line 227
    invoke-virtual {v3, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v4

    const/16 v5, 0x10

    .line 228
    invoke-virtual {v3, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    .line 226
    invoke-virtual {p1, v4, v3}, Landroid/net/wifi/WifiConfiguration;->enableFils(ZZ)V

    .line 232
    :cond_cc
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v3

    .line 235
    iput-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 236
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getPskPassphrase()Z

    move-result v2

    if-eqz v2, :cond_f3

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mPskPassphrase:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f3

    const/4 v2, 0x7

    .line 237
    invoke-virtual {v3, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2
    :try_end_e5
    .catchall {:try_start_6 .. :try_end_e5} :catchall_8

    .line 240
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mPskPassphrase:Ljava/lang/String;

    if-eqz v2, :cond_ec

    .line 238
    :try_start_e9
    iput-object v4, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto :goto_109

    .line 240
    :cond_ec
    invoke-static {v4}, Lcom/android/server/wifi/util/NativeUtil;->addEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto :goto_109

    .line 242
    :cond_f3
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getPsk()Z

    move-result v2

    if-eqz v2, :cond_109

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mPsk:[B

    invoke-static {v2}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([B)Z

    move-result v2

    if-nez v2, :cond_109

    .line 243
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mPsk:[B

    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->hexStringFromByteArray([B)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 247
    :cond_109
    :goto_109
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getIdStr()Z

    move-result v2

    if-eqz v2, :cond_121

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mIdStr:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_121

    .line 248
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mIdStr:Ljava/lang/String;

    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->parseNetworkExtra(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    .line 249
    invoke-interface {p2, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_128

    .line 251
    :cond_121
    const-string p2, "SupplicantStaNetworkHal"

    const-string v2, "getIdStr failed or empty"

    invoke-static {p2, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_128
    const/16 p2, 0x8

    .line 255
    invoke-virtual {v3, p2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_151

    .line 256
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-nez v2, :cond_136

    .line 257
    monitor-exit v0

    return v1

    .line 259
    :cond_136
    invoke-virtual {v2, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->setEapMethod(I)V

    .line 262
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getWapiCertSuite()Z

    move-result p2

    if-eqz p2, :cond_14e

    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWapiCertSuite:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_14e

    .line 263
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWapiCertSuite:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiEnterpriseConfig;->setWapiCertSuite(Ljava/lang/String;)V

    :cond_14e
    const/4 p0, 0x1

    .line 265
    monitor-exit v0

    return p0

    .line 267
    :cond_151
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->loadWifiEnterpriseConfig(Ljava/lang/String;Landroid/net/wifi/WifiEnterpriseConfig;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 188
    :cond_15b
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "getId failed"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    monitor-exit v0

    return v1

    .line 180
    :cond_164
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "failed to read ssid"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    monitor-exit v0

    return v1

    .line 268
    :goto_16d
    monitor-exit v0
    :try_end_16e
    .catchall {:try_start_e9 .. :try_end_16e} :catchall_8

    throw p0
.end method

.method protected logCallback(Ljava/lang/String;)V
    .registers 5

    .line 3752
    const-string v0, "ISupplicantStaNetworkCallback."

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3753
    :try_start_5
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_22

    .line 3754
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " received"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_22

    :catchall_20
    move-exception p0

    goto :goto_24

    .line 3756
    :cond_22
    :goto_22
    monitor-exit v1

    return-void

    :goto_24
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_5 .. :try_end_25} :catchall_20

    throw p0
.end method

.method public saveWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 12

    .line 280
    const-string v0, "The target security params: "

    const-string v1, "failed to set BSSID: "

    const-string v2, "failed to set SSID: "

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    const/4 v4, 0x0

    if-nez p1, :cond_11

    .line 281
    :try_start_c
    monitor-exit v3

    return v4

    :catchall_e
    move-exception p0

    goto/16 :goto_360

    .line 283
    :cond_11
    iget-object v5, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-eqz v5, :cond_3a

    .line 284
    invoke-static {v5}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v5

    .line 285
    invoke-virtual {v5}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setSsid(Ljava/util/ArrayList;)Z

    move-result v6

    if-nez v6, :cond_3a

    .line 286
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    monitor-exit v3

    return v4

    .line 291
    :cond_3a
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_59

    .line 293
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v5

    .line 294
    invoke-direct {p0, v5}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setBssid([B)Z

    move-result v5

    if-nez v5, :cond_59

    .line 295
    const-string p0, "SupplicantStaNetworkHal"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    monitor-exit v3

    return v4

    .line 300
    :cond_59
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setScanSsid(Z)Z

    move-result v1

    if-nez v1, :cond_80

    .line 301
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": failed to set hiddenSSID: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    monitor-exit v3

    return v4

    .line 305
    :cond_80
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    .line 306
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v1

    if-nez v1, :cond_93

    .line 308
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "No available security params."

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    monitor-exit v3

    return v4

    .line 311
    :cond_93
    const-string v2, "SupplicantStaNetworkHal"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isRequirePmf()Z

    move-result v0

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 313
    invoke-static {p1, v0, v2}, Lcom/android/server/wifi/util/NativeUtil;->getOptimalPmfSettingForConfig(Landroid/net/wifi/WifiConfiguration;ZLcom/android/server/wifi/WifiGlobals;)Z

    move-result v0

    .line 316
    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setRequirePmf(Z)Z

    move-result v0

    if-nez v0, :cond_d3

    .line 317
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": failed to set requirePMF: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p1, Landroid/net/wifi/WifiConfiguration;->requirePmf:Z

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    monitor-exit v3

    return v4

    .line 321
    :cond_d3
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedKeyManagement()Ljava/util/BitSet;

    move-result-object v0

    .line 322
    invoke-virtual {v0}, Ljava/util/BitSet;->cardinality()I

    move-result v2

    if-eqz v2, :cond_113

    .line 324
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->addPskSaeUpgradableTypeFlagsIfSupported(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;)Ljava/util/BitSet;

    move-result-object v0

    .line 327
    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->addFastTransitionFlags(Ljava/util/BitSet;)Ljava/util/BitSet;

    move-result-object v0

    .line 329
    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->addSha256KeyMgmtFlags(Ljava/util/BitSet;)Ljava/util/BitSet;

    move-result-object v0

    .line 330
    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->wifiConfigurationToSupplicantKeyMgmtMask(Ljava/util/BitSet;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setKeyMgmt(I)Z

    move-result v2

    if-nez v2, :cond_fc

    .line 331
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "failed to set Key Management"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    monitor-exit v3

    return v4

    :cond_fc
    const/16 v2, 0xa

    .line 335
    invoke-virtual {v0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_113

    .line 336
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->saveSuiteBConfig(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-nez v2, :cond_113

    .line 337
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "Failed to set Suite-B-192 configuration"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    monitor-exit v3

    return v4

    .line 342
    :cond_113
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedProtocols()Ljava/util/BitSet;

    move-result-object v2

    .line 343
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v5

    if-eqz v5, :cond_136

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 345
    invoke-static {p1}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForEnterpriseNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v6

    .line 344
    invoke-static {v2, v5, v6}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->wifiConfigurationToSupplicantProtoMask(Ljava/util/BitSet;Lcom/android/server/wifi/WifiGlobals;Z)I

    move-result v2

    .line 343
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setProto(I)Z

    move-result v2

    if-nez v2, :cond_136

    .line 346
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "failed to set Security Protocol"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    monitor-exit v3

    return v4

    .line 350
    :cond_136
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedAuthAlgorithms()Ljava/util/BitSet;

    move-result-object v2

    .line 351
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v5

    if-eqz v5, :cond_153

    .line 352
    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->wifiConfigurationToSupplicantAuthAlgMask(Ljava/util/BitSet;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setAuthAlg(I)Z

    move-result v2

    if-nez v2, :cond_153

    .line 354
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "failed to set AuthAlgorithm"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    monitor-exit v3

    return v4

    .line 359
    :cond_153
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedGroupCiphers()Ljava/util/BitSet;

    move-result-object v2

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 358
    invoke-static {p1, v2, v5}, Lcom/android/server/wifi/util/NativeUtil;->getOptimalGroupCiphersForConfig(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;Lcom/android/server/wifi/WifiGlobals;)Ljava/util/BitSet;

    move-result-object v2

    .line 360
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v5

    if-eqz v5, :cond_176

    .line 361
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->wifiConfigurationToSupplicantGroupCipherMask(Ljava/util/BitSet;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setGroupCipher(I)Z

    move-result v2

    if-nez v2, :cond_176

    .line 363
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "failed to set Group Cipher"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    monitor-exit v3

    return v4

    .line 368
    :cond_176
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->getAllowedPairwiseCiphers()Ljava/util/BitSet;

    move-result-object v2

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 367
    invoke-static {p1, v2, v5}, Lcom/android/server/wifi/util/NativeUtil;->getOptimalPairwiseCiphersForConfig(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;Lcom/android/server/wifi/WifiGlobals;)Ljava/util/BitSet;

    move-result-object v2

    .line 369
    invoke-virtual {v2}, Ljava/util/BitSet;->cardinality()I

    move-result v5

    if-eqz v5, :cond_199

    .line 370
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->wifiConfigurationToSupplicantPairwiseCipherMask(Ljava/util/BitSet;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setPairwiseCipher(I)Z

    move-result v2

    if-nez v2, :cond_199

    .line 372
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "failed to set PairwiseCipher"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    monitor-exit v3

    return v4

    .line 378
    :cond_199
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    const/16 v5, 0x8

    const/4 v6, 0x1

    if-eqz v2, :cond_219

    const/4 v2, 0x7

    .line 379
    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2
    :try_end_1a5
    .catchall {:try_start_c .. :try_end_1a5} :catchall_e

    .line 384
    iget-object v7, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    if-eqz v2, :cond_1b8

    .line 380
    :try_start_1a9
    invoke-direct {p0, v7}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setPskPassphrase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_219

    .line 381
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "failed to set wapi psk passphrase"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    monitor-exit v3

    return v4

    .line 384
    :cond_1b8
    const-string v2, "\""

    invoke-virtual {v7, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1f6

    .line 385
    invoke-virtual {v0, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_1db

    .line 387
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 388
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->removeEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 387
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setSaePassword(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1db

    .line 389
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "failed to set sae password"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    monitor-exit v3

    return v4

    .line 393
    :cond_1db
    invoke-virtual {v0, v6}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_219

    .line 394
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 395
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->removeEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 394
    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setPskPassphrase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_219

    .line 396
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "failed to set psk passphrase"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    monitor-exit v3

    return v4

    .line 401
    :cond_1f6
    invoke-virtual {v0, v6}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-nez v2, :cond_204

    .line 402
    invoke-virtual {v0, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-eqz v2, :cond_204

    .line 404
    monitor-exit v3

    return v4

    .line 406
    :cond_204
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setPsk([B)Z

    move-result v2

    if-nez v2, :cond_219

    .line 407
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "failed to set psk"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    monitor-exit v3

    return v4

    .line 414
    :cond_219
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    if-eqz v2, :cond_24e

    move v2, v4

    move v7, v2

    .line 415
    :goto_21f
    iget-object v8, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    array-length v9, v8

    if-ge v2, v9, :cond_24f

    .line 416
    aget-object v8, v8, v2

    if-eqz v8, :cond_24b

    .line 418
    invoke-static {v8}, Lcom/android/server/wifi/util/NativeUtil;->hexOrQuotedStringToBytes(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v7

    .line 417
    invoke-direct {p0, v2, v7}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setWepKey(ILjava/util/ArrayList;)Z

    move-result v7

    if-nez v7, :cond_24a

    .line 419
    const-string p0, "SupplicantStaNetworkHal"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "failed to set wep_key "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    monitor-exit v3

    return v4

    :cond_24a
    move v7, v6

    :cond_24b
    add-int/lit8 v2, v2, 0x1

    goto :goto_21f

    :cond_24e
    move v7, v4

    :cond_24f
    if-eqz v7, :cond_273

    .line 428
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setWepTxKeyIdx(I)Z

    move-result v2

    if-nez v2, :cond_273

    .line 429
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "failed to set wep_tx_keyidx: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    monitor-exit v3

    return v4

    .line 434
    :cond_273
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 435
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v7

    if-eqz v7, :cond_285

    .line 436
    const-string v7, "fqdn"

    iget-object v8, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-interface {v2, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    :cond_285
    const-string v7, "configKey"

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 439
    const-string v7, "creatorUid"

    iget v8, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v2, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 440
    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->createNetworkExtra(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setIdStr(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2ac

    .line 441
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "failed to set id string"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 442
    monitor-exit v3

    return v4

    .line 445
    :cond_2ac
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->updateIdentifier:Ljava/lang/String;

    if-eqz v2, :cond_2c5

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->updateIdentifier:Ljava/lang/String;

    .line 446
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setUpdateIdentifier(I)Z

    move-result v2

    if-nez v2, :cond_2c5

    .line 447
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "failed to set update identifier"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    monitor-exit v3

    return v4

    .line 451
    :cond_2c5
    invoke-virtual {v0, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_304

    .line 452
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_4StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaNetwork;

    move-result-object v0

    if-eqz v0, :cond_304

    .line 461
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeH2eSupported()Z

    move-result v0

    if-nez v0, :cond_2e8

    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isSaeH2eOnlyMode()Z

    move-result v0

    if-eqz v0, :cond_2e8

    .line 462
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "This device does not support SAE H2E."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    monitor-exit v3

    return v4

    .line 465
    :cond_2e8
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeH2eSupported()Z

    move-result v0

    .line 470
    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isSaeH2eOnlyMode()Z

    move-result v1

    if-eqz v1, :cond_2f5

    const/4 v0, 0x2

    .line 474
    :cond_2f5
    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setSaeH2eMode(B)Z

    move-result v0

    if-nez v0, :cond_304

    .line 475
    const-string p0, "SupplicantStaNetworkHal"

    const-string p1, "failed to set H2E preference."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    monitor-exit v3

    return v4

    .line 480
    :cond_304
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v0, :cond_356

    .line 481
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_356

    .line 482
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v0

    if-ne v0, v5, :cond_34a

    .line 484
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const-string v1, "wapi_cert_suite"

    .line 485
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->getFieldValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 486
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_348

    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setWapiCertSuite(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_348

    .line 487
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": failed to set WAPI certificate suite: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    monitor-exit v3

    return v4

    .line 491
    :cond_348
    monitor-exit v3

    return v6

    .line 492
    :cond_34a
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->saveWifiEnterpriseConfig(Ljava/lang/String;Landroid/net/wifi/WifiEnterpriseConfig;)Z

    move-result v0

    if-nez v0, :cond_356

    .line 493
    monitor-exit v3

    return v4

    .line 498
    :cond_356
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->tryRegisterCallback(ILjava/lang/String;)Z

    move-result p0

    monitor-exit v3

    return p0

    .line 499
    :goto_360
    monitor-exit v3
    :try_end_361
    .catchall {:try_start_1a9 .. :try_end_361} :catchall_e

    throw p0
.end method

.method public select()Z
    .registers 5

    .line 3210
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3212
    :try_start_3
    const-string v1, "select"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 3214
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->select()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v1

    .line 3215
    const-string v3, "select"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception v1

    .line 3217
    const-string v3, "select"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3218
    monitor-exit v0

    return v2

    .line 3220
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method public sendNetworkEapIdentityResponse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 3483
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3486
    :try_start_5
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    .line 3488
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_18

    .line 3489
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    goto :goto_19

    :catchall_14
    move-exception p0

    goto :goto_3b

    :catch_16
    move-exception p0

    goto :goto_1f

    :cond_18
    const/4 v3, 0x0

    .line 3491
    :goto_19
    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->sendNetworkEapIdentityResponse(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    move-result p0
    :try_end_1d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_1d} :catch_16
    .catchall {:try_start_5 .. :try_end_1d} :catchall_14

    :try_start_1d
    monitor-exit v1

    return p0

    .line 3493
    :goto_1f
    const-string v2, "SupplicantStaNetworkHal"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3494
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 3496
    :goto_3b
    monitor-exit v1
    :try_end_3c
    .catchall {:try_start_1d .. :try_end_3c} :catchall_14

    throw p0
.end method

.method public sendNetworkEapSimGsmAuthFailure()Z
    .registers 5

    .line 3290
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3292
    :try_start_3
    const-string v1, "sendNetworkEapSimGsmAuthFailure"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 3294
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->sendNetworkEapSimGsmAuthFailure()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v1

    .line 3295
    const-string v3, "sendNetworkEapSimGsmAuthFailure"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception v1

    .line 3297
    const-string v3, "sendNetworkEapSimGsmAuthFailure"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3298
    monitor-exit v0

    return v2

    .line 3300
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method public sendNetworkEapSimGsmAuthResponse(Ljava/lang/String;)Z
    .registers 12

    .line 3230
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 3232
    :try_start_4
    sget-object v2, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->GSM_AUTH_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 3233
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 3235
    :goto_f
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    const/4 v5, 0x2

    if-eqz v4, :cond_b5

    .line 3236
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v4

    if-eq v4, v5, :cond_3a

    .line 3237
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Malformed gsm auth response params: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_32
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_32} :catch_37
    .catchall {:try_start_4 .. :try_end_32} :catchall_34

    .line 3238
    :try_start_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_34

    return v1

    :catchall_34
    move-exception p0

    goto/16 :goto_f9

    :catch_37
    move-exception p0

    goto/16 :goto_e1

    .line 3240
    :cond_3a
    :try_start_3a
    new-instance v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimGsmAuthParams;

    invoke-direct {v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimGsmAuthParams;-><init>()V

    const/16 v6, 0x8

    .line 3242
    new-array v6, v6, [B

    iput-object v6, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimGsmAuthParams;->kc:[B

    const/4 v6, 0x4

    .line 3243
    new-array v6, v6, [B

    iput-object v6, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimGsmAuthParams;->sres:[B

    const/4 v6, 0x1

    .line 3244
    invoke-virtual {v2, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v7

    if-eqz v7, :cond_99

    .line 3245
    array-length v8, v7

    iget-object v9, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimGsmAuthParams;->kc:[B

    array-length v9, v9

    if-eq v8, v9, :cond_5c

    goto :goto_99

    .line 3249
    :cond_5c
    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v6

    if-eqz v6, :cond_7d

    .line 3250
    array-length v8, v6

    iget-object v9, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimGsmAuthParams;->sres:[B

    array-length v9, v9

    if-eq v8, v9, :cond_6d

    goto :goto_7d

    .line 3254
    :cond_6d
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimGsmAuthParams;->kc:[B

    array-length v8, v5

    invoke-static {v7, v1, v5, v1, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3255
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimGsmAuthParams;->sres:[B

    array-length v7, v5

    invoke-static {v6, v1, v5, v1, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3256
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 3251
    :cond_7d
    :goto_7d
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid sres value: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_97
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3a .. :try_end_97} :catch_37
    .catchall {:try_start_3a .. :try_end_97} :catchall_34

    .line 3252
    :try_start_97
    monitor-exit v0
    :try_end_98
    .catchall {:try_start_97 .. :try_end_98} :catchall_34

    return v1

    .line 3246
    :cond_99
    :goto_99
    :try_start_99
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid kc value: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_99 .. :try_end_b3} :catch_37
    .catchall {:try_start_99 .. :try_end_b3} :catchall_34

    .line 3247
    :try_start_b3
    monitor-exit v0
    :try_end_b4
    .catchall {:try_start_b3 .. :try_end_b4} :catchall_34

    return v1

    .line 3259
    :cond_b5
    :try_start_b5
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x3

    if-gt v2, v4, :cond_c9

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v2, v5, :cond_c3

    goto :goto_c9

    .line 3263
    :cond_c3
    invoke-direct {p0, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->sendNetworkEapSimGsmAuthResponse(Ljava/util/ArrayList;)Z

    move-result p0
    :try_end_c7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b5 .. :try_end_c7} :catch_37
    .catchall {:try_start_b5 .. :try_end_c7} :catchall_34

    :try_start_c7
    monitor-exit v0
    :try_end_c8
    .catchall {:try_start_c7 .. :try_end_c8} :catchall_34

    return p0

    .line 3260
    :cond_c9
    :goto_c9
    :try_start_c9
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Malformed gsm auth response params: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_df
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c9 .. :try_end_df} :catch_37
    .catchall {:try_start_c9 .. :try_end_df} :catchall_34

    .line 3261
    :try_start_df
    monitor-exit v0

    return v1

    .line 3265
    :goto_e1
    const-string v2, "SupplicantStaNetworkHal"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Illegal argument "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3266
    monitor-exit v0

    return v1

    .line 3268
    :goto_f9
    monitor-exit v0
    :try_end_fa
    .catchall {:try_start_df .. :try_end_fa} :catchall_34

    throw p0
.end method

.method public sendNetworkEapSimUmtsAuthFailure()Z
    .registers 5

    .line 3409
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3411
    :try_start_3
    const-string v1, "sendNetworkEapSimUmtsAuthFailure"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 3413
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->sendNetworkEapSimUmtsAuthFailure()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object v1

    .line 3414
    const-string v3, "sendNetworkEapSimUmtsAuthFailure"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception v1

    .line 3416
    const-string v3, "sendNetworkEapSimUmtsAuthFailure"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3417
    monitor-exit v0

    return v2

    .line 3419
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method public sendNetworkEapSimUmtsAuthResponse(Ljava/lang/String;)Z
    .registers 14

    .line 3310
    const-string v0, "Malformed umts auth response params: "

    const-string v1, "Invalid ik value: "

    const-string v2, "Invalid ck value: "

    const-string v3, "Invalid res value: "

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v4

    const/4 v5, 0x0

    .line 3312
    :try_start_c
    sget-object v6, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->UMTS_AUTH_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v6, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 3313
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    if-eqz v7, :cond_c6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v7

    const/4 v8, 0x3

    if-eq v7, v8, :cond_21

    goto/16 :goto_c6

    .line 3317
    :cond_21
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimUmtsAuthParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimUmtsAuthParams;-><init>()V

    const/4 v7, 0x1

    .line 3319
    invoke-virtual {v6, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v9

    if-eqz v9, :cond_af

    .line 3320
    array-length v10, v9

    iget-object v11, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimUmtsAuthParams;->ik:[B

    array-length v11, v11

    if-eq v10, v11, :cond_39

    goto/16 :goto_af

    :cond_39
    const/4 v1, 0x2

    .line 3324
    invoke-virtual {v6, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v7

    if-eqz v7, :cond_98

    .line 3325
    array-length v10, v7

    iget-object v11, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimUmtsAuthParams;->ck:[B

    array-length v11, v11

    if-eq v10, v11, :cond_4b

    goto :goto_98

    .line 3329
    :cond_4b
    invoke-virtual {v6, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v1

    if-eqz v1, :cond_81

    .line 3330
    array-length v2, v1

    if-nez v2, :cond_59

    goto :goto_81

    .line 3334
    :cond_59
    iget-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimUmtsAuthParams;->ik:[B

    array-length v3, v2

    invoke-static {v9, v5, v2, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3335
    iget-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimUmtsAuthParams;->ck:[B

    array-length v3, v2

    invoke-static {v7, v5, v2, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3336
    array-length v2, v1

    move v3, v5

    :goto_67
    if-ge v3, v2, :cond_7b

    aget-byte v6, v1, v3

    .line 3337
    iget-object v7, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimUmtsAuthParams;->res:Ljava/util/ArrayList;

    invoke-static {v6}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_67

    :catchall_77
    move-exception p0

    goto :goto_f1

    :catch_79
    move-exception p0

    goto :goto_d9

    .line 3339
    :cond_7b
    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->sendNetworkEapSimUmtsAuthResponse(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork$NetworkResponseEapSimUmtsAuthParams;)Z

    move-result p0
    :try_end_7f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_7f} :catch_79
    .catchall {:try_start_c .. :try_end_7f} :catchall_77

    :try_start_7f
    monitor-exit v4
    :try_end_80
    .catchall {:try_start_7f .. :try_end_80} :catchall_77

    return p0

    .line 3331
    :cond_81
    :goto_81
    :try_start_81
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_96
    .catch Ljava/lang/IllegalArgumentException; {:try_start_81 .. :try_end_96} :catch_79
    .catchall {:try_start_81 .. :try_end_96} :catchall_77

    .line 3332
    :try_start_96
    monitor-exit v4
    :try_end_97
    .catchall {:try_start_96 .. :try_end_97} :catchall_77

    return v5

    .line 3326
    :cond_98
    :goto_98
    :try_start_98
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ad
    .catch Ljava/lang/IllegalArgumentException; {:try_start_98 .. :try_end_ad} :catch_79
    .catchall {:try_start_98 .. :try_end_ad} :catchall_77

    .line 3327
    :try_start_ad
    monitor-exit v4
    :try_end_ae
    .catchall {:try_start_ad .. :try_end_ae} :catchall_77

    return v5

    .line 3321
    :cond_af
    :goto_af
    :try_start_af
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_af .. :try_end_c4} :catch_79
    .catchall {:try_start_af .. :try_end_c4} :catchall_77

    .line 3322
    :try_start_c4
    monitor-exit v4
    :try_end_c5
    .catchall {:try_start_c4 .. :try_end_c5} :catchall_77

    return v5

    .line 3314
    :cond_c6
    :goto_c6
    :try_start_c6
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c6 .. :try_end_d7} :catch_79
    .catchall {:try_start_c6 .. :try_end_d7} :catchall_77

    .line 3315
    :try_start_d7
    monitor-exit v4

    return v5

    .line 3341
    :goto_d9
    const-string v0, "SupplicantStaNetworkHal"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal argument "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3342
    monitor-exit v4

    return v5

    .line 3344
    :goto_f1
    monitor-exit v4
    :try_end_f2
    .catchall {:try_start_d7 .. :try_end_f2} :catchall_77

    throw p0
.end method

.method public sendNetworkEapSimUmtsAutsResponse(Ljava/lang/String;)Z
    .registers 11

    .line 3371
    const-string v0, "Illegal argument "

    const-string v1, "Malformed umts auts response params: "

    const-string v2, "Invalid auts value: "

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    const/4 v4, 0x0

    .line 3373
    :try_start_a
    sget-object v5, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->UMTS_AUTS_RESPONSE_PARAMS_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v5, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 3374
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_4f

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v6

    const/4 v7, 0x1

    if-eq v6, v7, :cond_1e

    goto :goto_4f

    .line 3378
    :cond_1e
    invoke-virtual {v5, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v1

    if-eqz v1, :cond_38

    .line 3379
    array-length v6, v1

    const/16 v8, 0xe

    if-eq v6, v8, :cond_2e

    goto :goto_38

    .line 3383
    :cond_2e
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->sendNetworkEapSimUmtsAutsResponse([B)Z

    move-result p0
    :try_end_32
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_32} :catch_36
    .catchall {:try_start_a .. :try_end_32} :catchall_34

    :try_start_32
    monitor-exit v3
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_34

    return p0

    :catchall_34
    move-exception p0

    goto :goto_75

    :catch_36
    move-exception p0

    goto :goto_62

    .line 3380
    :cond_38
    :goto_38
    :try_start_38
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_38 .. :try_end_4d} :catch_36
    .catchall {:try_start_38 .. :try_end_4d} :catchall_34

    .line 3381
    :try_start_4d
    monitor-exit v3
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_34

    return v4

    .line 3375
    :cond_4f
    :goto_4f
    :try_start_4f
    const-string p0, "SupplicantStaNetworkHal"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_60
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4f .. :try_end_60} :catch_36
    .catchall {:try_start_4f .. :try_end_60} :catchall_34

    .line 3376
    :try_start_60
    monitor-exit v3

    return v4

    .line 3385
    :goto_62
    const-string v1, "SupplicantStaNetworkHal"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3386
    monitor-exit v3

    return v4

    .line 3388
    :goto_75
    monitor-exit v3
    :try_end_76
    .catchall {:try_start_60 .. :try_end_76} :catchall_34

    throw p0
.end method

.method public setBssid(Ljava/lang/String;)Z
    .registers 6

    .line 1480
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1482
    :try_start_5
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setBssid([B)Z

    move-result p0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_11
    .catchall {:try_start_5 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v1

    return p0

    :catchall_f
    move-exception p0

    goto :goto_26

    :catch_11
    move-exception p0

    .line 1484
    const-string v2, "SupplicantStaNetworkHal"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1485
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 1487
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_f

    throw p0
.end method

.method public setEapAnonymousIdentity(Ljava/util/ArrayList;)Z
    .registers 5

    .line 1959
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1961
    :try_start_3
    const-string v1, "setEapAnonymousIdentity"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 1963
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mISupplicantStaNetwork:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->setEapAnonymousIdentity(Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1964
    const-string v1, "setEapAnonymousIdentity"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 1966
    const-string v1, "setEapAnonymousIdentity"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1967
    monitor-exit v0

    return v2

    .line 1969
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method public setPmkCache(Ljava/util/ArrayList;)Z
    .registers 5

    .line 3622
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3624
    :try_start_3
    const-string v1, "setPmkCache"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkISupplicantStaNetworkAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_34

    .line 3630
    :cond_10
    :try_start_10
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getV1_3StaNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object v1

    if-eqz v1, :cond_24

    .line 3633
    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->setPmkCache(Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 3634
    const-string v1, "setPmkCache"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_20} :catch_22
    .catchall {:try_start_10 .. :try_end_20} :catchall_e

    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_e

    return p0

    :catch_22
    move-exception p1

    goto :goto_2d

    .line 3636
    :cond_24
    :try_start_24
    const-string p1, "SupplicantStaNetworkHal"

    const-string v1, "Cannot get ISupplicantStaNetwork V1.3"

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_2b} :catch_22
    .catchall {:try_start_24 .. :try_end_2b} :catchall_e

    .line 3637
    :try_start_2b
    monitor-exit v0

    return v2

    .line 3640
    :goto_2d
    const-string v1, "setPmkCache"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3641
    monitor-exit v0

    return v2

    .line 3643
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_2b .. :try_end_35} :catchall_e

    throw p0
.end method
