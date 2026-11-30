.class public Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;
.super Ljava/lang/Object;
.source "MotoDevicePolicyInternalAdapter.java"


# static fields
.field private static blacklist INSTANCE:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter; = null

.field private static final blacklist TAG:Ljava/lang/String; = "MotoDevicePolicyInternalAdapter"


# instance fields
.field private final blacklist mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;


# direct methods
.method public static synthetic blacklist $r8$lambda$01VVwIIKye4H7BGJSfxh7Qhy_ck(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;I)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$getCallAndMessageCustomPropertyName$39(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$0YS3d4hjtW77Mi3YQ7JZcvwiPUw(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;Ljava/lang/String;IIIII)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$createWidget$10(Ljava/lang/String;Ljava/lang/String;IIIII)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$5xtOjwt97jRFRZFbsipiPfQVX0E(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;I)Ljava/lang/Integer;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$getGlobalSettingInt$2(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$9EmNqd-gdt5JBA0siYNZddfGlcs(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$deleteBookmarkShortcut$8(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$9lMy8BYk4m5JmDZsP1z8pmltg8U(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$setFotaProtection$0(Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$CkMZE-k9XRuIc5GNuwY94SZ7ync(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$setFdrProtection$24(Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$DyNyxSbqw8EtgS3XEp9icCw46SI(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Landroid/os/UserHandle;)Landroid/content/ComponentName;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$getProfileOwnerAsUser$18(Landroid/os/UserHandle;)Landroid/content/ComponentName;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$EQWwB8iFMe98oT8xny5gknU_gMc(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Landroid/content/ComponentName;ZI)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$setActiveAdmin$21(Landroid/content/ComponentName;ZI)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$FDLUPfWbgnrVqfPDpjdpvLEo5rs(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)Landroid/net/Uri;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$getSecureSettingUriFor$27(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$FvDWcvpZOn-QyDVqNc9s-w33T-4(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;[I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$createPermanentThinkshieldRules$25([I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$GkPcdf5r69gjtbuLBuAq_v8FZrU(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Landroid/app/admin/WifiSsidPolicy;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$setWifiSsidPolicyByMotoDpms$22(Landroid/app/admin/WifiSsidPolicy;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$HpjU7s145-X3h-mtYApKper_rGQ(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;II)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$putSecureSettingIntForUser$29(Ljava/lang/String;II)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$IjfT4RdisUYpMSFnpMRYjU1z42c(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$putSecureSettingInt$30(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$J9mmI0hm8p5L33IJvqlh30tN6IM(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$resetUserRestrictionSetByMotoDpms$16(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$KqzRA1yoqTbHS7CZNrd2OF_y-gY(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$resetParentUserRestrictionSetByMotoDpms$17(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$NoQJMca6FCxG3E7j3pLe3Rivxn8(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$setGridLayout$37(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$PiuoS5lapw398jpobnl90DNR4pA(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;IIIZZI)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$createAppShortcut$5(Ljava/lang/String;IIIZZI)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$QdWsxLc6audHbR6915Ie9XoPY8Y(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$setMinimumRequiredWifiSecurityLevelByMotoDpms$23(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$S0ffjC-PKYMgBDbsk1PvOUODr5Y(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;ZLjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$setUserRestrictionByMotoDpms$14(Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$V0hHbJ-5wm4aMrM5wv-QdJspeO4(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$putGlobalSettingInt$1(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Y7Ym-D1ePijDLg7fCRaDcDrpME0(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)Landroid/net/Uri;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$getGlobalSettingUriFor$28(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$YqXm0M4L8eo9v8-eedGNh3IYt5I(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;Ljava/lang/String;IIIZI)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$createBookmarkShortcut$7(Ljava/lang/String;Ljava/lang/String;IIIZI)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$dQeyFuppbswE1EC1n2iV2RYSDME(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$setPowerOff$13(Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$dfuCN4obZv30_fAk1JTcUxW-v9s(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$getWifiCallingTilesToBeHidden$40()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$fDDOPY3Bb6cwE4GBF6J4OTOZCpc(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$isProfileOwnerApp$19(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$fEqIAROkQg98EfZRVvtqIaC3EFw(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;IIILjava/lang/String;Z)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$createFolder$12(Ljava/lang/String;IIILjava/lang/String;Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$fFbGg1NsfIiCUm6JZB2x4bcANIQ(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;II)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$putSystemSettingIntForUser$33(Ljava/lang/String;II)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$fSaYkuXfjVK1y1UTcMHOLRZRffE(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$putGlobalSettingString$4(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$gHvi2JMp_tR-U7-UMa_1ay-NeO0(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$getGlobalSettingString$3(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$hw0-Kk1nidk5kTw8rOP2-cfMovQ(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$setProfileTabNamesInLauncher$36(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$jrSqyenqjtVdxP3_DWPOt6T_W_8(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$addFolderToAppTray$38(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$lrboyMQbQ71_Buf-L8L-p419y5k(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)Landroid/net/Uri;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$getSystemSettingUriFor$32(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$onEtJXyTL0g0Y_JIljd8YXSDp9k(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$isDeviceOwnerApp$20(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$p5aiuKMWGcq3j67yKDVjUPHWyn4(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;ZLjava/lang/String;I[II)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$redirectTcpTraffic$34(ZLjava/lang/String;I[II)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$qTRH2_GMA14OfTf9q_HJfSyH1k8(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$deleteAppShortcut$6(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$w7Qer0STxzNn9wsES7YmQQrr9AE(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$deleteWidget$11(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$xRKCSdoxz9-kkHIfOb2xoLxcDN4(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$putSecureSettingString$31(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$zPp5cw26fcH1FIioBlvclrLdlwA(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;IZ)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$setUidBlockedOnUnsecureNetworks$35(IZ)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$zR0Hxeii7t6g0LV2M5yn3PIl1i8(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;ZLjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$setParentUserRestrictionByMotoDpms$15(Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$zeSs1nQtq3z2PAkWZ_86k4MBphI(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;II[IZI)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$setAppConnectionRestrictions$26(II[IZI)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$zqUr55C0F-nPt-kD1o9F5gBfA5I(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->lambda$setHomeScreenLock$9(Z)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getIMotoDevicePolicyAdapterService()Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    return-void
.end method

.method private blacklist getIMotoDevicePolicyAdapterService()Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;
    .registers 3

    .line 576
    :try_start_0
    invoke-static {}, Lcom/motorola/internal/enterprise/reflection/ContextReflector;->getMotoDevicePolicyAdapterServiceName()Ljava/lang/String;

    move-result-object p0

    .line 575
    invoke-static {p0}, Lcom/motorola/internal/enterprise/reflection/ServiceManagerReflector;->getServiceOrThrow(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p0

    .line 574
    invoke-static {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    move-result-object p0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    return-object p0

    :catch_d
    move-exception p0

    .line 581
    sget-object v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->TAG:Ljava/lang/String;

    const-string v1, "failed to get MOTO_DEVICE_POLICY_ADAPTER_SERVICE"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 582
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static whitelist getInstance()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;
    .registers 1

    .line 35
    sget-object v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->INSTANCE:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    if-nez v0, :cond_b

    .line 36
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-direct {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;-><init>()V

    sput-object v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->INSTANCE:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 38
    :cond_b
    sget-object v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->INSTANCE:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-object v0
.end method

.method private synthetic blacklist lambda$addFolderToAppTray$38(Landroid/os/Bundle;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 535
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->addFolderToAppTray(Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$createAppShortcut$5(Ljava/lang/String;IIIZZI)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    invoke-interface/range {v0 .. v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->createAppShortcut(Ljava/lang/String;IIIZZI)V

    return-void
.end method

.method private synthetic blacklist lambda$createBookmarkShortcut$7(Ljava/lang/String;Ljava/lang/String;IIIZI)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 128
    iget-object v0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    invoke-interface/range {v0 .. v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->createBookmarkShortcut(Ljava/lang/String;Ljava/lang/String;IIIZI)V

    return-void
.end method

.method private synthetic blacklist lambda$createFolder$12(Ljava/lang/String;IIILjava/lang/String;Z)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    invoke-interface/range {v0 .. v6}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->createFolder(Ljava/lang/String;IIILjava/lang/String;Z)V

    return-void
.end method

.method private synthetic blacklist lambda$createPermanentThinkshieldRules$25([I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 340
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->createPermanentThinkshieldRules([I)V

    return-void
.end method

.method private synthetic blacklist lambda$createWidget$10(Ljava/lang/String;Ljava/lang/String;IIIII)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 143
    iget-object v0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    invoke-interface/range {v0 .. v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->createWidget(Ljava/lang/String;Ljava/lang/String;IIIII)V

    return-void
.end method

.method private synthetic blacklist lambda$deleteAppShortcut$6(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 121
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->deleteAppShortcut(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic blacklist lambda$deleteBookmarkShortcut$8(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 134
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->deleteBookmarkShortcut(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic blacklist lambda$deleteWidget$11(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 148
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->deleteWidget(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic blacklist lambda$getCallAndMessageCustomPropertyName$39(I)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 541
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getCallAndMessageCustomPropertyName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getGlobalSettingInt$2(Ljava/lang/String;I)Ljava/lang/Integer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getGlobalSettingString$3(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 64
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getGlobalSettingString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getGlobalSettingUriFor$28(Ljava/lang/String;)Landroid/net/Uri;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 441
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getGlobalSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getProfileOwnerAsUser$18(Landroid/os/UserHandle;)Landroid/content/ComponentName;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 263
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getProfileOwnerAsUser(Landroid/os/UserHandle;)Landroid/content/ComponentName;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getSecureSettingUriFor$27(Ljava/lang/String;)Landroid/net/Uri;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 437
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getSecureSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getSystemSettingUriFor$32(Ljava/lang/String;)Landroid/net/Uri;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 459
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getSystemSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getWifiCallingTilesToBeHidden$40()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 546
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->getWifiCallingTilesToBeHidden()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isDeviceOwnerApp$20(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 279
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->isDeviceOwnerApp(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isProfileOwnerApp$19(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 275
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->isProfileOwnerApp(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$putGlobalSettingInt$1(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 54
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->putGlobalSettingInt(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic blacklist lambda$putGlobalSettingString$4(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 68
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->putGlobalSettingString(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$putSecureSettingInt$30(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 451
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->putSecureSettingInt(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic blacklist lambda$putSecureSettingIntForUser$29(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 446
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->putSecureSettingIntForUser(Ljava/lang/String;II)V

    return-void
.end method

.method private synthetic blacklist lambda$putSecureSettingString$31(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 455
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->putSecureSettingString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$putSystemSettingIntForUser$33(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 464
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->putSystemSettingIntForUser(Ljava/lang/String;II)V

    return-void
.end method

.method private synthetic blacklist lambda$redirectTcpTraffic$34(ZLjava/lang/String;I[II)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 471
    iget-object v0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    invoke-interface/range {v0 .. v5}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->redirectTcpTraffic(ZLjava/lang/String;I[II)V

    return-void
.end method

.method private synthetic blacklist lambda$resetParentUserRestrictionSetByMotoDpms$17(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 255
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->resetUserRestrictionSetByMotoDpms(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$resetUserRestrictionSetByMotoDpms$16(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 251
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->resetUserRestrictionSetByMotoDpms(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$setActiveAdmin$21(Landroid/content/ComponentName;ZI)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 296
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setActiveAdmin(Landroid/content/ComponentName;ZI)V

    return-void
.end method

.method private synthetic blacklist lambda$setAppConnectionRestrictions$26(II[IZI)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 347
    iget-object v0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-interface/range {v0 .. v5}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setAppConnectionRestrictions(II[IZI)V

    return-void
.end method

.method private synthetic blacklist lambda$setFdrProtection$24(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 327
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setFdrProtection(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$setFotaProtection$0(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setFotaProtection(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$setGridLayout$37(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 529
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setGridLayout(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$setHomeScreenLock$9(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 138
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setHomeScreenLock(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$setMinimumRequiredWifiSecurityLevelByMotoDpms$23(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 310
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setMinimumRequiredWifiSecurityLevelByMotoDpms(I)V

    return-void
.end method

.method private synthetic blacklist lambda$setParentUserRestrictionByMotoDpms$15(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 246
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setParentUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$setPowerOff$13(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 175
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setPowerOff(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$setProfileTabNamesInLauncher$36(Landroid/os/Bundle;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 519
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setProfileTabNamesInLauncher(Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$setUidBlockedOnUnsecureNetworks$35(IZ)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 497
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setUidBlockedOnUnsecureNetworks(IZ)V

    return-void
.end method

.method private synthetic blacklist lambda$setUserRestrictionByMotoDpms$14(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 240
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$setWifiSsidPolicyByMotoDpms$22(Landroid/app/admin/WifiSsidPolicy;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 301
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->setWifiSsidPolicyByMotoDpms(Landroid/app/admin/WifiSsidPolicy;)V

    return-void
.end method


# virtual methods
.method public whitelist addFolderToAppTray(Landroid/os/Bundle;)V
    .registers 3

    .line 534
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda73;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda73;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Landroid/os/Bundle;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist createAppShortcut(Ljava/lang/String;IIIZZI)V
    .registers 18

    .line 113
    new-instance v9, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda81;

    move-object v0, v9

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda81;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;IIIZZI)V

    invoke-static {v9}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist createBookmarkShortcut(Ljava/lang/String;Ljava/lang/String;IIIZI)V
    .registers 18

    .line 127
    new-instance v9, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda32;

    move-object v0, v9

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda32;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;Ljava/lang/String;IIIZI)V

    invoke-static {v9}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist createFolder(Ljava/lang/String;IIILjava/lang/String;Z)V
    .registers 16

    .line 153
    new-instance v8, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda49;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda49;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;IIILjava/lang/String;Z)V

    invoke-static {v8}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist createPermanentThinkshieldRules([I)V
    .registers 3

    .line 339
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda107;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda107;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;[I)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist createWidget(Ljava/lang/String;Ljava/lang/String;IIIII)V
    .registers 18

    .line 143
    new-instance v9, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda19;

    move-object v0, v9

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda19;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;Ljava/lang/String;IIIII)V

    invoke-static {v9}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist deleteAppShortcut(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    .line 120
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda13;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist deleteBookmarkShortcut(Ljava/lang/String;I)V
    .registers 4

    .line 134
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda114;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda114;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist deleteWidget(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    .line 148
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda86;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda86;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist getActionDeviceOwnerChangedName()Ljava/lang/String;
    .registers 2

    .line 227
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda46;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda46;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getActionProfileOwnerChangedName()Ljava/lang/String;
    .registers 2

    .line 231
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda109;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda109;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getAddDeviceAdminComponentName()Ljava/lang/String;
    .registers 2

    .line 235
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda57;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda57;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getAirplaneModeCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 187
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda104;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda104;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getAirplaneModeGooglePropertyName()Ljava/lang/String;
    .registers 2

    .line 191
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda59;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda59;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getAvailableDisplayDensityValues()[I
    .registers 2

    .line 506
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda77;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda77;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    return-object p0
.end method

.method public whitelist getAvailableFontSizeValues()[Ljava/lang/String;
    .registers 2

    .line 510
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda22;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getBusinessEditionFlagCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 195
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda30;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda30;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getCallAndMessageCustomPropertyName(I)Ljava/lang/String;
    .registers 3

    .line 540
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda24;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;I)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getClipboardProperty()Ljava/lang/String;
    .registers 2

    .line 413
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda74;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda74;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getDefaultCell()I
    .registers 2

    .line 92
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda105;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda105;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist getDefaultHotSeatIndex()I
    .registers 2

    .line 108
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda37;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda37;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist getDefaultScreen()I
    .registers 2

    .line 104
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda112;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda112;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist getDefaultSpan()I
    .registers 2

    .line 100
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda51;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda51;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist getDesktopMaxScreenTimeoutPropertyName()Ljava/lang/String;
    .registers 2

    .line 381
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda79;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda79;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getDesktopModePropertyName()Ljava/lang/String;
    .registers 2

    .line 389
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getDeviceOwnerComponentOnAnyUser()Landroid/content/ComponentName;
    .registers 2

    .line 271
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda102;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda102;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ComponentName;

    return-object p0
.end method

.method public whitelist getDeviceOwnerComponentOnCallingUser()Landroid/content/ComponentName;
    .registers 2

    .line 291
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ComponentName;

    return-object p0
.end method

.method public whitelist getDeviceOwnerUserId()I
    .registers 2

    .line 283
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda116;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda116;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist getDisableRecentAppsPropertyName()Ljava/lang/String;
    .registers 2

    .line 524
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda11;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getDisallowBatterySaverPropertyName()Ljava/lang/String;
    .registers 2

    .line 215
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda23;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getDisallowBluetoothSharingCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 207
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda27;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getDisallowBluetoothSharingGooglePropertyName()Ljava/lang/String;
    .registers 2

    .line 211
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda90;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda90;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getDisplayPropertyName()Ljava/lang/String;
    .registers 2

    .line 361
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda98;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda98;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getDomainAccountsControlToastString()Ljava/lang/String;
    .registers 2

    .line 514
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda50;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda50;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getDomesticDataRoamingProperty()Ljava/lang/String;
    .registers 2

    .line 555
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda61;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda61;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getExemptPackages()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 335
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda41;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda41;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public whitelist getFdrCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 319
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda28;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getFdrGooglePropertyName()Ljava/lang/String;
    .registers 2

    .line 323
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda67;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda67;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getFdrProtection()Z
    .registers 2

    .line 331
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda80;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda80;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist getFileTransferPropertyName()Ljava/lang/String;
    .registers 2

    .line 369
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda95;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda95;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getFotaProtection()Z
    .registers 2

    .line 50
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda115;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda115;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist getGameModePropertyName()Ljava/lang/String;
    .registers 2

    .line 401
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda15;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getGlobalSettingInt(Ljava/lang/String;I)I
    .registers 4

    .line 58
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda4;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist getGlobalSettingString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 64
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda29;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda29;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getGlobalSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;
    .registers 3

    .line 441
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda20;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;

    return-object p0
.end method

.method public whitelist getGridSize()Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;
    .registers 2

    .line 88
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda101;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda101;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    return-object p0
.end method

.method public whitelist getHotspotSecuritySecurePropertyName()Ljava/lang/String;
    .registers 2

    .line 80
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda56;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda56;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getInternationalDataRoamingProperty()Ljava/lang/String;
    .registers 2

    .line 559
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda110;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda110;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getInvalidCell()I
    .registers 2

    .line 96
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda94;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda94;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist getKeyRemappingSecurePropertyName()Ljava/lang/String;
    .registers 2

    .line 84
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda89;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda89;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getMajorVersion()J
    .registers 3

    .line 480
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda47;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda47;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public whitelist getMinorVersion()J
    .registers 3

    .line 484
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda76;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda76;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public whitelist getMirrorModePropertyName()Ljava/lang/String;
    .registers 2

    .line 409
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda85;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda85;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getOptzChargControlPropertyName()Ljava/lang/String;
    .registers 2

    .line 203
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda63;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda63;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getOverChargProtControlPropertyName()Ljava/lang/String;
    .registers 2

    .line 199
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getPatchVersion()J
    .registers 3

    .line 488
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda88;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda88;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public whitelist getPhishingDetectionCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 159
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda113;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda113;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getPinScrambleSystemPropertyName()Ljava/lang/String;
    .registers 2

    .line 163
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda106;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda106;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getPolicyDisabledState()I
    .registers 2

    .line 219
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda97;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda97;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist getPolicyEnabledState()I
    .registers 2

    .line 223
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda40;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda40;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist getPowerOffCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 167
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda75;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda75;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getPowerOffGooglePropertyName()Ljava/lang/String;
    .registers 2

    .line 171
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda71;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda71;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getPowerSaveSecMaxPropertyName()Ljava/lang/String;
    .registers 2

    .line 377
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda100;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda100;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getProfileOwner()Landroid/content/ComponentName;
    .registers 2

    .line 267
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda84;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda84;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ComponentName;

    return-object p0
.end method

.method public whitelist getProfileOwnerAsUser(Landroid/os/UserHandle;)Landroid/content/ComponentName;
    .registers 3

    .line 263
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda34;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Landroid/os/UserHandle;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ComponentName;

    return-object p0
.end method

.method public whitelist getProtectedLockScreenSecurePropertyName()Ljava/lang/String;
    .registers 2

    .line 179
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda38;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda38;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getProtectedPackages()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 183
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda43;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda43;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public whitelist getRDPPropertyName()Ljava/lang/String;
    .registers 2

    .line 365
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda14;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getReadyForAllProperty()Ljava/lang/String;
    .registers 2

    .line 417
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda93;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda93;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getReadyForCrossControlProperty()Ljava/lang/String;
    .registers 2

    .line 425
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda39;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda39;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getReadyForPcLockProperty()Ljava/lang/String;
    .registers 2

    .line 421
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda52;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda52;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getSafeModeCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 429
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda103;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda103;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getSafeModeGooglePropertyName()Ljava/lang/String;
    .registers 2

    .line 433
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda31;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda31;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getSecureSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;
    .registers 3

    .line 437
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda55;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda55;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;

    return-object p0
.end method

.method public whitelist getSerialNumber()Ljava/lang/String;
    .registers 2

    .line 76
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda7;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getServiceProxyName()Ljava/lang/String;
    .registers 2

    .line 476
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda62;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda62;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getShareMobileDataPropertyName()Ljava/lang/String;
    .registers 2

    .line 373
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda36;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda36;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getStreamingPropertyName()Ljava/lang/String;
    .registers 2

    .line 385
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda60;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda60;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getSystemSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;
    .registers 3

    .line 459
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda72;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda72;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;

    return-object p0
.end method

.method public whitelist getTvModePropertyName()Ljava/lang/String;
    .registers 2

    .line 393
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getVideoChatModePropertyName()Ljava/lang/String;
    .registers 2

    .line 397
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda45;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda45;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getW365ModePropertyName()Ljava/lang/String;
    .registers 2

    .line 405
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda68;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda68;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getWebcamPropertyName()Ljava/lang/String;
    .registers 2

    .line 357
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda26;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getWifiBlocklistGlobalPropertyName()Ljava/lang/String;
    .registers 2

    .line 492
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda92;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda92;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getWifiCallingTilesToBeHidden()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation

    .line 545
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda8;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public whitelist getWifiSecuritySecurePropertyName()Ljava/lang/String;
    .registers 2

    .line 502
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda64;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda64;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist hasMotoDevicePolicyAdapterService()Z
    .registers 2

    .line 563
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    if-nez p0, :cond_d

    .line 564
    sget-object p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->TAG:Ljava/lang/String;

    const-string v0, "Couldn\'t find MotoDevicePolicyAdapterService"

    invoke-static {p0, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_d
    const/4 p0, 0x1

    return p0
.end method

.method public whitelist isDeviceManaged()Z
    .registers 2

    .line 287
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda91;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda91;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isDeviceOwnerApp(Ljava/lang/String;)Z
    .registers 3

    .line 279
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda12;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isEnhancedDataRoamingEnabled()Z
    .registers 2

    .line 551
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda54;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda54;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isOrganizationOwnedDeviceWithManagedProfile()Z
    .registers 2

    .line 259
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda65;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda65;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isProfileOwnerApp(Ljava/lang/String;)Z
    .registers 3

    .line 275
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda78;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda78;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isSecureHardware()Z
    .registers 2

    .line 72
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda99;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda99;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isSupported()Z
    .registers 2

    .line 353
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda83;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda83;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist putGlobalSettingInt(Ljava/lang/String;I)V
    .registers 4

    .line 54
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda42;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda42;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist putGlobalSettingString(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 68
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda18;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist putSecureSettingInt(Ljava/lang/String;I)V
    .registers 4

    .line 451
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda44;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda44;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist putSecureSettingIntForUser(Ljava/lang/String;II)V
    .registers 5

    .line 445
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda87;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda87;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;II)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist putSecureSettingString(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 455
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda16;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist putSystemSettingIntForUser(Ljava/lang/String;II)V
    .registers 5

    .line 463
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda21;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda21;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;II)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist redirectTcpTraffic(ZLjava/lang/String;I[II)V
    .registers 14

    .line 470
    new-instance v7, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda48;

    move-object v0, v7

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda48;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;ZLjava/lang/String;I[II)V

    invoke-static {v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist resetMinimumRequiredWifiSecurityLevelByMotoDpms()V
    .registers 2

    .line 315
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda58;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda58;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist resetParentUserRestrictionSetByMotoDpms(Ljava/lang/String;)V
    .registers 3

    .line 255
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda53;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda53;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist resetUserRestrictionSetByMotoDpms(Ljava/lang/String;)V
    .registers 3

    .line 251
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda70;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda70;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist resetWifiSsidPolicyByMotoDpms()V
    .registers 2

    .line 305
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->mService:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda25;

    invoke-direct {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda25;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setActiveAdmin(Landroid/content/ComponentName;ZI)V
    .registers 5

    .line 295
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda69;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda69;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Landroid/content/ComponentName;ZI)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setAppConnectionRestrictions(II[IZI)V
    .registers 14

    .line 346
    new-instance v7, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda17;

    move-object v0, v7

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda17;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;II[IZI)V

    invoke-static {v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setFdrProtection(Z)V
    .registers 3

    .line 327
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda111;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda111;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Z)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setFotaProtection(Z)V
    .registers 3

    .line 46
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda5;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Z)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setGridLayout(Ljava/lang/String;)V
    .registers 3

    .line 528
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda82;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda82;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setHomeScreenLock(Z)V
    .registers 3

    .line 138
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda6;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Z)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setMinimumRequiredWifiSecurityLevelByMotoDpms(I)V
    .registers 3

    .line 309
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda10;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;I)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setParentUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 5

    .line 245
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda96;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda96;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;ZLjava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setPowerOff(Z)V
    .registers 3

    .line 175
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda35;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda35;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Z)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setProfileTabNamesInLauncher(Landroid/os/Bundle;)V
    .registers 3

    .line 518
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda9;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Landroid/os/Bundle;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setUidBlockedOnUnsecureNetworks(IZ)V
    .registers 4

    .line 496
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda108;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda108;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;IZ)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 5

    .line 239
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda66;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda66;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Ljava/lang/String;ZLjava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setWifiSsidPolicyByMotoDpms(Landroid/app/admin/WifiSsidPolicy;)V
    .registers 3

    .line 301
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda33;

    invoke-direct {v0, p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda33;-><init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Landroid/app/admin/WifiSsidPolicy;)V

    invoke-static {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;)V

    return-void
.end method
