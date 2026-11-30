.class public Lcom/android/internal/telephony/PhoneSubInfoController;
.super Lcom/android/internal/telephony/IPhoneSubInfo$Stub;
.source "PhoneSubInfoController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;,
        Lcom/android/internal/telephony/PhoneSubInfoController$PermissionCheckHelper;
    }
.end annotation


# instance fields
.field private blacklist mAppOps:Landroid/app/AppOpsManager;

.field private final greylist-max-r mContext:Landroid/content/Context;
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation
.end field

.field private blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

.field private blacklist mPackageManager:Landroid/content/pm/PackageManager;

.field private final blacklist mVendorApiLevel:I


# direct methods
.method public static synthetic blacklist $r8$lambda$-5_4gI1czIoTs5co1DlRQ88op3Y(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getVoiceMailNumberForSubscriber$12(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$0oWJMbYSPpJQGanG4AAGKYmIfVU(Lcom/android/internal/telephony/PhoneSubInfoController;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$callPhoneMethodForSubIdWithModifyCheck$26(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$0yV2PvodQYVbibO0ISy965E9vUg(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getIccSerialNumberForSubscriber$8(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$1-3CjpC_wz80O20CAZj2oITvxLw(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getDeviceIdForPhone$0(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$1NmJoAUj2S5vPbyKXrE8YwF-3B4(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$callPhoneMethodForSubIdWithReadSubscriberIdentifiersCheck$24(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$1NqsuCt5dgbj5lx47bQiDoMivtE(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;ILcom/android/internal/telephony/Phone;)Landroid/telephony/ImsiEncryptionInfo;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getCarrierInfoForImsiEncryption$3(Ljava/lang/String;ILcom/android/internal/telephony/Phone;)Landroid/telephony/ImsiEncryptionInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$6pHeRo4EG9SjoijvFkVNcy3KbcY(Lcom/android/internal/telephony/PhoneSubInfoController;ILcom/android/internal/telephony/Phone;)Landroid/net/Uri;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getSmscIdentity$28(ILcom/android/internal/telephony/Phone;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$B-9UzJydLkE2wx5ixau0PbLkeHU(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getNaiForSubscriber$1(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$D3ob_ZCvMF-QW49byqEBuMpBFpA(Lcom/android/internal/telephony/Phone;)[Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getIsimImpu$16(Lcom/android/internal/telephony/Phone;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$DiQVSiCsP2VhNeAfF7zu8f7ASHw(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getGroupIdLevel1ForSubscriber$21(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$Gaa--krdRJL_HsiLPA_r9Sp0jQQ(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getLine1AlphaTagForSubscriber$10(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$HAddreWi61BWCSjKxVt9WxMudD8(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getVoiceMailAlphaTagForSubscriber$13(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$HzVGg9l4VAVuNLe-qmdyGuSAF1E(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$callPhoneMethodForSubIdWithReadCheck$22(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$PIGnDJQvsszOw5EZJqKkFfUPftY(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;IILjava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getIccSimChallengeResponse$20(Ljava/lang/String;IILjava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$PzR7WVoZUwpnGAD1Zpm5Wf-xNU0(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$callPhoneMethodForSubIdWithReadPhoneNumberCheck$27(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$QA4m81okqK7dbPe2EYaPlWKbqeQ(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getLine1NumberForSubscriber$9(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$QLcP_6KbklBCVBOzZ24lrh0w_D0(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getIsimImpi$14(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$QYZn-xpOxq2zmWXTxPmcyApmH0w(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getDeviceSvnUsingSubId$6(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$TCbG42IrcggCYvzXxKUy6cVh3Ok(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$callPhoneMethodForSubIdWithReadDeviceIdentifiersCheck$23(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$e3Bsu0mofAg6jQzKS_cpG8XojnA(Landroid/telephony/ImsiEncryptionInfo;Lcom/android/internal/telephony/Phone;)Ljava/lang/Object;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$setCarrierInfoForImsiEncryption$4(Landroid/telephony/ImsiEncryptionInfo;Lcom/android/internal/telephony/Phone;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$g2BsDTtxKrtnNI_knedhGXlxBm4(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getSubscriberIdForSubscriber$7(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$pGjrcxYEaJqqEaEV7O2Wj9WwXqw(Lcom/android/internal/telephony/PhoneSubInfoController;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceIccSimChallengeResponsePermission(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$qfxvWKMmxL1deFyIw-Lp1zWmg5U(Lcom/android/internal/telephony/PhoneSubInfoController;ILcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getSimServiceTable$19(ILcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$r9spsBV5RV1FKoZd_6r8ohGAW_Y(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/Object;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$resetCarrierKeysForImsiEncryption$5(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$rl8-Sq7z9UFZoY4qXNM_QbqS_2I(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$callPhoneMethodForSubIdWithPrivilegedCheck$25(Ljava/lang/String;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$s7D2J_hVjFHRfyl0J0psGu83MUk(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getImeiForSubscriber$2(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$t3-0FlnLyRa4re1dmWiP1ahfaOM(Lcom/android/internal/telephony/PhoneSubInfoController;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getIsimIst$17(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$tp3g0kkY9kP5701LPzaJRNQoaKM(Lcom/android/internal/telephony/PhoneSubInfoController;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getIsimDomain$15(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$wkX2_xK8rKAX6sqqoYhnJMhRa40(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getMsisdnForSubscriber$11(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$yGfwbPXQanq8iyiiJ92d39dODO8(Lcom/android/internal/telephony/Phone;)[Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->lambda$getIsimPcscf$18(Lcom/android/internal/telephony/Phone;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 58
    const-class v0, Lcom/android/internal/telephony/PhoneSubInfoController;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 3

    .line 71
    new-instance v0, Lcom/android/internal/telephony/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/FeatureFlagsImpl;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/PhoneSubInfoController;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 5

    .line 74
    invoke-direct {p0}, Lcom/android/internal/telephony/IPhoneSubInfo$Stub;-><init>()V

    .line 76
    invoke-static {}, Landroid/telephony/TelephonyFrameworkInitializer;->getTelephonyServiceManager()Landroid/os/TelephonyServiceManager;

    move-result-object v0

    .line 77
    invoke-virtual {v0}, Landroid/os/TelephonyServiceManager;->getPhoneSubServiceRegisterer()Landroid/os/TelephonyServiceManager$ServiceRegisterer;

    move-result-object v0

    .line 78
    invoke-virtual {v0}, Landroid/os/TelephonyServiceManager$ServiceRegisterer;->get()Landroid/os/IBinder;

    move-result-object v1

    if-nez v1, :cond_14

    .line 79
    invoke-virtual {v0, p0}, Landroid/os/TelephonyServiceManager$ServiceRegisterer;->register(Landroid/os/IBinder;)V

    .line 81
    :cond_14
    const-class v0, Landroid/app/AppOpsManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    iput-object v0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mAppOps:Landroid/app/AppOpsManager;

    .line 82
    iput-object p1, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mContext:Landroid/content/Context;

    .line 83
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 84
    iput-object p2, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 85
    const-string p1, "ro.vendor.api_level"

    sget p2, Landroid/os/Build$VERSION;->DEVICE_INITIAL_SDK_INT:I

    invoke-static {p1, p2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mVendorApiLevel:I

    return-void
.end method

.method private blacklist callPhoneMethodForPhoneIdWithReadDeviceIdentifiersCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;
    .registers 8
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 728
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v0

    if-nez v0, :cond_7

    const/4 p1, 0x0

    .line 731
    :cond_7
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_f

    return-object v0

    .line 735
    :cond_f
    iget-object p0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mContext:Landroid/content/Context;

    .line 736
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    .line 735
    invoke-static {p0, v1, p2, p3, p4}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadDeviceIdentifiers(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1c

    return-object v0

    .line 740
    :cond_1c
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p2

    .line 742
    :try_start_20
    invoke-interface {p5, p1}, Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;->callMethod(Lcom/android/internal/telephony/Phone;)Ljava/lang/Object;

    move-result-object p0
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_28

    .line 744
    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_28
    move-exception p0

    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 745
    throw p0
.end method

.method private blacklist callPhoneMethodForSubIdWithModifyCheck(ILjava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 707
    new-instance v6, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda25;

    invoke-direct {v6, p0}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda25;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodWithPermissionCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;Lcom/android/internal/telephony/PhoneSubInfoController$PermissionCheckHelper;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private blacklist callPhoneMethodForSubIdWithPrivilegedCheck(ILjava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/String;",
            "Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 698
    new-instance v6, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda28;

    invoke-direct {v6, p0, p2}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda28;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodWithPermissionCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;Lcom/android/internal/telephony/PhoneSubInfoController$PermissionCheckHelper;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private blacklist callPhoneMethodForSubIdWithReadCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;
    .registers 13
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 669
    new-instance v6, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda26;

    invoke-direct {v6}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda26;-><init>()V

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodWithPermissionCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;Lcom/android/internal/telephony/PhoneSubInfoController$PermissionCheckHelper;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private blacklist callPhoneMethodForSubIdWithReadDeviceIdentifiersCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;
    .registers 13
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 679
    new-instance v6, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda24;

    invoke-direct {v6}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda24;-><init>()V

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodWithPermissionCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;Lcom/android/internal/telephony/PhoneSubInfoController$PermissionCheckHelper;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private blacklist callPhoneMethodForSubIdWithReadPhoneNumberCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;
    .registers 13
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 717
    new-instance v6, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda29;

    invoke-direct {v6}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda29;-><init>()V

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodWithPermissionCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;Lcom/android/internal/telephony/PhoneSubInfoController$PermissionCheckHelper;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private blacklist callPhoneMethodForSubIdWithReadSubscriberIdentifiersCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;
    .registers 13
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 689
    new-instance v6, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda27;

    invoke-direct {v6}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda27;-><init>()V

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodWithPermissionCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;Lcom/android/internal/telephony/PhoneSubInfoController$PermissionCheckHelper;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private blacklist callPhoneMethodWithPermissionCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;Lcom/android/internal/telephony/PhoneSubInfoController$PermissionCheckHelper;)Ljava/lang/Object;
    .registers 13
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper<",
            "TT;>;",
            "Lcom/android/internal/telephony/PhoneSubInfoController$PermissionCheckHelper;",
            ")TT;"
        }
    .end annotation

    .line 647
    iget-object v1, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mContext:Landroid/content/Context;

    move-object v0, p6

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-interface/range {v0 .. v5}, Lcom/android/internal/telephony/PhoneSubInfoController$PermissionCheckHelper;->checkPermission(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_f

    return-object p3

    .line 652
    :cond_f
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 654
    :try_start_13
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/PhoneSubInfoController;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p0

    if-eqz p0, :cond_23

    .line 656
    invoke-interface {p5, p0}, Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;->callMethod(Lcom/android/internal/telephony/Phone;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1d
    .catchall {:try_start_13 .. :try_end_1d} :catchall_21

    .line 662
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_21
    move-exception p0

    goto :goto_27

    :cond_23
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p3

    :goto_27
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 663
    throw p0
.end method

.method private blacklist enforceCallingPackageUidMatched(Ljava/lang/String;)V
    .registers 3

    .line 350
    :try_start_0
    iget-object p0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mAppOps:Landroid/app/AppOpsManager;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception p0

    .line 352
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "188677422"

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const v0, 0x534e4554

    invoke-static {v0, p1}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 353
    throw p0
.end method

.method private blacklist enforceIccSimChallengeResponsePermission(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 359
    invoke-static {p1, p3, p4, p5}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfUseIccAuthWithDeviceIdentifier(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    const/4 p3, 0x1

    if-eqz p1, :cond_8

    return p3

    .line 364
    :cond_8
    invoke-direct {p0, p2, p5}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforcePrivilegedPermissionOrCarrierPrivilege(ILjava/lang/String;)V

    return p3
.end method

.method private blacklist enforceModifyPermission()V
    .registers 3

    .line 390
    iget-object p0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    const-string v1, "Requires MODIFY_PHONE_STATE"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private blacklist enforcePrivilegedPermissionOrCarrierPrivilege(ILjava/lang/String;)V
    .registers 5

    .line 377
    iget-object v0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 383
    :cond_b
    iget-object p0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mContext:Landroid/content/Context;

    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/TelephonyPermissions;->enforceCallingOrSelfCarrierPrivilege(Landroid/content/Context;ILjava/lang/String;)V

    return-void
.end method

.method private blacklist enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    if-eqz p1, :cond_46

    .line 800
    iget-object v0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mPackageManager:Landroid/content/pm/PackageManager;

    if-nez v0, :cond_7

    goto :goto_46

    .line 804
    :cond_7
    iget-object v0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->enforceTelephonyFeatureMappingForPublicApis()Z

    move-result v0

    if-eqz v0, :cond_46

    const-wide/32 v0, 0x11c2f5c6

    .line 806
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v2

    .line 805
    invoke-static {v0, v1, p1, v2}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JLjava/lang/String;Landroid/os/UserHandle;)Z

    move-result p1

    if-eqz p1, :cond_46

    iget p1, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mVendorApiLevel:I

    const/16 v0, 0x23

    if-ge p1, v0, :cond_23

    goto :goto_46

    .line 814
    :cond_23
    iget-object p0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {p0, p2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2c

    return-void

    .line 815
    :cond_2c
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " is unsupported without "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_46
    :goto_46
    return-void
.end method

.method private blacklist getCurrentPackageName()Ljava/lang/String;
    .registers 3
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 788
    iget-object p0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mPackageManager:Landroid/content/pm/PackageManager;

    const/4 v0, 0x0

    if-nez p0, :cond_6

    return-object v0

    .line 789
    :cond_6
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_11

    goto :goto_14

    :cond_11
    const/4 v0, 0x0

    .line 790
    aget-object v0, p0, v0

    :goto_14
    return-object v0
.end method

.method private greylist-max-r getDefaultSubscription()I
    .registers 1
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 396
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultSubscription()I

    move-result p0

    return p0
.end method

.method private greylist-max-r getPhone(I)Lcom/android/internal/telephony/Phone;
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 341
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result p0

    .line 342
    invoke-static {p0}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result p1

    if-nez p1, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 345
    :cond_c
    invoke-static {p0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$callPhoneMethodForSubIdWithModifyCheck$26(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 709
    invoke-direct {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceModifyPermission()V

    const/4 p0, 0x1

    return p0
.end method

.method private synthetic blacklist lambda$callPhoneMethodForSubIdWithPrivilegedCheck$25(Ljava/lang/String;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 700
    iget-object p0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mContext:Landroid/content/Context;

    const-string p2, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    invoke-virtual {p0, p2, p1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static synthetic blacklist lambda$callPhoneMethodForSubIdWithReadCheck$22(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 672
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadPhoneState(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$callPhoneMethodForSubIdWithReadDeviceIdentifiersCheck$23(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 682
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadDeviceIdentifiers(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$callPhoneMethodForSubIdWithReadPhoneNumberCheck$27(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 720
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadPhoneNumber(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$callPhoneMethodForSubIdWithReadSubscriberIdentifiersCheck$24(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 692
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadSubscriberIdentifiers(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private synthetic blacklist lambda$getCarrierInfoForImsiEncryption$3(Ljava/lang/String;ILcom/android/internal/telephony/Phone;)Landroid/telephony/ImsiEncryptionInfo;
    .registers 6

    .line 128
    const-string v0, "android.hardware.telephony.subscription"

    const-string v1, "getCarrierInfoForImsiEncryption"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 132
    invoke-virtual {p3, p2, p0}, Lcom/android/internal/telephony/Phone;->getCarrierInfoForImsiEncryption(IZ)Landroid/telephony/ImsiEncryptionInfo;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic blacklist lambda$getDeviceIdForPhone$0(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 1

    .line 103
    invoke-interface {p0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getDeviceId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic blacklist lambda$getDeviceSvnUsingSubId$6(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 1

    .line 173
    invoke-interface {p0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getDeviceSvn()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getGroupIdLevel1ForSubscriber$21(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 5

    .line 615
    const-string v0, "android.hardware.telephony.subscription"

    const-string v1, "getGroupIdLevel1ForSubscriber"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 619
    invoke-interface {p2}, Lcom/android/internal/telephony/PhoneInternalInterface;->getGroupIdLevel1()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getIccSerialNumberForSubscriber$8(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 5

    .line 248
    const-string v0, "android.hardware.telephony.subscription"

    const-string v1, "getIccSerialNumberForSubscriber"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getIccSerialNumber()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getIccSimChallengeResponse$20(Ljava/lang/String;IILjava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 8

    .line 578
    const-string v0, "android.hardware.telephony.subscription"

    const-string v1, "getIccSimChallengeResponse"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 581
    invoke-virtual {p5}, Lcom/android/internal/telephony/Phone;->getUiccPort()Lcom/android/internal/telephony/uicc/UiccPort;

    move-result-object p1

    const/4 p5, 0x0

    if-nez p1, :cond_14

    .line 583
    const-string p1, "getIccSimChallengeResponse() uiccPort is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/PhoneSubInfoController;->loge(Ljava/lang/String;)V

    return-object p5

    .line 587
    :cond_14
    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/uicc/UiccPort;->getApplicationByType(I)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object p1

    if-nez p1, :cond_2f

    .line 589
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "getIccSimChallengeResponse() no app with specified type -- "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/PhoneSubInfoController;->loge(Ljava/lang/String;)V

    return-object p5

    .line 592
    :cond_2f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getIccSimChallengeResponse() found app "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getAid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " specified type -- "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->loge(Ljava/lang/String;)V

    const/16 p2, 0x80

    if-eq p3, p2, :cond_74

    const/16 p2, 0x81

    if-eq p3, p2, :cond_74

    const/16 p2, 0x84

    if-eq p3, p2, :cond_74

    const/16 p2, 0x85

    if-eq p3, p2, :cond_74

    .line 600
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "getIccSimChallengeResponse() unsupported authType: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/PhoneSubInfoController;->loge(Ljava/lang/String;)V

    return-object p5

    .line 603
    :cond_74
    invoke-virtual {p1}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object p0

    invoke-virtual {p0, p3, p4}, Lcom/android/internal/telephony/uicc/IccRecords;->getIccSimChallengeResponse(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic blacklist lambda$getImeiForSubscriber$2(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 1

    .line 120
    invoke-interface {p0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getImei()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getIsimDomain$15(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 5

    .line 448
    invoke-direct {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.hardware.telephony.subscription"

    const-string v2, "getIsimDomain"

    invoke-direct {p0, v0, v1, v2}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 451
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getIsimRecords()Lcom/android/internal/telephony/uicc/IsimRecords;

    move-result-object p0

    if-eqz p0, :cond_16

    .line 453
    invoke-interface {p0}, Lcom/android/internal/telephony/uicc/IsimRecords;->getIsimDomain()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_16
    const/4 p0, 0x0

    return-object p0
.end method

.method private static synthetic blacklist lambda$getIsimImpi$14(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 1

    .line 405
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getIsimRecords()Lcom/android/internal/telephony/uicc/IsimRecords;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 407
    invoke-interface {p0}, Lcom/android/internal/telephony/uicc/IsimRecords;->getIsimImpi()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method

.method private static synthetic blacklist lambda$getIsimImpu$16(Lcom/android/internal/telephony/Phone;)[Ljava/lang/String;
    .registers 1

    .line 466
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getIsimRecords()Lcom/android/internal/telephony/uicc/IsimRecords;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 468
    invoke-interface {p0}, Lcom/android/internal/telephony/uicc/IsimRecords;->getIsimImpu()[Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic blacklist lambda$getIsimIst$17(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 5

    .line 521
    invoke-direct {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.hardware.telephony.subscription"

    const-string v2, "getIsimIst"

    invoke-direct {p0, v0, v1, v2}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 524
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getIsimRecords()Lcom/android/internal/telephony/uicc/IsimRecords;

    move-result-object p0

    if-eqz p0, :cond_16

    .line 526
    invoke-interface {p0}, Lcom/android/internal/telephony/uicc/IsimRecords;->getIsimIst()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_16
    const/4 p0, 0x0

    return-object p0
.end method

.method private static synthetic blacklist lambda$getIsimPcscf$18(Lcom/android/internal/telephony/Phone;)[Ljava/lang/String;
    .registers 1

    .line 539
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getIsimRecords()Lcom/android/internal/telephony/uicc/IsimRecords;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 541
    invoke-interface {p0}, Lcom/android/internal/telephony/uicc/IsimRecords;->getIsimPcscf()[Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method

.method private static synthetic blacklist lambda$getLine1AlphaTagForSubscriber$10(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 1

    .line 284
    invoke-interface {p0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getLine1AlphaTag()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getLine1NumberForSubscriber$9(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 5

    .line 268
    const-string v0, "android.hardware.telephony.subscription"

    const-string v1, "getLine1NumberForSubscriber"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    invoke-interface {p2}, Lcom/android/internal/telephony/PhoneInternalInterface;->getLine1Number()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic blacklist lambda$getMsisdnForSubscriber$11(Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 1

    .line 296
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getMsisdn()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getNaiForSubscriber$1(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 5

    .line 109
    const-string v0, "android.hardware.telephony.subscription"

    const-string v1, "getNaiForSubscriber"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getNai()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getSimServiceTable$19(ILcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 6

    .line 555
    invoke-direct {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.hardware.telephony.subscription"

    const-string v2, "getSimServiceTable"

    invoke-direct {p0, v0, v1, v2}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 558
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getUiccPort()Lcom/android/internal/telephony/uicc/UiccPort;

    move-result-object p2

    const/4 v0, 0x0

    if-eqz p2, :cond_43

    .line 559
    invoke-virtual {p2}, Lcom/android/internal/telephony/uicc/UiccPort;->getUiccProfile()Lcom/android/internal/telephony/uicc/UiccProfile;

    move-result-object v1

    if-nez v1, :cond_19

    goto :goto_43

    .line 563
    :cond_19
    invoke-virtual {p2}, Lcom/android/internal/telephony/uicc/UiccPort;->getUiccProfile()Lcom/android/internal/telephony/uicc/UiccProfile;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/internal/telephony/uicc/UiccProfile;->getApplicationByType(I)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object p2

    if-nez p2, :cond_38

    .line 566
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSimServiceTable(): no app with specified apptype="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/PhoneSubInfoController;->loge(Ljava/lang/String;)V

    return-object v0

    .line 570
    :cond_38
    invoke-virtual {p2}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object p0

    check-cast p0, Lcom/android/internal/telephony/uicc/SIMRecords;

    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/SIMRecords;->getSimServiceTable()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 560
    :cond_43
    :goto_43
    const-string p1, "getSimServiceTable(): uiccPort or uiccProfile is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/PhoneSubInfoController;->loge(Ljava/lang/String;)V

    return-object v0
.end method

.method private synthetic blacklist lambda$getSmscIdentity$28(ILcom/android/internal/telephony/Phone;)Landroid/net/Uri;
    .registers 6

    .line 756
    invoke-direct {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.hardware.telephony.subscription"

    const-string v2, "getSmscIdentity"

    invoke-direct {p0, v0, v1, v2}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 761
    :try_start_c
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getUiccPort()Lcom/android/internal/telephony/uicc/UiccPort;

    move-result-object p2

    .line 763
    invoke-virtual {p2}, Lcom/android/internal/telephony/uicc/UiccPort;->getUiccProfile()Lcom/android/internal/telephony/uicc/UiccProfile;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/internal/telephony/uicc/UiccProfile;->getApplicationByType(I)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object p1

    if-eqz p1, :cond_25

    .line 765
    invoke-virtual {p1}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/internal/telephony/uicc/IccRecords;->getSmscIdentity()Ljava/lang/String;

    move-result-object p1

    goto :goto_26

    :catch_23
    move-exception p1

    goto :goto_34

    :cond_25
    move-object p1, p0

    .line 767
    :goto_26
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2f

    .line 768
    sget-object p0, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    return-object p0

    .line 770
    :cond_2f
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0
    :try_end_33
    .catch Ljava/lang/NullPointerException; {:try_start_c .. :try_end_33} :catch_23

    return-object p0

    .line 772
    :goto_34
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getSmscIdentity(): Exception = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "PhoneSubInfoController"

    invoke-static {p2, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method private synthetic blacklist lambda$getSubscriberIdForSubscriber$7(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 5

    .line 202
    const-string v0, "android.hardware.telephony.subscription"

    const-string v1, "getSubscriberIdForSubscriber"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    invoke-interface {p2}, Lcom/android/internal/telephony/PhoneInternalInterface;->getSubscriberId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getVoiceMailAlphaTagForSubscriber$13(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 5

    .line 328
    const-string v0, "android.hardware.telephony.calling"

    const-string v1, "getVoiceMailAlphaTagForSubscriber"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    invoke-interface {p2}, Lcom/android/internal/telephony/PhoneInternalInterface;->getVoiceMailAlphaTag()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getVoiceMailNumberForSubscriber$12(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/String;
    .registers 5

    .line 308
    const-string v0, "android.hardware.telephony.calling"

    const-string v1, "getVoiceMailNumberForSubscriber"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    invoke-interface {p2}, Lcom/android/internal/telephony/PhoneInternalInterface;->getVoiceMailNumber()Ljava/lang/String;

    move-result-object p0

    .line 312
    invoke-static {p0}, Landroid/telephony/PhoneNumberUtils;->extractNetworkPortion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$resetCarrierKeysForImsiEncryption$5(Ljava/lang/String;Lcom/android/internal/telephony/Phone;)Ljava/lang/Object;
    .registers 5

    .line 157
    const-string v0, "android.hardware.telephony.subscription"

    const-string v1, "resetCarrierKeysForImsiEncryption"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->resetCarrierKeysForImsiEncryption()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static synthetic blacklist lambda$setCarrierInfoForImsiEncryption$4(Landroid/telephony/ImsiEncryptionInfo;Lcom/android/internal/telephony/Phone;)Ljava/lang/Object;
    .registers 2

    .line 141
    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/Phone;->setCarrierInfoForImsiEncryption(Landroid/telephony/ImsiEncryptionInfo;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private greylist-max-r loge(Ljava/lang/String;)V
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 826
    const-string p0, "PhoneSubInfoController"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public blacklist getCarrierInfoForImsiEncryption(IILjava/lang/String;)Landroid/telephony/ImsiEncryptionInfo;
    .registers 5

    .line 125
    new-instance v0, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p3, p2}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda16;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;I)V

    const-string p2, "getCarrierInfoForImsiEncryption"

    invoke-direct {p0, p1, p2, v0}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithPrivilegedCheck(ILjava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/ImsiEncryptionInfo;

    return-object p0
.end method

.method public blacklist getDeviceId(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 91
    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getDeviceIdWithFeature(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getDeviceIdForPhone(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 101
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceCallingPackageUidMatched(Ljava/lang/String;)V

    .line 102
    new-instance v5, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda7;

    invoke-direct {v5}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda7;-><init>()V

    const-string v4, "getDeviceId"

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForPhoneIdWithReadDeviceIdentifiersCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getDeviceIdWithFeature(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 95
    invoke-direct {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getDefaultSubscription()I

    move-result v0

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->getDeviceIdForPhone(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getDeviceSvn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 167
    invoke-direct {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getDefaultSubscription()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->getDeviceSvnUsingSubId(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getDeviceSvnUsingSubId(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 172
    new-instance v5, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda14;

    invoke-direct {v5}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda14;-><init>()V

    const-string v4, "getDeviceSvn"

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithReadCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getGroupIdLevel1ForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 613
    new-instance v5, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda18;

    invoke-direct {v5, p0, p2}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda18;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;)V

    const-string v4, "getGroupIdLevel1"

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithReadCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getIccSerialNumber(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 233
    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getIccSerialNumberWithFeature(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getIccSerialNumberForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 246
    new-instance v5, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda6;

    invoke-direct {v5, p0, p2}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda6;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;)V

    const-string v4, "getIccSerialNumber"

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithReadSubscriberIdentifiersCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getIccSerialNumberWithFeature(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 240
    invoke-direct {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getDefaultSubscription()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->getIccSerialNumberForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getIccSimChallengeResponse(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 577
    new-instance v6, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda9;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p5

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda9;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;IILjava/lang/String;)V

    .line 606
    new-instance p2, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda10;

    invoke-direct {p2, p0}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda10;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;)V

    const-string v4, "getIccSimChallengeResponse"

    move-object v0, p0

    move v1, p1

    move-object v3, p6

    move-object v5, v6

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodWithPermissionCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;Lcom/android/internal/telephony/PhoneSubInfoController$PermissionCheckHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getImeiForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 119
    new-instance v5, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda17;

    invoke-direct {v5}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda17;-><init>()V

    const-string v4, "getImei"

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithReadDeviceIdentifiersCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getImsPrivateUserIdentity(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 425
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 428
    iget-object v0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mContext:Landroid/content/Context;

    const-string v1, "getImsPrivateUserIdentity"

    invoke-static {v0, p2, p3, v1}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfUseIccAuthWithDeviceIdentifier(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_27

    .line 432
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/PhoneSubInfoController;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p0

    .line 434
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getIsimRecords()Lcom/android/internal/telephony/uicc/IsimRecords;

    move-result-object p0

    if-eqz p0, :cond_1f

    .line 436
    invoke-interface {p0}, Lcom/android/internal/telephony/uicc/IsimRecords;->getIsimImpi()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 438
    :cond_1f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "ISIM is not loaded"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 430
    :cond_27
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "No permissions to the caller"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 426
    :cond_2f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid SubscriptionID  = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist getImsPublicUserIdentities(ILjava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation

    .line 489
    iget-object v0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mContext:Landroid/content/Context;

    .line 490
    const-string v1, "getImsPublicUserIdentities"

    invoke-static {v0, p1, p2, p3, v1}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadPrivilegedPhoneStatePermissionOrReadPhoneNumber(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_47

    .line 493
    const-string p3, "android.hardware.telephony.subscription"

    invoke-direct {p0, p2, p3, v1}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 496
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/PhoneSubInfoController;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p0

    .line 498
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getIsimRecords()Lcom/android/internal/telephony/uicc/IsimRecords;

    move-result-object p0

    if-eqz p0, :cond_3f

    .line 500
    invoke-interface {p0}, Lcom/android/internal/telephony/uicc/IsimRecords;->getIsimImpu()[Ljava/lang/String;

    move-result-object p0

    .line 501
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 502
    array-length p2, p0

    const/4 p3, 0x0

    :goto_24
    if-ge p3, p2, :cond_3e

    aget-object v0, p0, p3

    if-eqz v0, :cond_3b

    .line 503
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3b

    .line 504
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3b
    add-int/lit8 p3, p3, 0x1

    goto :goto_24

    :cond_3e
    return-object p1

    .line 509
    :cond_3f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "ISIM is not loaded"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 511
    :cond_47
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid SubscriptionID  = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist getIsimDomain(I)Ljava/lang/String;
    .registers 4

    .line 446
    new-instance v0, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;)V

    const-string v1, "getIsimDomain"

    invoke-direct {p0, p1, v1, v0}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithPrivilegedCheck(ILjava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getIsimImpi(I)Ljava/lang/String;
    .registers 4

    .line 403
    new-instance v0, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "getIsimImpi"

    invoke-direct {p0, p1, v1, v0}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithPrivilegedCheck(ILjava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getIsimImpu(I)[Ljava/lang/String;
    .registers 4

    .line 464
    new-instance v0, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "getIsimImpu"

    invoke-direct {p0, p1, v1, v0}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithPrivilegedCheck(ILjava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getIsimIst(I)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 519
    new-instance v0, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda15;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;)V

    const-string v1, "getIsimIst"

    invoke-direct {p0, p1, v1, v0}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithPrivilegedCheck(ILjava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getIsimPcscf(I)[Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 537
    new-instance v0, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda19;

    invoke-direct {v0}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda19;-><init>()V

    const-string v1, "getIsimPcscf"

    invoke-direct {p0, p1, v1, v0}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithPrivilegedCheck(ILjava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getLine1AlphaTag(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 277
    invoke-direct {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getDefaultSubscription()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->getLine1AlphaTagForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getLine1AlphaTagForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 283
    new-instance v5, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda5;

    invoke-direct {v5}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda5;-><init>()V

    const-string v4, "getLine1AlphaTag"

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithReadCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getLine1Number(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 257
    invoke-direct {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getDefaultSubscription()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->getLine1NumberForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getLine1NumberForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 265
    new-instance v5, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda8;

    invoke-direct {v5, p0, p2}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda8;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;)V

    const-string v4, "getLine1Number"

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithReadPhoneNumberCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getMsisdn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 288
    invoke-direct {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getDefaultSubscription()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->getMsisdnForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getMsisdnForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 295
    new-instance v5, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda22;

    invoke-direct {v5}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda22;-><init>()V

    const-string v4, "getMsisdn"

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithReadPhoneNumberCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getNaiForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 107
    new-instance v5, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda13;

    invoke-direct {v5, p0, p2}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda13;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;)V

    const-string v4, "getNai"

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithReadSubscriberIdentifiersCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getSimServiceTable(II)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 553
    new-instance v0, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0, p2}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda23;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;I)V

    const-string p2, "getSimServiceTable"

    invoke-direct {p0, p1, p2, v0}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithPrivilegedCheck(ILjava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getSmscIdentity(II)Landroid/net/Uri;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 754
    new-instance v0, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p2}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda12;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;I)V

    const-string p2, "getSmscIdentity"

    invoke-direct {p0, p1, p2, v0}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithPrivilegedCheck(ILjava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;

    if-eqz p0, :cond_10

    return-object p0

    .line 777
    :cond_10
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Telephony service error"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist getSubscriberId(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 178
    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getSubscriberIdWithFeature(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getSubscriberIdForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    .line 189
    iget-object v0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mAppOps:Landroid/app/AppOpsManager;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1, p2}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V

    .line 191
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 194
    :try_start_d
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v2

    invoke-virtual {v2, p1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isActiveSubId(ILjava/lang/String;Ljava/lang/String;)Z

    move-result v2
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_67

    .line 197
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 199
    const-string v7, "getSubscriberIdForSubscriber"

    if-eqz v2, :cond_2c

    .line 200
    new-instance v8, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda20;

    invoke-direct {v8, p0, p2}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda20;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;)V

    move-object v3, p0

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v3 .. v8}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithReadSubscriberIdentifiersCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 209
    :cond_2c
    iget-object v0, p0, Lcom/android/internal/telephony/PhoneSubInfoController;->mContext:Landroid/content/Context;

    invoke-static {v0, p1, p2, p3, v7}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadSubscriberIdentifiers(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    const/4 v0, 0x0

    if-nez p3, :cond_36

    return-object v0

    .line 214
    :cond_36
    const-string p3, "android.hardware.telephony.subscription"

    const-string v1, "getSubscriberIdForSubscriber"

    invoke-direct {p0, p2, p3, v1}, Lcom/android/internal/telephony/PhoneSubInfoController;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p2

    .line 219
    :try_start_41
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object p0

    .line 220
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    if-eqz p0, :cond_5f

    .line 221
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getImsi()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_5f

    .line 222
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getImsi()Ljava/lang/String;

    move-result-object p0
    :try_end_59
    .catchall {:try_start_41 .. :try_end_59} :catchall_5d

    .line 226
    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_5d
    move-exception p0

    goto :goto_63

    :cond_5f
    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v0

    :goto_63
    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 227
    throw p0

    :catchall_67
    move-exception p0

    .line 197
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 198
    throw p0
.end method

.method public blacklist getSubscriberIdWithFeature(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 182
    invoke-direct {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getDefaultSubscription()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->getSubscriberIdForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getVoiceMailAlphaTag(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 320
    invoke-direct {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getDefaultSubscription()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->getVoiceMailAlphaTagForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getVoiceMailAlphaTagForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 326
    new-instance v5, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda21;

    invoke-direct {v5, p0, p2}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda21;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;)V

    const-string v4, "getVoiceMailAlphaTag"

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithReadCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getVoiceMailNumber(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 300
    invoke-direct {p0}, Lcom/android/internal/telephony/PhoneSubInfoController;->getDefaultSubscription()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/internal/telephony/PhoneSubInfoController;->getVoiceMailNumberForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getVoiceMailNumberForSubscriber(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 306
    new-instance v5, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda4;

    invoke-direct {v5, p0, p2}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;)V

    const-string v4, "getVoiceMailNumber"

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithReadCheck(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public blacklist resetCarrierKeysForImsiEncryption(ILjava/lang/String;)V
    .registers 5

    .line 154
    new-instance v0, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p2}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda11;-><init>(Lcom/android/internal/telephony/PhoneSubInfoController;Ljava/lang/String;)V

    const-string v1, "resetCarrierKeysForImsiEncryption"

    invoke-direct {p0, p1, p2, v1, v0}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithModifyCheck(ILjava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    return-void
.end method

.method public blacklist setCarrierInfoForImsiEncryption(ILjava/lang/String;Landroid/telephony/ImsiEncryptionInfo;)V
    .registers 5

    .line 138
    new-instance v0, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda2;

    invoke-direct {v0, p3}, Lcom/android/internal/telephony/PhoneSubInfoController$$ExternalSyntheticLambda2;-><init>(Landroid/telephony/ImsiEncryptionInfo;)V

    const-string p3, "setCarrierInfoForImsiEncryption"

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/internal/telephony/PhoneSubInfoController;->callPhoneMethodForSubIdWithModifyCheck(ILjava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/PhoneSubInfoController$CallPhoneMethodHelper;)Ljava/lang/Object;

    return-void
.end method
