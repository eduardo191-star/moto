.class public Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
.super Lcom/android/internal/telephony/ISub$Stub;
.source "SubscriptionManagerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;,
        Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;,
        Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;,
        Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;
    }
.end annotation


# static fields
.field private static final blacklist BINDER_WRAPPER:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private static final blacklist DIRECT_ACCESS_SUBSCRIPTION_COLUMNS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist FILTER_ACCESSIBLE_SUBS_BY_USER:J = 0x11a5c582L

.field public static final blacklist REQUIRE_DEVICE_IDENTIFIERS_FOR_GROUP_UUID:J = 0xcbfe60dL

.field private static blacklist bootstrapProvisioningTimer:Landroid/os/CountDownTimer;

.field private static blacklist sInstance:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# instance fields
.field private final blacklist mAppOpsManager:Landroid/app/AppOpsManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mBackgroundHandler:Landroid/os/Handler;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mContext:Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDefaultDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDefaultSmsSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDefaultSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDefaultVoiceSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mEuiccController:Lcom/android/internal/telephony/euicc/EuiccController;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mEuiccManager:Landroid/telephony/euicc/EuiccManager;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mHandler:Landroid/os/Handler;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mLocalLog:Lcom/android/internal/telephony/LocalLog;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mPackageManager:Landroid/content/pm/PackageManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected final blacklist mSimState:[I
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected final blacklist mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSubscriptionManager:Landroid/telephony/SubscriptionManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSubscriptionManagerServiceCallbacks:Ljava/util/Set;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mTelephonyManager:Landroid/telephony/TelephonyManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mUiccController:Lcom/android/internal/telephony/uicc/UiccController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mUserIdToAvailableSubs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final blacklist mVendorApiLevel:I


# direct methods
.method public static synthetic blacklist $r8$lambda$-kNI8CJ5rXogpJuJz9NNKL440BQ(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$markSubscriptionsInactive$4(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$028k2LZu8dofcbAC2RtkFcJSp-Q(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$updateEmbeddedSubscriptions$6(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$1x6rCwLmGkRlTMiJx2f8btdNpf4(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$syncGroupedSetting$2(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$439r5B_Exn2ftXtpqAAeFmvkz5w(Ljava/util/Map$Entry;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$slotMappingToString$36(Ljava/util/Map$Entry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$526qtAITd0m5c7vMo_wC-vZo_ek(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$dump$37(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$5APhYuRQiYeI92A3wbKBvMkUs-w(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Landroid/telephony/SubscriptionInfo;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getOpportunisticSubscriptions$20(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Landroid/telephony/SubscriptionInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$6seFayTbu4W-a6KFzM0Pr7KDtog(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;IILjava/util/concurrent/Executor;Ljava/lang/Runnable;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$updateSimState$31(IILjava/util/concurrent/Executor;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$7SdeQ9TSg3gk_diY2J5LId6pqUY(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Landroid/os/UserHandle;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getSubscriptionInfoStreamAsUser$29(Landroid/os/UserHandle;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$7e2pJq-dLgGERLRHDIKhVGFWb80(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;Landroid/telephony/SubscriptionInfo;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getAccessibleSubscriptionInfoList$18(Ljava/lang/String;Landroid/telephony/SubscriptionInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$7k3YrNRrWmZJ_UFHUWVWj2ZwPLY(Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;I)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$setUiccApplicationsEnabled$27(Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$8ss9sEIbFTPsiUnYma0lsI0rmMs(ILcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getEnabledSubscriptionId$26(ILcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$9NFPruYKY_Ifl9d4ty4KWitg_RY(Ljava/util/List;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$updateSubscription$10(Ljava/util/List;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$BnW0ULucgc-EBQFZnmm12AfQolA(Ljava/lang/String;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getSatelliteEntitlementPlmnList$34(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$C7z4aNexZ--MmMouYm-mNBIb8Cw(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$dump$38(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$G9FREpFnLZ_C6vn0yB4lvTfnfOQ(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$dump$41(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$GCbkhExRVtpnK5FuIlHr2pwV-Rs(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getOpportunisticSubscriptions$19(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$HFKtev9OUWeGHsBl1M7VcnmoDUc(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Landroid/os/ParcelUuid;Ljava/lang/String;Ljava/lang/String;Landroid/telephony/SubscriptionInfo;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getSubscriptionsInGroup$22(Landroid/os/ParcelUuid;Ljava/lang/String;Ljava/lang/String;Landroid/telephony/SubscriptionInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$I9-JfzTxopWeZ1UCU3fvVJQrS6g(ILcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$markSubscriptionsInactive$3(ILcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$IInzc7fLJjbzJf1aSb94E02s8M8(Ljava/util/Set;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$updateEmbeddedSubscriptions$5(Ljava/util/Set;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$KCy2eoyaCHUSYQHfFy4M29q-0u0(Ljava/lang/Integer;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getActiveSubIdListAsUser$25(Ljava/lang/Integer;)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$LtBNk-ku--SvGmId8VGBrdbHHd4(Ljava/lang/Runnable;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$updateEmbeddedSubscriptions$8(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Mu8ZBR85WWHIIhl57N0jSFg5J_0(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;ZLandroid/os/UserHandle;Ljava/lang/Integer;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getActiveSubIdListAsUser$24(ZLandroid/os/UserHandle;Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$N0uEPprbAwVoauTD_8_gGW0lPaA(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;Ljava/lang/String;Landroid/telephony/SubscriptionInfo;)Landroid/telephony/SubscriptionInfo;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getSubscriptionsInGroup$23(Ljava/lang/String;Ljava/lang/String;Landroid/telephony/SubscriptionInfo;)Landroid/telephony/SubscriptionInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$NMYJAk2-CEOTLTRFvpx_pjhJ3qI(ILjava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$updateSubscription$12(ILjava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$O-LNe8rNkPeR4WmIzFD5qEXx6sM(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$updateEmbeddedSubscriptions$7(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$RJ_BHmAMvyHrWOHCaiL3SZ0gwrA(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;I)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$removeSubscriptionsFromGroup$21(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$TKlmBCeZIWrwehAFYaBXBe-NSpE(Landroid/telephony/SubscriptionInfo;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$isEsimBootStrapProvisioningActivated$35(Landroid/telephony/SubscriptionInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$TrCXENeXmZXzvNUyY08BXhena6E(Ljava/lang/String;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getSatelliteEntitlementPlmnList$33(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$YF9nuNV50qy6R3TMI-HgdkyQy2s(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;ILjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$updateSimStateForInactivePort$30(ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$_jfYHhAkhyAaN1Apoye-CM1wtUI(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Landroid/telephony/SubscriptionInfo;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getActiveSubscriptionInfoList$16(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Landroid/telephony/SubscriptionInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$d-wKiGwW5Ffhxi_EbgRLZTpPWHY(ILcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$setUiccApplicationsEnabled$28(ILcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$gDm50tPfkdXQY3LB3peSN3Vu-Yk(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$new$0()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$hvn2buRygxbpgEMg2ofVe-elsVA(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$dump$39(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$j_gfcfs5Uy_9og8TaOZLJm_qw7E(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$dump$40(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$jxuBzg1G4A0Yg3BLIREWhvU9N8Q(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/Runnable;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$updateEmbeddedSubscriptions$9(Ljava/lang/Runnable;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$lCuLCGsM1OQ1tpLJH_d-J7nOeE4(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getAllSubInfoList$14(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$lJMl765s6WvJEtc7mC7Sy6mckmU(Landroid/os/ParcelUuid;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$canPackageManageGroup$1(Landroid/os/ParcelUuid;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$lJP5iI49hEsRXMKMGeu9_BS8UB4(Landroid/telephony/SubscriptionInfo;Landroid/telephony/SubscriptionInfo;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$updateGroupDisabled$32(Landroid/telephony/SubscriptionInfo;Landroid/telephony/SubscriptionInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$o46Hue74OwFkQyPo2YpDq0AVS9A(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$updateSubscription$11(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$sfm39z1Vt3PXYYinn5ro5F4HGdM(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;ILjava/lang/String;Landroid/os/PersistableBundle;Ljava/lang/Runnable;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$updateSubscriptionByCarrierConfig$13(ILjava/lang/String;Landroid/os/PersistableBundle;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$v16hl-GK_SlGquyELovjsxYHLds(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Landroid/telephony/SubscriptionInfo;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getAllSubInfoList$15(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Landroid/telephony/SubscriptionInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$xlkq0NAts2RIlVyssQDPUcBj8Rw(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/util/List;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->lambda$getAvailableSubscriptionsInternalStream$17(Ljava/util/List;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmContext(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSubscriptionManagerServiceCallbacks(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionManagerServiceCallbacks:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTelephonyManager(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)Landroid/telephony/TelephonyManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mcancelEsimBootstrapTimer(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->cancelEsimBootstrapTimer()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlog(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlogl(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mupdateEmbeddedSubscriptions(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateEmbeddedSubscriptions()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mupdateUserIdToAvailableSubs(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateUserIdToAvailableSubs()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 32

    .line 166
    const-string v30, "satellite_entitlement_status"

    const-string v31, "satellite_entitlement_plmns"

    const-string v0, "enable_cmas_extreme_threat_alerts"

    const-string v1, "enable_cmas_severe_threat_alerts"

    const-string v2, "enable_cmas_amber_alerts"

    const-string v3, "enable_emergency_alerts"

    const-string v4, "alert_sound_duration"

    const-string v5, "alert_reminder_interval"

    const-string v6, "enable_alert_vibrate"

    const-string v7, "enable_alert_speech"

    const-string v8, "enable_etws_test_alerts"

    const-string v9, "enable_channel_50_alerts"

    const-string v10, "enable_cmas_test_alerts"

    const-string v11, "show_cmas_opt_out_dialog"

    const-string v12, "volte_vt_enabled"

    const-string v13, "vt_ims_enabled"

    const-string v14, "wfc_ims_enabled"

    const-string v15, "wfc_ims_mode"

    const-string v16, "wfc_ims_roaming_mode"

    const-string v17, "wfc_ims_roaming_enabled"

    const-string v18, "enabled_mobile_data_policies"

    const-string v19, "ims_rcs_uce_enabled"

    const-string v20, "cross_sim_calling_enabled"

    const-string v21, "rcs_config"

    const-string v22, "allowed_network_types_for_reasons"

    const-string v23, "d2d_sharing_status"

    const-string v24, "voims_opt_in_status"

    const-string v25, "d2d_sharing_contacts"

    const-string v26, "nr_advanced_calling_enabled"

    const-string v27, "satellite_enabled"

    const-string v28, "satellite_attach_enabled_for_carrier"

    const-string v29, "is_ntn"

    filled-new-array/range {v0 .. v31}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Set;->of([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->DIRECT_ACCESS_SUBSCRIPTION_COLUMNS:Ljava/util/Set;

    .line 220
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;-><init>()V

    sput-object v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->BINDER_WRAPPER:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 10
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 468
    invoke-direct {p0}, Lcom/android/internal/telephony/ISub$Stub;-><init>()V

    .line 282
    new-instance v0, Lcom/android/internal/telephony/LocalLog;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    .line 290
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    .line 294
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionManagerServiceCallbacks:Ljava/util/Set;

    .line 328
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUserIdToAvailableSubs:Ljava/util/Map;

    .line 469
    const-string v0, "Created SubscriptionManagerService"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 470
    sput-object p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->sInstance:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 471
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 472
    iput-object p3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 473
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 474
    const-class v1, Landroid/telephony/SubscriptionManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionManager;

    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 475
    const-class v1, Landroid/telephony/euicc/EuiccManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/euicc/EuiccManager;

    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mEuiccManager:Landroid/telephony/euicc/EuiccManager;

    .line 476
    const-class v1, Landroid/app/AppOpsManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AppOpsManager;

    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mAppOpsManager:Landroid/app/AppOpsManager;

    .line 477
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 478
    const-string v1, "ro.vendor.api_level"

    sget v2, Landroid/os/Build$VERSION;->DEVICE_INITIAL_SDK_INT:I

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mVendorApiLevel:I

    .line 481
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    .line 482
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mHandler:Landroid/os/Handler;

    .line 484
    new-instance p2, Landroid/os/HandlerThread;

    const-string v2, "SMSVC"

    invoke-direct {p2, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 485
    invoke-virtual {p2}, Landroid/os/HandlerThread;->start()V

    .line 487
    new-instance v3, Landroid/os/Handler;

    invoke-virtual {p2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {v3, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mBackgroundHandler:Landroid/os/Handler;

    .line 489
    new-instance p2, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$1;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "multi_sim_voice_call"

    const/4 v5, -0x1

    invoke-static {v3, v4, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    invoke-direct {p2, p0, v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$1;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;I)V

    iput-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mDefaultVoiceSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    .line 505
    new-instance p2, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$2;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "multi_sim_data_call"

    invoke-static {v3, v4, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    invoke-direct {p2, p0, v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$2;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;I)V

    iput-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mDefaultDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    .line 521
    new-instance p2, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$3;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "multi_sim_sms"

    invoke-static {v3, v4, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    invoke-direct {p2, p0, v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$3;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;I)V

    iput-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mDefaultSmsSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    .line 537
    new-instance p2, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-direct {p2, v5}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;-><init>(I)V

    iput-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mDefaultSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    .line 539
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSupportedModemCount()I

    move-result p2

    new-array p2, p2, [I

    iput-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSimState:[I

    const/4 v0, 0x0

    .line 540
    invoke-static {p2, v0}, Ljava/util/Arrays;->fill([II)V

    .line 544
    new-instance p2, Landroid/os/HandlerThread;

    invoke-direct {p2, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 545
    invoke-virtual {p2}, Landroid/os/HandlerThread;->start()V

    .line 550
    invoke-virtual {p2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$4;

    .line 551
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    invoke-direct {v0, p0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$4;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/util/concurrent/Executor;)V

    .line 548
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->onCreateSubscriptionDatabaseManager(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;)Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    move-result-object p2

    iput-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 598
    const-string p2, "android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED"

    .line 599
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result p3

    .line 598
    invoke-direct {p0, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->broadcastSubId(Ljava/lang/String;I)V

    .line 600
    const-string p2, "android.intent.action.ACTION_DEFAULT_VOICE_SUBSCRIPTION_CHANGED"

    .line 601
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultVoiceSubId()I

    move-result p3

    .line 600
    invoke-direct {p0, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->broadcastSubId(Ljava/lang/String;I)V

    .line 602
    const-string p2, "android.telephony.action.DEFAULT_SMS_SUBSCRIPTION_CHANGED"

    .line 603
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSmsSubId()I

    move-result p3

    .line 602
    invoke-direct {p0, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->broadcastSubId(Ljava/lang/String;I)V

    .line 604
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateDefaultSubId()V

    .line 608
    invoke-static {}, Landroid/telephony/TelephonyFrameworkInitializer;->getTelephonyServiceManager()Landroid/os/TelephonyServiceManager;

    move-result-object p2

    .line 609
    invoke-virtual {p2}, Landroid/os/TelephonyServiceManager;->getSubscriptionServiceRegisterer()Landroid/os/TelephonyServiceManager$ServiceRegisterer;

    move-result-object p2

    .line 610
    invoke-virtual {p2}, Landroid/os/TelephonyServiceManager$ServiceRegisterer;->get()Landroid/os/IBinder;

    move-result-object p3

    if-nez p3, :cond_11b

    .line 611
    invoke-virtual {p2, p0}, Landroid/os/TelephonyServiceManager$ServiceRegisterer;->register(Landroid/os/IBinder;)V

    .line 614
    :cond_11b
    new-instance p2, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda31;

    invoke-direct {p2, p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda31;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)V

    invoke-virtual {v1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 623
    invoke-static {}, Landroid/telephony/SubscriptionManager;->invalidateSubscriptionManagerServiceCaches()V

    .line 625
    new-instance p2, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$5;

    invoke-direct {p2, p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$5;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)V

    new-instance p3, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.USER_UNLOCKED"

    invoke-direct {p3, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 631
    const-string p1, "Registered iSub service"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist broadcastSubId(Ljava/lang/String;I)V
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3314
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x20000000

    .line 3315
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3316
    invoke-static {v0, p2}, Landroid/telephony/SubscriptionManager;->putSubscriptionIdExtra(Landroid/content/Intent;I)V

    .line 3317
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 3318
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "broadcastSubId action: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " subId= "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist canPackageManageGroup(Landroid/os/ParcelUuid;Ljava/lang/String;)Z
    .registers 5
    .param p1    # Landroid/os/ParcelUuid;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    if-eqz p1, :cond_66

    .line 657
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5e

    .line 664
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda17;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda17;-><init>(Landroid/os/ParcelUuid;)V

    .line 665
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda3;-><init>()V

    .line 666
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 667
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 671
    invoke-static {p1}, Lcom/android/internal/telephony/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_36

    return v1

    :cond_36
    const/4 v0, 0x0

    .line 677
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionInfo;

    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getGroupOwner()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    return v1

    .line 680
    :cond_48
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda18;-><init>()V

    .line 681
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p1

    .line 680
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->checkCarrierPrivilegeOnSubList([ILjava/lang/String;)Z

    move-result p0

    return p0

    .line 658
    :cond_5e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty callingPackage"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 654
    :cond_66
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid groupUuid"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private blacklist cancelEsimBootstrapTimer()V
    .registers 2

    .line 1648
    sget-object v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->bootstrapProvisioningTimer:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_f

    .line 1649
    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    const/4 v0, 0x0

    .line 1650
    sput-object v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->bootstrapProvisioningTimer:Landroid/os/CountDownTimer;

    .line 1651
    const-string v0, "bootstrapProvisioningTimer timer cancelled."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    :cond_f
    return-void
.end method

.method private blacklist checkAndGetSubId(I)I
    .registers 4

    const/4 v0, -0x1

    if-ne p1, v0, :cond_4

    return p1

    :cond_4
    const v0, 0x7fffffff

    if-ne p1, v0, :cond_e

    .line 3850
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSubId()I

    move-result p0

    return p0

    .line 3851
    :cond_e
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result p0

    if-eqz p0, :cond_15

    return p1

    .line 3852
    :cond_15
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid SubId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private blacklist checkCarrierPrivilegeOnSubList([ILjava/lang/String;)Z
    .registers 9
    .param p1    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 698
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_70

    aget v3, p1, v2

    .line 699
    iget-object v4, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 700
    invoke-virtual {v4, v3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v4

    if-nez v4, :cond_29

    .line 702
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "checkCarrierPrivilegeOnSubList: subId "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    return v1

    .line 706
    :cond_29
    invoke-virtual {v4}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isActive()Z

    move-result v5

    if-eqz v5, :cond_4c

    .line 707
    iget-object v4, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v4, v3}, Landroid/telephony/TelephonyManager;->hasCarrierPrivileges(I)Z

    move-result v4

    if-nez v4, :cond_6d

    .line 708
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "checkCarrierPrivilegeOnSubList: Does not have carrier privilege on sub "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    return v1

    .line 713
    :cond_4c
    iget-object v5, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v4}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->toSubscriptionInfo()Landroid/telephony/SubscriptionInfo;

    move-result-object v4

    invoke-virtual {v5, v4, p2}, Landroid/telephony/SubscriptionManager;->canManageSubscription(Landroid/telephony/SubscriptionInfo;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6d

    .line 715
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "checkCarrierPrivilegeOnSubList: cannot manage sub "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    return v1

    :cond_6d
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_70
    const/4 p0, 0x1

    return p0
.end method

.method private blacklist checkPhoneNumberSource(I)V
    .registers 4

    const/4 p0, 0x1

    if-eq p1, p0, :cond_21

    const/4 p0, 0x2

    if-eq p1, p0, :cond_21

    const/4 p0, 0x3

    if-ne p1, p0, :cond_a

    goto :goto_21

    .line 3865
    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid number source "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_21
    :goto_21
    return-void
.end method

.method private blacklist conditionallyRemoveIdentifiers(Landroid/telephony/SubscriptionInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/telephony/SubscriptionInfo;
    .registers 12
    .param p1    # Landroid/telephony/SubscriptionInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 811
    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v6

    const/4 v5, 0x1

    move-object v0, p0

    move v1, v6

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 812
    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->hasSubscriberIdentifierAccess(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    .line 814
    invoke-direct {p0, v6, p2, p3, p4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->hasPhoneNumberAccess(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz v0, :cond_17

    if-eqz p0, :cond_17

    return-object p1

    .line 821
    :cond_17
    new-instance p2, Landroid/telephony/SubscriptionInfo$Builder;

    invoke-direct {p2, p1}, Landroid/telephony/SubscriptionInfo$Builder;-><init>(Landroid/telephony/SubscriptionInfo;)V

    const/4 p1, 0x0

    if-nez v0, :cond_28

    .line 823
    invoke-virtual {p2, p1}, Landroid/telephony/SubscriptionInfo$Builder;->setIccId(Ljava/lang/String;)Landroid/telephony/SubscriptionInfo$Builder;

    .line 824
    invoke-virtual {p2, p1}, Landroid/telephony/SubscriptionInfo$Builder;->setCardString(Ljava/lang/String;)Landroid/telephony/SubscriptionInfo$Builder;

    .line 825
    invoke-virtual {p2, p1}, Landroid/telephony/SubscriptionInfo$Builder;->setGroupUuid(Ljava/lang/String;)Landroid/telephony/SubscriptionInfo$Builder;

    :cond_28
    if-nez p0, :cond_2d

    .line 829
    invoke-virtual {p2, p1}, Landroid/telephony/SubscriptionInfo$Builder;->setNumber(Ljava/lang/String;)Landroid/telephony/SubscriptionInfo$Builder;

    .line 831
    :cond_2d
    invoke-virtual {p2}, Landroid/telephony/SubscriptionInfo$Builder;->build()Landroid/telephony/SubscriptionInfo;

    move-result-object p0

    return-object p0
.end method

.method private blacklist enforcePermissionAccessAllUserProfiles()V
    .registers 4

    .line 2142
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->enforceSubscriptionUserFilter()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 2143
    :cond_9
    const-string v0, "android.permission.INTERACT_ACROSS_USERS_FULL"

    const-string v1, "android.permission.INTERACT_ACROSS_PROFILES"

    const-string v2, "android.permission.INTERACT_ACROSS_USERS"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "To access across profiles"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method private varargs blacklist enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4359
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->hasPermissions([Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 4360
    :cond_7
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Does not have any of the following permissions. "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4362
    invoke-static {p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private blacklist enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    if-eqz p1, :cond_48

    .line 4653
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mPackageManager:Landroid/content/pm/PackageManager;

    if-nez v0, :cond_7

    goto :goto_48

    .line 4657
    :cond_7
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->enforceTelephonyFeatureMappingForPublicApis()Z

    move-result v0

    if-eqz v0, :cond_48

    const-wide/32 v0, 0x11c2f5c6

    .line 4659
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v2

    .line 4658
    invoke-static {v0, v1, p1, v2}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JLjava/lang/String;Landroid/os/UserHandle;)Z

    move-result p1

    if-eqz p1, :cond_48

    iget p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mVendorApiLevel:I

    const/16 v0, 0x23

    if-ge p1, v0, :cond_23

    goto :goto_48

    .line 4667
    :cond_23
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string p1, "android.hardware.telephony.subscription"

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2e

    return-void

    .line 4668
    :cond_2e
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " is unsupported without "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_48
    :goto_48
    return-void
.end method

.method private blacklist getActiveSubIdListAsUser(ZLandroid/os/UserHandle;)[I
    .registers 5
    .param p2    # Landroid/os/UserHandle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3351
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda32;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;ZLandroid/os/UserHandle;)V

    .line 3352
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda33;

    invoke-direct {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda33;-><init>()V

    .line 3359
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    .line 3360
    invoke-interface {p0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p0

    return-object p0
.end method

.method private blacklist getAvailableSubscriptionsInternalStream()Ljava/util/stream/Stream;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;",
            ">;"
        }
    .end annotation

    .line 2196
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getIccIdsOfInsertedPhysicalSims()Ljava/util/List;

    move-result-object v0

    .line 2198
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda49;

    invoke-direct {v2, p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda49;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/util/List;)V

    .line 2199
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method private blacklist getCallingPackage()Ljava/lang/String;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 4502
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3e9

    if-ne v0, v1, :cond_b

    .line 4504
    const-string p0, "com.android.phone"

    return-object p0

    .line 4506
    :cond_b
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 4507
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 4506
    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private blacklist getCardNumber(I)I
    .registers 4

    add-int/lit8 v0, p1, -0x1

    :goto_2
    if-lez v0, :cond_15

    .line 4759
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v1

    if-eqz v1, :cond_12

    .line 4760
    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isVisible()Z

    move-result v1

    if-nez v1, :cond_12

    add-int/lit8 p1, p1, -0x1

    :cond_12
    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    :cond_15
    return p1
.end method

.method private blacklist getColor()I
    .registers 3

    .line 1063
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x1070110

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p0

    .line 1064
    array-length v0, p0

    if-nez v0, :cond_12

    const/4 p0, -0x1

    return p0

    .line 1065
    :cond_12
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 1066
    array-length v1, p0

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    aget p0, p0, v0

    return p0
.end method

.method private blacklist getCurrentPackageName()Ljava/lang/String;
    .registers 3
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 4641
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mPackageManager:Landroid/content/pm/PackageManager;

    const/4 v0, 0x0

    if-nez p0, :cond_6

    return-object v0

    .line 4642
    :cond_6
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_11

    goto :goto_14

    :cond_11
    const/4 v0, 0x0

    .line 4643
    aget-object v0, p0, v0

    :goto_14
    return-object v0
.end method

.method private blacklist getDefaultAsUser(II)I
    .registers 4

    .line 3097
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->workProfileApiSplit()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 3099
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoStreamAsUser(Landroid/os/UserHandle;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda2;-><init>()V

    .line 3100
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 3101
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    .line 3102
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_30

    const/4 p1, 0x0

    .line 3103
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result p0

    return p0

    :cond_30
    return p2
.end method

.method private blacklist getIccIdsOfInsertedPhysicalSims()Ljava/util/List;
    .registers 7
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 839
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 840
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccSlots()[Lcom/android/internal/telephony/uicc/UiccSlot;

    move-result-object p0

    if-nez p0, :cond_e

    return-object v0

    .line 843
    :cond_e
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_11
    if-ge v3, v1, :cond_41

    aget-object v4, p0, v3

    if-eqz v4, :cond_3e

    .line 844
    invoke-virtual {v4}, Lcom/android/internal/telephony/uicc/UiccSlot;->getCardState()Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;

    move-result-object v5

    if-eqz v5, :cond_3e

    .line 845
    invoke-virtual {v4}, Lcom/android/internal/telephony/uicc/UiccSlot;->getCardState()Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;->isCardPresent()Z

    move-result v5

    if-eqz v5, :cond_3e

    invoke-virtual {v4}, Lcom/android/internal/telephony/uicc/UiccSlot;->isEuicc()Z

    move-result v5

    if-nez v5, :cond_3e

    .line 847
    invoke-virtual {v4, v2}, Lcom/android/internal/telephony/uicc/UiccSlot;->getIccId(I)Ljava/lang/String;

    move-result-object v4

    .line 848
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3e

    .line 849
    invoke-static {v4}, Lcom/android/internal/telephony/uicc/IccUtils;->stripTrailingFs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3e
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    :cond_41
    return-object v0
.end method

.method public static blacklist getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 639
    sget-object v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->sInstance:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    return-object v0
.end method

.method private static blacklist getNameSourcePriority(I)I
    .registers 8

    const/4 v0, -0x1

    .line 1047
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v0, 0x0

    .line 1048
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x4

    .line 1049
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    .line 1050
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x3

    .line 1051
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    .line 1052
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Integer;

    move-result-object v1

    .line 1046
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 1053
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    .line 1054
    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private blacklist getPhoneNumberFromSourceInternal(II)Ljava/lang/String;
    .registers 7
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 3872
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 3873
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v0

    .line 3875
    const-string v1, ""

    const-string v2, "No SubscriptionInfo found for subId="

    if-nez v0, :cond_1f

    .line 3876
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    return-object v1

    :cond_1f
    const/4 v3, 0x1

    if-eq p2, v3, :cond_45

    const/4 v3, 0x2

    if-eq p2, v3, :cond_40

    const/4 v3, 0x3

    if-eq p2, v3, :cond_3b

    .line 3893
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    return-object v1

    .line 3891
    :cond_3b
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getNumberFromIms()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3889
    :cond_40
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getNumberFromCarrier()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3882
    :cond_45
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSlotIndex(I)I

    move-result p0

    invoke-static {p0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p0

    if-eqz p0, :cond_58

    .line 3884
    invoke-interface {p0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getLine1Number()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3886
    :cond_58
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getNumber()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private blacklist getPortIndex(Ljava/lang/String;)I
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1076
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccSlots()[Lcom/android/internal/telephony/uicc/UiccSlot;

    move-result-object p0

    .line 1077
    array-length v0, p0

    const/4 v1, 0x0

    :goto_8
    const/4 v2, -0x1

    if-ge v1, v0, :cond_19

    aget-object v3, p0, v1

    if-eqz v3, :cond_16

    .line 1079
    invoke-virtual {v3, p1}, Lcom/android/internal/telephony/uicc/UiccSlot;->getPortIndexFromIccId(Ljava/lang/String;)I

    move-result v3

    if-eq v3, v2, :cond_16

    return v3

    :cond_16
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_19
    return v2
.end method

.method private blacklist getSubscriptionInfoStreamAsUser(Landroid/os/UserHandle;)Ljava/util/stream/Stream;
    .registers 4
    .param p1    # Landroid/os/UserHandle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/UserHandle;",
            ")",
            "Ljava/util/stream/Stream<",
            "Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;",
            ">;"
        }
    .end annotation

    .line 4280
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda50;

    invoke-direct {v1, p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda50;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Landroid/os/UserHandle;)V

    .line 4281
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method private varargs blacklist hasPermissions([Ljava/lang/String;)Z
    .registers 7
    .param p1    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4372
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_14

    aget-object v3, p1, v2

    .line 4373
    iget-object v4, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v3}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_14
    return v1
.end method

.method private blacklist hasPhoneNumberAccess(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 756
    :try_start_0
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadPhoneNumber(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0
    :try_end_6
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_6} :catch_7

    return p0

    :catch_7
    const/4 p0, 0x0

    return p0
.end method

.method private blacklist hasSubscriberIdentifierAccess(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 12
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 778
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-static/range {v0 .. v5}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadSubscriberIdentifiers(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0
    :try_end_b
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_b} :catch_c

    return p0

    :catch_c
    const/4 p0, 0x0

    return p0
.end method

.method private blacklist insertSubscriptionInfo(Ljava/lang/String;ILjava/lang/String;I)I
    .registers 8
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/android/internal/telephony/Phone;->convertAllowedNetworkTypeMapIndexToDbName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/android/internal/telephony/RILConstants;->PREFERRED_NETWORK_MODE:I

    .line 1102
    invoke-static {v1}, Landroid/telephony/RadioAccessFamily;->getRafFromNetworkType(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1103
    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    invoke-direct {v1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;-><init>()V

    .line 1104
    invoke-virtual {v1, p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setIccId(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    .line 1105
    invoke-virtual {v1, p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCardString(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    .line 1106
    invoke-virtual {v1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setSimSlotIndex(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    .line 1107
    invoke-virtual {v1, p4}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setType(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    .line 1108
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getColor()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setIconTint(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    .line 1109
    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setAllowedNetworkTypesForReasons(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v0

    if-eqz p3, :cond_45

    .line 1111
    invoke-virtual {v0, p3}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setDisplayName(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1114
    :cond_45
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->build()Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->insertSubscriptionInfo(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I

    move-result v0

    .line 1115
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertSubscriptionInfo: Inserted a new subscription. subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", slotIndex="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", iccId="

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1116
    invoke-static {p1}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", displayName="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", type="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1118
    invoke-static {p4}, Landroid/telephony/SubscriptionManager;->subscriptionTypeToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1115
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    return v0
.end method

.method private blacklist isMockModemAllowed()Z
    .registers 2

    .line 4745
    const-string p0, "persist.radio.allow_mock_modem"

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    .line 4746
    invoke-static {p0, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_14

    const-string p0, "ro.boot.radio.allow_mock_modem"

    .line 4747
    invoke-static {p0, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_15

    :cond_14
    const/4 v0, 0x1

    :cond_15
    return v0
.end method

.method private blacklist isSatellitePlmn(Ljava/lang/String;)Z
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4689
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_f

    .line 4690
    const-string p1, "isSatellitePlmn: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 4697
    :cond_f
    :try_start_f
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10402ac

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1c
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_f .. :try_end_1c} :catch_1d

    goto :goto_33

    :catch_1d
    move-exception v0

    .line 4699
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isSatellitePlmn: id= 17040044, ex="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 4701
    :goto_33
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4e

    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isMockModemAllowed()Z

    move-result v1

    if-eqz v1, :cond_4e

    .line 4702
    const-string v0, "isSatellitePlmn: Read config_satellite_sim_plmn_identifier from device config"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 4703
    const-string v0, "config_satellite_sim_plmn_identifier"

    const-string v1, ""

    const-string v2, "telephony"

    invoke-static {v2, v0, v1}, Landroid/provider/DeviceConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4706
    :cond_4e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isSatellitePlmn: overlayMccMnc="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mccMnc="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 4707
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method private blacklist isSatelliteSpn(Ljava/lang/String;)Z
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4718
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 4719
    const-string p1, "isSatelliteSpn: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    return v1

    .line 4726
    :cond_f
    :try_start_f
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x10402ad

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1c
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_f .. :try_end_1c} :catch_1d

    goto :goto_33

    :catch_1d
    move-exception v0

    .line 4728
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isSatelliteSpn: id= 17040045, ex="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 4730
    :goto_33
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4e

    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isMockModemAllowed()Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 4731
    const-string v0, "isSatelliteSpn: Read config_satellite_sim_spn_identifier from device config"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 4732
    const-string v0, "config_satellite_sim_spn_identifier"

    const-string v2, ""

    const-string v3, "telephony"

    invoke-static {v3, v0, v2}, Landroid/provider/DeviceConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4735
    :cond_4e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isSatelliteSpn: overlaySpn="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", spn="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 4737
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_7c

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_77

    goto :goto_7c

    .line 4741
    :cond_77
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_7c
    :goto_7c
    return v1
.end method

.method private blacklist isSubscriptionAssociatedWithUserInternal(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;I)Z
    .registers 7
    .param p1    # Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4197
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->enforceSubscriptionUserFilter()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_36

    const-wide/32 v2, 0x11a5c582

    .line 4199
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 4198
    invoke-static {v2, v3, v0}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JI)Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_36

    .line 4203
    :cond_17
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getUserId()I

    move-result v0

    const/16 v2, -0x2710

    if-ne v0, v2, :cond_2b

    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUserIdToAvailableSubs:Ljava/util/Map;

    .line 4204
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_36

    .line 4205
    :cond_2b
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getUserId()I

    move-result p0

    if-eq p2, p0, :cond_36

    const/4 p0, -0x1

    if-ne p2, p0, :cond_35

    goto :goto_36

    :cond_35
    const/4 v1, 0x0

    :cond_36
    :goto_36
    return v1
.end method

.method private blacklist isSubscriptionAssociatedWithUserNoCheck(ILandroid/os/UserHandle;)Z
    .registers 5
    .param p2    # Landroid/os/UserHandle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4159
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 4160
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v0

    if-eqz v0, :cond_47

    .line 4168
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v1}, Lcom/android/internal/telephony/flags/FeatureFlags;->enforceSubscriptionUserFilter()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 4170
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    .line 4169
    invoke-direct {p0, v0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isSubscriptionAssociatedWithUserInternal(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;I)Z

    move-result p0

    return p0

    .line 4173
    :cond_19
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 4177
    :try_start_1d
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoListAssociatedWithUser(Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p0

    .line 4179
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_25
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/telephony/SubscriptionInfo;

    .line 4180
    invoke-virtual {p2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result p2
    :try_end_35
    .catchall {:try_start_1d .. :try_end_35} :catchall_3c

    if-ne p2, p1, :cond_25

    .line 4186
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_3c
    move-exception p0

    goto :goto_43

    :cond_3e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return p0

    :goto_43
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4187
    throw p0

    .line 4163
    :cond_47
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[isSubscriptionAssociatedWithUser]: Subscription doesn\'t exist: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static synthetic blacklist lambda$canPackageManageGroup$1(Landroid/os/ParcelUuid;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 2

    .line 665
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Landroid/os/ParcelUuid;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$dump$37(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 5

    .line 4815
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Logical SIM slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ": subId="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic blacklist lambda$dump$38(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;
    .registers 1

    .line 4854
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic blacklist lambda$dump$39(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Ljava/lang/String;
    .registers 1

    .line 4860
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic blacklist lambda$dump$40(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;
    .registers 1

    .line 4866
    invoke-virtual {p0}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic blacklist lambda$dump$41(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;
    .registers 1

    .line 4871
    invoke-virtual {p0}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getAccessibleSubscriptionInfoList$18(Ljava/lang/String;Landroid/telephony/SubscriptionInfo;)Z
    .registers 4

    .line 2252
    invoke-virtual {p2}, Landroid/telephony/SubscriptionInfo;->isEmbedded()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 2253
    invoke-virtual {p0, p2, p1}, Landroid/telephony/SubscriptionManager;->canManageSubscription(Landroid/telephony/SubscriptionInfo;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method private synthetic blacklist lambda$getActiveSubIdListAsUser$24(ZLandroid/os/UserHandle;Ljava/lang/Integer;)Z
    .registers 5

    .line 3353
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 3354
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {v0, p3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p3

    if-eqz p3, :cond_20

    if-eqz p1, :cond_14

    .line 3355
    invoke-virtual {p3}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isVisible()Z

    move-result p1

    if-eqz p1, :cond_20

    .line 3357
    :cond_14
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    .line 3356
    invoke-direct {p0, p3, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isSubscriptionAssociatedWithUserInternal(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;I)Z

    move-result p0

    if-eqz p0, :cond_20

    const/4 p0, 0x1

    goto :goto_21

    :cond_20
    const/4 p0, 0x0

    :goto_21
    return p0
.end method

.method private static synthetic blacklist lambda$getActiveSubIdListAsUser$25(Ljava/lang/Integer;)I
    .registers 1

    .line 3359
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private synthetic blacklist lambda$getActiveSubscriptionInfoList$16(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Landroid/telephony/SubscriptionInfo;
    .registers 5

    .line 2097
    invoke-virtual {p3}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->toSubscriptionInfo()Landroid/telephony/SubscriptionInfo;

    move-result-object p3

    const-string v0, "getActiveSubscriptionInfoList"

    invoke-direct {p0, p3, p1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->conditionallyRemoveIdentifiers(Landroid/telephony/SubscriptionInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/telephony/SubscriptionInfo;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getAllSubInfoList$14(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 5

    .line 1918
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 1919
    invoke-virtual {p3}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result p3

    const-string v0, "getAllSubInfoList"

    .line 1918
    invoke-static {p0, p3, p1, p2, v0}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadPhoneStateNoThrow(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private synthetic blacklist lambda$getAllSubInfoList$15(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Landroid/telephony/SubscriptionInfo;
    .registers 5

    .line 1924
    invoke-virtual {p3}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->toSubscriptionInfo()Landroid/telephony/SubscriptionInfo;

    move-result-object p3

    const-string v0, "getAllSubInfoList"

    invoke-direct {p0, p3, p1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->conditionallyRemoveIdentifiers(Landroid/telephony/SubscriptionInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/telephony/SubscriptionInfo;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getAvailableSubscriptionsInternalStream$17(Ljava/util/List;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 4

    .line 2199
    invoke-virtual {p2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isActive()Z

    move-result v0

    if-nez v0, :cond_23

    invoke-virtual {p2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getIccId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_23

    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mEuiccManager:Landroid/telephony/euicc/EuiccManager;

    if-eqz p0, :cond_21

    .line 2200
    invoke-virtual {p0}, Landroid/telephony/euicc/EuiccManager;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_21

    .line 2201
    invoke-virtual {p2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isEmbedded()Z

    move-result p0

    if-eqz p0, :cond_21

    goto :goto_23

    :cond_21
    const/4 p0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 p0, 0x1

    :goto_24
    return p0
.end method

.method private static synthetic blacklist lambda$getEnabledSubscriptionId$26(ILcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 3

    .line 3514
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isActive()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSimSlotIndex()I

    move-result p1

    if-ne p1, p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private synthetic blacklist lambda$getOpportunisticSubscriptions$19(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 5

    .line 2767
    invoke-virtual {p3}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isOpportunistic()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 2769
    invoke-virtual {p3}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result p3

    const-string v0, "getOpportunisticSubscriptions"

    .line 2768
    invoke-static {p0, p3, p1, p2, v0}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadPhoneStateNoThrow(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method private synthetic blacklist lambda$getOpportunisticSubscriptions$20(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Landroid/telephony/SubscriptionInfo;
    .registers 5

    .line 2774
    invoke-virtual {p3}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->toSubscriptionInfo()Landroid/telephony/SubscriptionInfo;

    move-result-object p3

    const-string v0, "getOpportunisticSubscriptions"

    invoke-direct {p0, p3, p1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->conditionallyRemoveIdentifiers(Landroid/telephony/SubscriptionInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/telephony/SubscriptionInfo;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic blacklist lambda$getSatelliteEntitlementPlmnList$33(Ljava/lang/String;)Z
    .registers 1

    .line 4593
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static synthetic blacklist lambda$getSatelliteEntitlementPlmnList$34(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 4594
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private synthetic blacklist lambda$getSubscriptionInfoStreamAsUser$29(Landroid/os/UserHandle;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 3

    .line 4282
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    .line 4281
    invoke-direct {p0, p2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isSubscriptionAssociatedWithUserInternal(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;I)Z

    move-result p0

    return p0
.end method

.method private synthetic blacklist lambda$getSubscriptionsInGroup$22(Landroid/os/ParcelUuid;Ljava/lang/String;Ljava/lang/String;Landroid/telephony/SubscriptionInfo;)Z
    .registers 6

    .line 2975
    invoke-virtual {p4}, Landroid/telephony/SubscriptionInfo;->getGroupUuid()Landroid/os/ParcelUuid;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/ParcelUuid;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_22

    iget-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 2976
    invoke-virtual {p1, p4, p2}, Landroid/telephony/SubscriptionManager;->canManageSubscription(Landroid/telephony/SubscriptionInfo;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_20

    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 2978
    invoke-virtual {p4}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result p1

    const-string p4, "getSubscriptionsInGroup"

    .line 2977
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadPhoneStateNoThrow(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_22

    :cond_20
    const/4 p0, 0x1

    goto :goto_23

    :cond_22
    const/4 p0, 0x0

    :goto_23
    return p0
.end method

.method private synthetic blacklist lambda$getSubscriptionsInGroup$23(Ljava/lang/String;Ljava/lang/String;Landroid/telephony/SubscriptionInfo;)Landroid/telephony/SubscriptionInfo;
    .registers 5

    .line 2980
    const-string v0, "getSubscriptionsInGroup"

    invoke-direct {p0, p3, p1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->conditionallyRemoveIdentifiers(Landroid/telephony/SubscriptionInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/telephony/SubscriptionInfo;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic blacklist lambda$isEsimBootStrapProvisioningActivated$35(Landroid/telephony/SubscriptionInfo;)Z
    .registers 2

    if-eqz p0, :cond_a

    .line 4616
    invoke-virtual {p0}, Landroid/telephony/SubscriptionInfo;->getProfileClass()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_a

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private static synthetic blacklist lambda$markSubscriptionsInactive$3(ILcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 2

    .line 1024
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSimSlotIndex()I

    move-result p1

    if-ne p1, p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method private synthetic blacklist lambda$markSubscriptionsInactive$4(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 5

    .line 1026
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result v1

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setSimSlotIndex(II)V

    .line 1030
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result v1

    .line 1031
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getIccId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPortIndex(Ljava/lang/String;)I

    move-result p0

    .line 1030
    invoke-virtual {v0, v1, p0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setPortIndex(II)V

    return-void
.end method

.method private synthetic blacklist lambda$new$0()V
    .registers 3

    .line 617
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.telephony.euicc"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 619
    invoke-static {}, Lcom/android/internal/telephony/euicc/EuiccController;->get()Lcom/android/internal/telephony/euicc/EuiccController;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mEuiccController:Lcom/android/internal/telephony/euicc/EuiccController;

    :cond_14
    return-void
.end method

.method private static synthetic blacklist lambda$removeSubscriptionsFromGroup$21(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;I)Z
    .registers 2

    .line 2837
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result p0

    if-ne p1, p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method private static synthetic blacklist lambda$setUiccApplicationsEnabled$27(Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;I)V
    .registers 2

    .line 3660
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;->onUiccApplicationsEnabledChanged(I)V

    return-void
.end method

.method private static synthetic blacklist lambda$setUiccApplicationsEnabled$28(ILcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;)V
    .registers 3

    .line 3659
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda51;

    invoke-direct {v0, p1, p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda51;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;I)V

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static synthetic blacklist lambda$slotMappingToString$36(Ljava/util/Map$Entry;)Ljava/lang/String;
    .registers 3

    .line 4679
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ": subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$syncGroupedSetting$2(I)V
    .registers 4

    .line 731
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 732
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v0

    if-nez v0, :cond_1d

    .line 734
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "syncSettings: Can\'t find subscription info for sub "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    return-void

    .line 738
    :cond_1d
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->syncToGroup(I)V

    return-void
.end method

.method private static synthetic blacklist lambda$updateEmbeddedSubscriptions$5(Ljava/util/Set;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 2

    .line 1291
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private synthetic blacklist lambda$updateEmbeddedSubscriptions$6(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 4

    .line 1293
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateEmbeddedSubscriptions: Mark the deleted sub "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1294
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " as non-embedded."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1293
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 1295
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 1296
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result p1

    const/4 v0, 0x0

    .line 1295
    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setEmbedded(IZ)V

    return-void
.end method

.method private synthetic blacklist lambda$updateEmbeddedSubscriptions$7(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 4

    .line 1299
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isEmbedded()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 1300
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isActive()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 1301
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getPortIndex()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_21

    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSimState:[I

    .line 1303
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSimSlotIndex()I

    move-result p1

    aget p0, p0, p1

    const/16 p1, 0xa

    if-ne p0, p1, :cond_21

    const/4 p0, 0x1

    goto :goto_22

    :cond_21
    const/4 p0, 0x0

    :goto_22
    return p0
.end method

.method private static synthetic blacklist lambda$updateEmbeddedSubscriptions$8(Ljava/lang/Runnable;)V
    .registers 1

    if-eqz p0, :cond_5

    .line 1318
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_5
    return-void
.end method

.method private synthetic blacklist lambda$updateEmbeddedSubscriptions$9(Ljava/lang/Runnable;Ljava/util/List;)V
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1135
    iget-object v2, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mEuiccManager:Landroid/telephony/euicc/EuiccManager;

    if-eqz v2, :cond_295

    invoke-virtual {v2}, Landroid/telephony/euicc/EuiccManager;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_295

    iget-object v2, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mEuiccController:Lcom/android/internal/telephony/euicc/EuiccController;

    if-nez v2, :cond_14

    goto/16 :goto_295

    .line 1143
    :cond_14
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    .line 1144
    const-string v3, "updateEmbeddedSubscriptions: start to get euicc profiles."

    invoke-direct {v0, v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1146
    iget-object v3, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {v3}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccSlots()[Lcom/android/internal/telephony/uicc/UiccSlot;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_27
    if-ge v6, v4, :cond_44

    aget-object v7, v3, v6

    if-eqz v7, :cond_41

    .line 1148
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "  "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    :cond_41
    add-int/lit8 v6, v6, 0x1

    goto :goto_27

    .line 1155
    :cond_44
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v5

    :goto_49
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_239

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 1156
    iget-object v7, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mEuiccController:Lcom/android/internal/telephony/euicc/EuiccController;

    .line 1157
    invoke-virtual {v7, v6}, Lcom/android/internal/telephony/euicc/EuiccController;->blockingGetEuiccProfileInfoList(I)Landroid/service/euicc/GetEuiccProfileInfoListResult;

    move-result-object v7

    .line 1158
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "updateEmbeddedSubscriptions: cardId="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", result="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    if-nez v7, :cond_83

    .line 1161
    const-string v6, "Failed to get euicc profiles."

    invoke-direct {v0, v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    goto :goto_49

    .line 1165
    :cond_83
    invoke-virtual {v7}, Landroid/service/euicc/GetEuiccProfileInfoListResult;->getResult()I

    move-result v8

    if-eqz v8, :cond_a6

    .line 1166
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Failed to get euicc profile info. result="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1167
    invoke-virtual {v7}, Landroid/service/euicc/GetEuiccProfileInfoListResult;->getResult()I

    move-result v7

    invoke-static {v7}, Landroid/service/euicc/EuiccService;->resultToString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1166
    invoke-direct {v0, v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    goto :goto_49

    .line 1173
    :cond_a6
    invoke-virtual {v7}, Landroid/service/euicc/GetEuiccProfileInfoListResult;->getProfiles()Ljava/util/List;

    move-result-object v4

    const/4 v8, 0x1

    if-eqz v4, :cond_230

    invoke-virtual {v7}, Landroid/service/euicc/GetEuiccProfileInfoListResult;->getProfiles()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_b9

    goto/16 :goto_230

    .line 1178
    :cond_b9
    invoke-virtual {v7}, Landroid/service/euicc/GetEuiccProfileInfoListResult;->getIsRemovable()Z

    move-result v4

    .line 1180
    invoke-virtual {v7}, Landroid/service/euicc/GetEuiccProfileInfoListResult;->getProfiles()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_c5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_235

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/service/euicc/EuiccProfileInfo;

    .line 1181
    iget-object v10, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 1182
    invoke-virtual {v9}, Landroid/service/euicc/EuiccProfileInfo;->getIccid()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternalByIccId(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v10

    const/4 v11, -0x1

    if-nez v10, :cond_10b

    .line 1186
    invoke-virtual {v9}, Landroid/service/euicc/EuiccProfileInfo;->getIccid()Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x0

    invoke-direct {v0, v10, v11, v12, v5}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->insertSubscriptionInfo(Ljava/lang/String;ILjava/lang/String;I)I

    move-result v10

    .line 1189
    iget-object v12, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    iget-object v13, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    .line 1190
    invoke-direct {v0, v10}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCardNumber(I)I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v14

    const v15, 0x104032f

    invoke-virtual {v13, v15, v14}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    .line 1189
    invoke-virtual {v12, v10, v13}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setDisplayName(ILjava/lang/String;)V

    .line 1191
    iget-object v12, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v12, v10}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v10

    .line 1194
    :cond_10b
    invoke-virtual {v10}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getDisplayNameSource()I

    move-result v12

    .line 1195
    invoke-virtual {v10}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getCarrierId()I

    move-result v13

    .line 1200
    iget-object v14, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 1201
    invoke-virtual {v14, v10}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->onCreateSubscriptionInfoInternalBuilder(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v14

    .line 1204
    invoke-virtual {v14, v8}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setEmbedded(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1206
    invoke-virtual {v9}, Landroid/service/euicc/EuiccProfileInfo;->getUiccAccessRules()Ljava/util/List;

    move-result-object v15

    if-eqz v15, :cond_12f

    .line 1207
    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_12f

    .line 1208
    invoke-virtual {v9}, Landroid/service/euicc/EuiccProfileInfo;->getUiccAccessRules()Ljava/util/List;

    move-result-object v15

    invoke-virtual {v14, v15}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setNativeAccessRules(Ljava/util/List;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1210
    :cond_12f
    invoke-virtual {v14, v4}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setRemovableEmbedded(Z)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1213
    invoke-virtual {v9}, Landroid/service/euicc/EuiccProfileInfo;->getNickname()Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_149

    .line 1215
    invoke-static {v12}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getNameSourcePriority(I)I

    move-result v12

    const/4 v5, 0x3

    invoke-static {v5}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getNameSourcePriority(I)I

    move-result v11

    if-gt v12, v11, :cond_149

    .line 1217
    invoke-virtual {v14, v15}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setDisplayName(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1218
    invoke-virtual {v14, v5}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setDisplayNameSource(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1222
    :cond_149
    iget-object v5, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v5}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v5

    if-eqz v5, :cond_160

    .line 1223
    invoke-virtual {v9}, Landroid/service/euicc/EuiccProfileInfo;->getServiceProviderName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isSatelliteSpn(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_165

    .line 1225
    invoke-virtual {v14, v8}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setOnlyNonTerrestrialNetwork(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move v5, v8

    goto :goto_166

    .line 1228
    :cond_160
    const-string v5, "updateEmupdateEmbeddedSubscriptions: oemEnabledSatelliteFlag is disabled"

    invoke-direct {v0, v5}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    :cond_165
    const/4 v5, 0x0

    .line 1232
    :goto_166
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result v11

    if-eqz v11, :cond_18d

    const-string v11, "telephony.test.bootstrap_cid"

    const/4 v12, -0x2

    .line 1233
    invoke-static {v11, v12}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v11

    if-ne v11, v13, :cond_18d

    .line 1236
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Hardcording as bootstrap subscription for cid="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v0, v11}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1237
    invoke-virtual {v14, v8}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setProfileClass(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    goto :goto_194

    .line 1239
    :cond_18d
    invoke-virtual {v9}, Landroid/service/euicc/EuiccProfileInfo;->getProfileClass()I

    move-result v11

    invoke-virtual {v14, v11}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setProfileClass(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1241
    :goto_194
    invoke-virtual {v9}, Landroid/service/euicc/EuiccProfileInfo;->getIccid()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v0, v11}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPortIndex(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v14, v11}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setPortIndex(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1243
    invoke-virtual {v9}, Landroid/service/euicc/EuiccProfileInfo;->getCarrierIdentifier()Landroid/service/carrier/CarrierIdentifier;

    move-result-object v9

    if-eqz v9, :cond_1df

    const/4 v11, -0x1

    if-ne v13, v11, :cond_1b1

    .line 1249
    iget-object v11, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 1250
    invoke-static {v11, v9}, Lcom/android/internal/telephony/CarrierResolver;->getCarrierIdFromIdentifier(Landroid/content/Context;Landroid/service/carrier/CarrierIdentifier;)I

    move-result v11

    .line 1249
    invoke-virtual {v14, v11}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCarrierId(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1252
    :cond_1b1
    invoke-virtual {v9}, Landroid/service/carrier/CarrierIdentifier;->getMcc()Ljava/lang/String;

    move-result-object v11

    .line 1253
    invoke-virtual {v9}, Landroid/service/carrier/CarrierIdentifier;->getMnc()Ljava/lang/String;

    move-result-object v9

    .line 1254
    invoke-virtual {v14, v11}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setMcc(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1255
    invoke-virtual {v14, v9}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setMnc(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1256
    iget-object v12, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v12}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v12

    if-eqz v12, :cond_1df

    if-nez v5, :cond_1df

    .line 1258
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isSatellitePlmn(Ljava/lang/String;)Z

    move-result v5

    .line 1257
    invoke-virtual {v14, v5}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setOnlyNonTerrestrialNetwork(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    :cond_1df
    if-ltz v6, :cond_1f6

    .line 1264
    iget-object v5, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {v5}, Lcom/android/internal/telephony/uicc/UiccController;->getCardIdForDefaultEuicc()I

    move-result v5

    const/4 v9, -0x1

    if-eq v5, v9, :cond_1f6

    .line 1266
    invoke-virtual {v14, v6}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCardId(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1267
    iget-object v5, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {v5, v6}, Lcom/android/internal/telephony/uicc/UiccController;->convertToCardString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v14, v5}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCardString(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1270
    :cond_1f6
    iget-object v5, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v5}, Lcom/android/internal/telephony/flags/FeatureFlags;->supportPsimToEsimConversion()Z

    move-result v5

    if-eqz v5, :cond_205

    .line 1271
    invoke-virtual {v10}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getTransferStatus()I

    move-result v5

    invoke-virtual {v14, v5}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setTransferStatus(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1273
    :cond_205
    invoke-virtual {v10}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1275
    invoke-virtual {v14}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->build()Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v5

    .line 1276
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "updateEmbeddedSubscriptions: update subscription "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v0, v9}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1277
    iget-object v9, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v9, v5}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->updateSubscription(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V

    const/4 v5, 0x0

    goto/16 :goto_c5

    .line 1174
    :cond_230
    :goto_230
    const-string v4, "No profiles returned."

    invoke-direct {v0, v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    :cond_235
    move v4, v8

    const/4 v5, 0x0

    goto/16 :goto_49

    :cond_239
    if-eqz v4, :cond_280

    .line 1289
    iget-object v3, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda10;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda10;-><init>()V

    .line 1290
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda45;

    invoke-direct {v4, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda45;-><init>(Ljava/util/Set;)V

    .line 1291
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda46;

    invoke-direct {v3, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda46;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)V

    .line 1292
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 1298
    iget-object v2, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda47;

    invoke-direct {v3, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda47;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)V

    .line 1299
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v2

    if-eqz v2, :cond_285

    .line 1306
    const-string v2, "38fdf63c-3bd9-4fc2-ad33-a20246a32fa7"

    .line 1307
    invoke-static {v2}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v2

    const-string v3, "SubscriptionManagerService: Found Invalid portIndex in active subscriptions"

    .line 1306
    invoke-static {v2, v3}, Landroid/telephony/AnomalyReporter;->reportAnomaly(Ljava/util/UUID;Ljava/lang/String;)V

    goto :goto_285

    .line 1312
    :cond_280
    const-string v2, "The eSIM profiles update was not successful."

    invoke-direct {v0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    .line 1314
    :cond_285
    :goto_285
    const-string v2, "updateEmbeddedSubscriptions: Finished embedded subscription update."

    invoke-direct {v0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1316
    iget-object v0, v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda48;

    invoke-direct {v2, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda48;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 1136
    :cond_295
    :goto_295
    const-string v2, "updateEmbeddedSubscriptions: eUICC not enabled"

    invoke-direct {v0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    if-eqz v1, :cond_29f

    .line 1138
    invoke-interface/range {p1 .. p1}, Ljava/lang/Runnable;->run()V

    :cond_29f
    return-void
.end method

.method private static synthetic blacklist lambda$updateGroupDisabled$32(Landroid/telephony/SubscriptionInfo;Landroid/telephony/SubscriptionInfo;)Z
    .registers 3

    .line 4528
    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->isOpportunistic()Z

    move-result v0

    if-nez v0, :cond_16

    .line 4529
    invoke-virtual {p0}, Landroid/telephony/SubscriptionInfo;->getGroupUuid()Landroid/os/ParcelUuid;

    move-result-object p0

    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->getGroupUuid()Landroid/os/ParcelUuid;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method private synthetic blacklist lambda$updateSimState$31(IILjava/util/concurrent/Executor;Ljava/lang/Runnable;)V
    .registers 7

    .line 4465
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSimState:[I

    aput p2, v0, p1

    .line 4466
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSimState: slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4467
    invoke-static {p2}, Landroid/telephony/TelephonyManager;->simStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4466
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    packed-switch p2, :pswitch_data_3a

    :pswitch_27
    goto :goto_32

    .line 4480
    :pswitch_28
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateEmbeddedSubscriptions()V

    .line 4481
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateSubscription(I)V

    goto :goto_32

    .line 4476
    :pswitch_2f
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateSubscription(I)V

    :goto_32
    if-eqz p3, :cond_39

    if-eqz p4, :cond_39

    .line 4490
    invoke-interface {p3, p4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_39
    return-void

    :pswitch_data_3a
    .packed-switch 0x1
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_28
        :pswitch_28
        :pswitch_2f
        :pswitch_2f
        :pswitch_27
        :pswitch_2f
    .end packed-switch
.end method

.method private synthetic blacklist lambda$updateSimStateForInactivePort$30(ILjava/lang/String;)V
    .registers 7

    .line 4414
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSimStateForInactivePort: slotIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", iccId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4415
    invoke-static {p2}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4414
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 4416
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 4419
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    .line 4420
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    .line 4419
    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setUiccApplicationsEnabled(IZ)V

    .line 4421
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateSubscription(I)V

    .line 4423
    :cond_45
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_b9

    .line 4426
    iget-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 4427
    invoke-static {p2}, Lcom/android/internal/telephony/uicc/IccUtils;->stripTrailingFs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternalByIccId(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p1

    if-eqz p1, :cond_70

    .line 4430
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result p1

    .line 4431
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSimStateForInactivePort: Found existing subscription. subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    goto :goto_aa

    .line 4436
    :cond_70
    invoke-static {p2}, Lcom/android/internal/telephony/uicc/IccUtils;->stripTrailingFs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->insertSubscriptionInfo(Ljava/lang/String;ILjava/lang/String;I)I

    move-result p1

    .line 4439
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 4440
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const v3, 0x104032f

    invoke-virtual {v1, v3, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 4439
    invoke-virtual {v0, p1, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setDisplayName(ILjava/lang/String;)V

    .line 4441
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSimStateForInactivePort: Insert a new subscription for inactive SIM. subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 4444
    :goto_aa
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-eqz v0, :cond_b9

    .line 4445
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPortIndex(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p1, p0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setPortIndex(II)V

    :cond_b9
    return-void
.end method

.method private static synthetic blacklist lambda$updateSubscription$10(Ljava/util/List;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 3

    .line 1450
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getIccId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    .line 1451
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isEmbedded()Z

    move-result p0

    if-nez p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private synthetic blacklist lambda$updateSubscription$11(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 4

    .line 1453
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result p1

    .line 1454
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSubscription: Re-enable Uicc application on sub "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1455
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setUiccApplicationsEnabled(IZ)V

    .line 1458
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setPortIndex(II)V

    return-void
.end method

.method private static synthetic blacklist lambda$updateSubscription$12(ILjava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 4

    .line 1503
    invoke-virtual {p2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSimSlotIndex()I

    move-result v0

    if-ne v0, p0, :cond_12

    .line 1504
    invoke-virtual {p2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getIccId()Ljava/lang/String;

    move-result-object p0

    .line 1503
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private synthetic blacklist lambda$updateSubscriptionByCarrierConfig$13(ILjava/lang/String;Landroid/os/PersistableBundle;Ljava/lang/Runnable;)V
    .registers 5

    .line 1737
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateSubscriptionByCarrierConfigInternal(ILjava/lang/String;Landroid/os/PersistableBundle;)V

    .line 1738
    invoke-interface {p4}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4774
    const-string p0, "SMSVC"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4783
    const-string p0, "SMSVC"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist logl(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4792
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 4793
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist remapRafIfApplicable()V
    .registers 8

    .line 3185
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsValue(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    return-void

    .line 3187
    :cond_11
    invoke-static {}, Lcom/android/internal/telephony/ProxyController;->getInstance()Lcom/android/internal/telephony/ProxyController;

    move-result-object v0

    .line 3188
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v1

    new-array v2, v1, [Landroid/telephony/RadioAccessFamily;

    const/4 v3, 0x0

    :goto_1e
    if-ge v3, v1, :cond_4e

    .line 3191
    iget-object v4, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    .line 3190
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, -0x1

    .line 3191
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 3190
    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 3191
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v5

    if-ne v4, v5, :cond_40

    .line 3192
    invoke-virtual {v0}, Lcom/android/internal/telephony/ProxyController;->getMaxRafSupported()I

    move-result v4

    goto :goto_44

    :cond_40
    invoke-virtual {v0}, Lcom/android/internal/telephony/ProxyController;->getMinRafSupported()I

    move-result v4

    .line 3193
    :goto_44
    new-instance v5, Landroid/telephony/RadioAccessFamily;

    invoke-direct {v5, v3, v4}, Landroid/telephony/RadioAccessFamily;-><init>(II)V

    aput-object v5, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1e

    .line 3195
    :cond_4e
    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/ProxyController;->setRadioCapability([Landroid/telephony/RadioAccessFamily;)Z

    return-void
.end method

.method private blacklist slotMappingToString()Ljava/lang/String;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 4678
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda5;-><init>()V

    .line 4679
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string v1, ", "

    .line 4680
    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private blacklist startEsimBootstrapTimer()V
    .registers 8

    .line 1656
    sget-object v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->bootstrapProvisioningTimer:Landroid/os/CountDownTimer;

    if-nez v0, :cond_1c

    .line 1657
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$6;

    const-wide/32 v3, 0x124f80

    const-wide/32 v5, 0x124f80

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$6;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;JJ)V

    .line 1672
    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->bootstrapProvisioningTimer:Landroid/os/CountDownTimer;

    .line 1673
    const-string v0, "bootstrapProvisioningTimer timer started."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    :cond_1c
    return-void
.end method

.method private blacklist updateDefaultSubId()V
    .registers 5

    .line 3036
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->isVoiceCapable()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 3039
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultVoiceSubId()I

    move-result v0

    goto :goto_11

    .line 3041
    :cond_d
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v0

    .line 3045
    :goto_11
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->containsValue(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3e

    const/4 v0, 0x1

    .line 3046
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveSubIdList(Z)[I

    move-result-object v0

    .line 3047
    array-length v1, v0

    if-lez v1, :cond_3d

    const/4 v1, 0x0

    .line 3048
    aget v0, v0, v1

    .line 3049
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateDefaultSubId: First available active sub = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    goto :goto_3e

    :cond_3d
    const/4 v0, -0x1

    .line 3055
    :cond_3e
    :goto_3e
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mDefaultSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result v1

    if-eq v1, v0, :cond_8f

    .line 3056
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneId(I)I

    move-result v1

    .line 3057
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateDefaultSubId: Default sub id updated from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mDefaultSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", phoneId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 3059
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mDefaultSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->set(I)Z

    .line 3061
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.telephony.action.DEFAULT_SUBSCRIPTION_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v3, 0x20000000

    .line 3062
    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3063
    invoke-static {v2, v1, v0}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;II)V

    .line 3064
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    sget-object v0, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v2, v0}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    :cond_8f
    return-void
.end method

.method private blacklist updateEmbeddedSubscriptions()V
    .registers 7

    .line 1328
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccSlots()[Lcom/android/internal/telephony/uicc/UiccSlot;

    move-result-object v0

    if-eqz v0, :cond_43

    .line 1330
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1331
    array-length v2, v0

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v2, :cond_39

    aget-object v4, v0, v3

    if-eqz v4, :cond_36

    .line 1332
    invoke-virtual {v4}, Lcom/android/internal/telephony/uicc/UiccSlot;->isEuicc()Z

    move-result v5

    if-eqz v5, :cond_36

    invoke-virtual {v4}, Lcom/android/internal/telephony/uicc/UiccSlot;->getUiccCard()Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v5

    if-eqz v5, :cond_36

    .line 1333
    iget-object v5, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    .line 1334
    invoke-virtual {v4}, Lcom/android/internal/telephony/uicc/UiccSlot;->getUiccCard()Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/internal/telephony/uicc/UiccCard;->getCardId()Ljava/lang/String;

    move-result-object v4

    .line 1333
    invoke-virtual {v5, v4}, Lcom/android/internal/telephony/uicc/UiccController;->convertToPublicCardId(Ljava/lang/String;)I

    move-result v4

    .line 1335
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_36
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    .line 1338
    :cond_39
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_43

    const/4 v0, 0x0

    .line 1339
    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateEmbeddedSubscriptions(Ljava/util/List;Ljava/lang/Runnable;)V

    :cond_43
    return-void
.end method

.method private blacklist updateSubscriptionByCarrierConfigInternal(ILjava/lang/String;Landroid/os/PersistableBundle;)V
    .registers 10
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/os/PersistableBundle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1744
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSubscriptionByCarrierConfig: phoneId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", configPackageName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1746
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v0

    if-eqz v0, :cond_1bf

    .line 1747
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1bf

    if-nez p3, :cond_2c

    goto/16 :goto_1bf

    .line 1754
    :cond_2c
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e

    .line 1755
    const-string p1, "updateSubscriptionByCarrierConfig: No subscription is active for phone being updated."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    return-void

    .line 1760
    :cond_3e
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 1762
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 1763
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v0

    if-nez v0, :cond_6b

    .line 1765
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "updateSubscriptionByCarrierConfig: Couldn\'t retrieve subscription info for current subscription. subId="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    return-void

    .line 1774
    :cond_6b
    const-string v1, "carrier_certificate_string_array"

    invoke-virtual {p3, v1}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1776
    invoke-static {v1}, Landroid/telephony/UiccAccessRule;->decodeRulesFromCarrierConfig([Ljava/lang/String;)[Landroid/telephony/UiccAccessRule;

    move-result-object v1

    if-eqz v1, :cond_7c

    .line 1779
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v2, p1, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setCarrierConfigAccessRules(I[Landroid/telephony/UiccAccessRule;)V

    .line 1783
    :cond_7c
    const-string v1, "is_opportunistic_subscription_bool"

    .line 1785
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isOpportunistic()Z

    move-result v2

    .line 1783
    invoke-virtual {p3, v1, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 1786
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v2, p1, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setOpportunistic(IZ)V

    .line 1788
    const-string v1, "subscription_group_uuid_string"

    const-string v2, ""

    invoke-virtual {p3, v1, v2}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1790
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object v3

    .line 1791
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_112

    .line 1794
    :try_start_9d
    invoke-static {v1}, Landroid/os/ParcelUuid;->fromString(Ljava/lang/String;)Landroid/os/ParcelUuid;

    move-result-object v4

    .line 1795
    const-string v5, "00000000-0000-0000-0000-000000000000"

    invoke-virtual {v1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_af

    .line 1797
    iget-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p2, p1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setGroupUuid(ILjava/lang/String;)V

    goto :goto_f0

    .line 1798
    :cond_af
    invoke-direct {p0, v4, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->canPackageManageGroup(Landroid/os/ParcelUuid;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d4

    .line 1799
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v2, p1, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setGroupUuid(ILjava/lang/String;)V

    .line 1800
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v2, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setGroupOwner(ILjava/lang/String;)V

    .line 1801
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateSubscriptionByCarrierConfig: Group added for sub "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    goto :goto_f0

    .line 1803
    :cond_d4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateSubscriptionByCarrierConfig: configPackageName "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " doesn\'t own groupUuid "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    .line 1807
    :goto_f0
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_112

    .line 1808
    invoke-static {}, Lcom/android/internal/telephony/MultiSimSettingController;->getInstance()Lcom/android/internal/telephony/MultiSimSettingController;

    move-result-object p2

    .line 1809
    invoke-virtual {p2, v4}, Lcom/android/internal/telephony/MultiSimSettingController;->notifySubscriptionGroupChanged(Landroid/os/ParcelUuid;)V
    :try_end_fd
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9d .. :try_end_fd} :catch_fe

    goto :goto_112

    .line 1812
    :catch_fe
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateSubscriptionByCarrierConfig: Invalid Group UUID="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    .line 1817
    :cond_112
    :goto_112
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateGroupDisabled()V

    .line 1819
    const-string p2, "cellular_usage_setting_int"

    const/4 v1, -0x1

    invoke-virtual {p3, p2, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    .line 1824
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getUsageSetting()I

    move-result v1

    .line 1823
    invoke-virtual {p0, v1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->calculateUsageSetting(II)I

    move-result v1

    .line 1826
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getUsageSetting()I

    move-result v2

    if-eq v1, v2, :cond_163

    .line 1827
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v2, p1, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setUsageSetting(II)V

    .line 1828
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateSubscriptionByCarrierConfig: UsageSetting changed, oldSetting="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1830
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getUsageSetting()I

    move-result v3

    .line 1829
    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->usageSettingToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " preferredSetting="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1831
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->usageSettingToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " newSetting="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1833
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->usageSettingToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1828
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1836
    :cond_163
    iget-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p2}, Lcom/android/internal/telephony/flags/FeatureFlags;->dataOnlyCellularService()Z

    move-result p2

    if-eqz p2, :cond_1be

    .line 1837
    const-string p2, "cellular_service_capabilities_int_array"

    .line 1838
    invoke-virtual {p3, p2}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p2

    const/4 p3, 0x0

    if-nez p2, :cond_176

    move v3, p3

    goto :goto_18d

    .line 1846
    :cond_176
    array-length v1, p2

    move v2, p3

    move v3, v2

    :goto_179
    const/4 v4, 0x1

    if-ge v2, v1, :cond_18c

    aget v5, p2, v2

    if-lt v5, v4, :cond_18d

    const/4 v4, 0x3

    if-le v5, v4, :cond_184

    goto :goto_18d

    .line 1852
    :cond_184
    invoke-static {v5}, Landroid/telephony/SubscriptionManager;->serviceCapabilityToBitmask(I)I

    move-result v4

    or-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_179

    :cond_18c
    move p3, v4

    :cond_18d
    :goto_18d
    if-nez p3, :cond_193

    .line 1859
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getAllServiceCapabilityBitmasks()I

    move-result v3

    .line 1862
    :cond_193
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getServiceCapabilities()I

    move-result p2

    if-eq v3, p2, :cond_1be

    .line 1863
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "updateSubscriptionByCarrierConfig: serviceCapabilities updated from "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1864
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getServiceCapabilities()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " to "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1863
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1865
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p1, v3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setServiceCapabilities(II)V

    :cond_1be
    return-void

    .line 1748
    :cond_1bf
    :goto_1bf
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSubscriptionByCarrierConfig: Failed to update the subscription. phoneId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " configPackageName="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " config="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p3, :cond_1de

    .line 1750
    const-string p1, "null"

    goto :goto_1e6

    :cond_1de
    invoke-virtual {p3}, Ljava/lang/Object;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_1e6
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1748
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist updateUserIdToAvailableSubs()V
    .registers 5

    .line 2210
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getAvailableSubscriptionsInternalStream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda144;

    invoke-direct {v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda144;-><init>()V

    new-instance v2, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda57;

    invoke-direct {v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda57;-><init>()V

    .line 2214
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v3

    .line 2213
    invoke-static {v2, v3}, Ljava/util/stream/Collectors;->mapping(Ljava/util/function/Function;Ljava/util/stream/Collector;)Ljava/util/stream/Collector;

    move-result-object v2

    .line 2211
    invoke-static {v1, v2}, Ljava/util/stream/Collectors;->groupingBy(Ljava/util/function/Function;Ljava/util/stream/Collector;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUserIdToAvailableSubs:Ljava/util/Map;

    .line 2215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateUserIdToAvailableSubs: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUserIdToAvailableSubs:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public blacklist addSubInfo(Ljava/lang/String;Ljava/lang/String;II)I
    .registers 10
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 2286
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "addSubInfo"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2287
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addSubInfo: iccId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", slotIndex="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", displayName="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", type="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2289
    invoke-static {p4}, Landroid/telephony/SubscriptionManager;->subscriptionTypeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2290
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCallingPackage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2287
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 2292
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 2294
    invoke-static {p3}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_73

    if-ne p3, v1, :cond_5c

    goto :goto_73

    .line 2296
    :cond_5c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Invalid slotIndex "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2300
    :cond_73
    :goto_73
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 2302
    :try_start_77
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_88

    .line 2303
    const-string p1, "addSubInfo: null or empty iccId"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V
    :try_end_82
    .catchall {:try_start_77 .. :try_end_82} :catchall_86

    .line 2329
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v1

    :catchall_86
    move-exception p0

    goto :goto_f2

    .line 2307
    :cond_88
    :try_start_88
    invoke-static {p1}, Lcom/android/internal/telephony/uicc/IccUtils;->stripTrailingFs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2308
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 2309
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternalByIccId(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v0

    if-nez v0, :cond_e9

    .line 2314
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b8

    .line 2315
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Already a subscription on slot "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V
    :try_end_b4
    .catchall {:try_start_88 .. :try_end_b4} :catchall_86

    .line 2329
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v1

    .line 2319
    :cond_b8
    :try_start_b8
    invoke-direct {p0, p1, p3, p2, p4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->insertSubscriptionInfo(Ljava/lang/String;ILjava/lang/String;I)I

    move-result p1

    .line 2320
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateGroupDisabled()V

    .line 2321
    iget-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2322
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "addSubInfo: current mapping "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->slotMappingToString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V
    :try_end_e4
    .catchall {:try_start_b8 .. :try_end_e4} :catchall_86

    .line 2329
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return p0

    .line 2325
    :cond_e9
    :try_start_e9
    const-string p1, "Subscription record already existed."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V
    :try_end_ee
    .catchall {:try_start_e9 .. :try_end_ee} :catchall_86

    .line 2329
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v1

    :goto_f2
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2330
    throw p0
.end method

.method public blacklist addSubscriptionsIntoGroup([ILandroid/os/ParcelUuid;Ljava/lang/String;)V
    .registers 11
    .param p1    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/ParcelUuid;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.MODIFY_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .line 2876
    const-string v0, "subIdList"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2877
    array-length v0, p1

    if-eqz v0, :cond_96

    .line 2881
    const-string v0, "groupUuid"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2882
    invoke-virtual {p2}, Landroid/os/ParcelUuid;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2883
    const-string v1, "00000000-0000-0000-0000-000000000000"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8e

    .line 2888
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mAppOpsManager:Landroid/app/AppOpsManager;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    invoke-virtual {v1, v2, p3}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V

    .line 2892
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.MODIFY_PHONE_STATE"

    invoke-virtual {v1, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_41

    .line 2894
    invoke-direct {p0, p1, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->checkCarrierPrivilegeOnSubList([ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_39

    .line 2895
    invoke-direct {p0, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->canPackageManageGroup(Landroid/os/ParcelUuid;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_39

    goto :goto_41

    .line 2896
    :cond_39
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Requires MODIFY_PHONE_STATE or carrier privilege permissions on subscriptions and the group."

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2900
    :cond_41
    :goto_41
    const-string v1, "addSubscriptionsIntoGroup"

    invoke-direct {p0, p3, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 2902
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 2905
    :try_start_4a
    array-length v3, p1

    const/4 v4, 0x0

    :goto_4c
    if-ge v4, v3, :cond_5f

    aget v5, p1, v4

    .line 2906
    iget-object v6, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v6, v5, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setGroupUuid(ILjava/lang/String;)V

    .line 2907
    iget-object v6, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v6, v5, p3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setGroupOwner(ILjava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_4c

    :catchall_5d
    move-exception p0

    goto :goto_8a

    .line 2910
    :cond_5f
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateGroupDisabled()V

    .line 2911
    invoke-static {}, Lcom/android/internal/telephony/MultiSimSettingController;->getInstance()Lcom/android/internal/telephony/MultiSimSettingController;

    move-result-object p3

    invoke-virtual {p3, p2}, Lcom/android/internal/telephony/MultiSimSettingController;->notifySubscriptionGroupChanged(Landroid/os/ParcelUuid;)V

    .line 2912
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "addSubscriptionsIntoGroup: add subs "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " to the group."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V
    :try_end_86
    .catchall {:try_start_4a .. :try_end_86} :catchall_5d

    .line 2915
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_8a
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2916
    throw p0

    .line 2884
    :cond_8e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid groupUuid"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2878
    :cond_96
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid subId list"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected blacklist areAllSubscriptionsLoaded()Z
    .registers 6

    const/4 v0, 0x0

    move v1, v0

    .line 1383
    :goto_2
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v2

    if-ge v1, v2, :cond_be

    .line 1384
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccSlotForPhone(I)Lcom/android/internal/telephony/uicc/UiccSlot;

    move-result-object v2

    if-nez v2, :cond_2f

    .line 1387
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->onCheckIfSubscriptionLoaded(I)Z

    move-result v2

    if-eqz v2, :cond_1a

    goto/16 :goto_ba

    .line 1391
    :cond_1a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "areAllSubscriptionsLoaded: slot is null. phoneId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    return v0

    .line 1394
    :cond_2f
    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/UiccSlot;->isActive()Z

    move-result v3

    if-nez v3, :cond_4a

    .line 1395
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "areAllSubscriptionsLoaded: slot is inactive. phoneId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    return v0

    .line 1398
    :cond_4a
    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/UiccSlot;->isEuicc()Z

    move-result v3

    if-eqz v3, :cond_79

    iget-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {v3, v1}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccPort(I)Lcom/android/internal/telephony/uicc/UiccPort;

    move-result-object v3

    if-nez v3, :cond_79

    .line 1399
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Wait for port corresponding to phone "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " to be active, portIndex is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1400
    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/uicc/UiccSlot;->getPortIndexFromPhoneId(I)I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1399
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    return v0

    .line 1404
    :cond_79
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSimState:[I

    aget v2, v2, v1

    const/4 v3, 0x6

    if-ne v2, v3, :cond_9a

    .line 1406
    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v2

    .line 1407
    invoke-virtual {v2}, Lcom/android/internal/telephony/IccCard;->isEmptyProfile()Z

    move-result v2

    if-nez v2, :cond_9a

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->areUiccAppsEnabledOnCard(I)Z

    move-result v2

    if-eqz v2, :cond_9a

    .line 1408
    const-string v1, "areAllSubscriptionsLoaded: NOT_READY is not a final state."

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    return v0

    .line 1413
    :cond_9a
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSimState:[I

    aget v2, v2, v1

    if-nez v2, :cond_ba

    .line 1414
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "areAllSubscriptionsLoaded: SIM "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " state is still unknown."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    return v0

    :cond_ba
    :goto_ba
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    :cond_be
    const/4 p0, 0x1

    return p0
.end method

.method public blacklist areUiccAppsEnabledOnCard(I)Z
    .registers 3

    .line 1353
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->onGetIccId(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 1359
    :cond_8
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 1360
    invoke-static {p1}, Lcom/android/internal/telephony/uicc/IccUtils;->stripTrailingFs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternalByIccId(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    if-eqz p0, :cond_1b

    .line 1361
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->areUiccApplicationsEnabled()Z

    move-result p0

    if-eqz p0, :cond_1b

    const/4 v0, 0x1

    :cond_1b
    return v0
.end method

.method public blacklist calculateUsageSetting(II)I
    .registers 6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1692
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10700cf

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    if-eqz v0, :cond_48

    .line 1695
    array-length v1, v0
    :try_end_10
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_10} :catch_49

    const/4 v2, 0x1

    if-ge v1, v2, :cond_14

    goto :goto_48

    :cond_14
    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ltz p1, :cond_1a

    if-le p1, v2, :cond_20

    .line 1706
    :cond_1a
    const-string p1, "calculateUsageSetting: Updating usage setting for current subscription"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    move p1, v1

    :cond_20
    if-ltz p2, :cond_34

    if-le p2, v2, :cond_25

    goto :goto_34

    :cond_25
    if-nez p2, :cond_28

    return p2

    .line 1723
    :cond_28
    array-length p0, v0

    :goto_29
    if-ge v1, p0, :cond_33

    aget v2, v0, v1

    if-ne p2, v2, :cond_30

    return p2

    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_29

    :cond_33
    return p1

    .line 1713
    :cond_34
    :goto_34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "calculateUsageSetting: Invalid usage setting!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    :cond_48
    :goto_48
    return p1

    .line 1698
    :catch_49
    const-string p2, "calculateUsageSetting: Failed to load usage setting resources!"

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    return p1
.end method

.method public blacklist canDisablePhysicalSubscription()Z
    .registers 3
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.READ_PRIVILEGED_PHONE_STATE"
    .end annotation

    .line 3604
    const-string v0, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "canDisablePhysicalSubscription"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 3607
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3610
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 3612
    :try_start_16
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object p0

    if-eqz p0, :cond_26

    .line 3613
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->canDisablePhysicalSubscription()Z

    move-result p0
    :try_end_20
    .catchall {:try_start_16 .. :try_end_20} :catchall_24

    if-eqz p0, :cond_26

    const/4 p0, 0x1

    goto :goto_27

    :catchall_24
    move-exception p0

    goto :goto_2b

    :cond_26
    const/4 p0, 0x0

    .line 3615
    :goto_27
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :goto_2b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3616
    throw p0
.end method

.method public blacklist createSubscriptionGroup([ILjava/lang/String;)Landroid/os/ParcelUuid;
    .registers 11
    .param p1    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.MODIFY_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .line 2618
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mAppOpsManager:Landroid/app/AppOpsManager;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1, p2}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V

    .line 2620
    const-string v0, "createSubscriptionGroup"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2621
    array-length v1, p1

    if-eqz v1, :cond_65

    .line 2627
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.MODIFY_PHONE_STATE"

    invoke-virtual {v1, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_2a

    .line 2628
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->checkCarrierPrivilegeOnSubList([ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_22

    goto :goto_2a

    .line 2630
    :cond_22
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "CreateSubscriptionGroup needs MODIFY_PHONE_STATE or carrier privilege permission on all specified subscriptions"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2634
    :cond_2a
    :goto_2a
    invoke-direct {p0, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 2636
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2640
    :try_start_31
    new-instance v2, Landroid/os/ParcelUuid;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/ParcelUuid;-><init>(Ljava/util/UUID;)V

    .line 2641
    invoke-virtual {v2}, Landroid/os/ParcelUuid;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2643
    array-length v4, p1

    const/4 v5, 0x0

    :goto_40
    if-ge v5, v4, :cond_53

    aget v6, p1, v5

    .line 2644
    iget-object v7, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v7, v6, v3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setGroupUuid(ILjava/lang/String;)V

    .line 2645
    iget-object v7, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v7, v6, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setGroupOwner(ILjava/lang/String;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_40

    :catchall_51
    move-exception p0

    goto :goto_61

    .line 2647
    :cond_53
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateGroupDisabled()V

    .line 2649
    invoke-static {}, Lcom/android/internal/telephony/MultiSimSettingController;->getInstance()Lcom/android/internal/telephony/MultiSimSettingController;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/MultiSimSettingController;->notifySubscriptionGroupChanged(Landroid/os/ParcelUuid;)V
    :try_end_5d
    .catchall {:try_start_31 .. :try_end_5d} :catchall_51

    .line 2652
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v2

    :goto_61
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2653
    throw p0

    .line 2622
    :cond_65
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid subIdList "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public whitelist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 12
    .param p1    # Ljava/io/FileDescriptor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4805
    const-string v0, "]"

    const-string v1, ", "

    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    const-string v3, "android.permission.DUMP"

    const-string v4, "Requires android.Manifest.permission.DUMP"

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 4807
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 4809
    :try_start_11
    new-instance v4, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    const-string v5, "  "

    invoke-direct {v4, p2, v5}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 4810
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-class v5, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4811
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Active modem count="

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v5}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v5

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4812
    const-string p2, "Logical SIM slot sub id mapping:"

    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4813
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4814
    iget-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    new-instance v5, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda8;

    invoke-direct {v5, v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda8;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-virtual {p2, v5}, Ljava/util/concurrent/ConcurrentHashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 4816
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4817
    const-string p2, "ICCID:"

    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4818
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    const/4 p2, 0x0

    move v5, p2

    .line 4819
    :goto_6b
    iget-object v6, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v6}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v6

    if-ge v5, v6, :cond_9d

    .line 4820
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "slot "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ": "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getIccId(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_6b

    :catchall_9a
    move-exception p0

    goto/16 :goto_2ec

    .line 4822
    :cond_9d
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4823
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->println()V

    .line 4824
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "defaultSubId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSubId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4825
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "defaultVoiceSubId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultVoiceSubId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4826
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "defaultDataSubId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4827
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "activeDataSubId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveDataSubscriptionId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4828
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "defaultSmsSubId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSmsSubId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4829
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "areAllSubscriptionsLoaded="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->areAllSubscriptionsLoaded()Z

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4830
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mUserIdToAvailableSubs="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUserIdToAvailableSubs:Ljava/util/Map;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4831
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->println()V

    .line 4832
    :goto_14c
    iget-object v5, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSimState:[I

    array-length v5, v5

    if-ge p2, v5, :cond_178

    .line 4833
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mSimState["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "]="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSimState:[I

    aget v6, v6, p2

    .line 4834
    invoke-static {v6}, Landroid/telephony/TelephonyManager;->simStateToString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 4833
    invoke-virtual {v4, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_14c

    .line 4837
    :cond_178
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->println()V

    .line 4838
    const-string p2, "Active subscriptions:"

    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4839
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4840
    iget-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v5, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda2;

    invoke-direct {v5}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda2;-><init>()V

    .line 4841
    invoke-interface {p2, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v5, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda9;

    invoke-direct {v5, v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda9;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-interface {p2, v5}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 4842
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4844
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->println()V

    .line 4845
    const-string p2, "All subscriptions:"

    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4846
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4847
    iget-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object p2

    new-instance v5, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda9;

    invoke-direct {v5, v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda9;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-interface {p2, v5}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 4848
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4849
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->println()V

    .line 4851
    const-string p2, "Embedded subscriptions: ["

    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 4852
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v5}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda10;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda10;-><init>()V

    .line 4853
    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda11;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda11;-><init>()V

    .line 4854
    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v5

    .line 4855
    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 4852
    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4857
    const-string p2, "Opportunistic subscriptions: ["

    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 4858
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v5}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda12;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda12;-><init>()V

    .line 4859
    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda13;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda13;-><init>()V

    .line 4860
    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v5

    .line 4861
    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 4858
    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4863
    const-string p2, "getAvailableSubscriptionInfoList: ["

    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 4864
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 4865
    invoke-virtual {v5}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getFeatureId()Ljava/lang/String;

    move-result-object v6

    .line 4864
    invoke-virtual {p0, v5, v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getAvailableSubscriptionInfoList(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    .line 4865
    invoke-interface {v5}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda14;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda14;-><init>()V

    .line 4866
    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v5

    .line 4867
    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 4864
    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4869
    const-string p2, "getSelectableSubscriptionInfoList: ["

    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 4870
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v5}, Landroid/telephony/SubscriptionManager;->getSelectableSubscriptionInfoList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda15;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda15;-><init>()V

    .line 4871
    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v5

    .line 4872
    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 4870
    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4874
    iget-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mEuiccManager:Landroid/telephony/euicc/EuiccManager;

    if-eqz p2, :cond_2ca

    .line 4875
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Euicc enabled="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mEuiccManager:Landroid/telephony/euicc/EuiccManager;

    invoke-virtual {v0}, Landroid/telephony/euicc/EuiccManager;->isEnabled()Z

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4877
    :cond_2ca
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->println()V

    .line 4878
    const-string p2, "Local log:"

    invoke-virtual {v4, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4879
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4880
    iget-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p2, p1, v4, p3}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 4881
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4882
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 4883
    invoke-virtual {v4}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->println()V

    .line 4884
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p1, v4, p3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    :try_end_2e8
    .catchall {:try_start_11 .. :try_end_2e8} :catchall_9a

    .line 4886
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_2ec
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4887
    throw p0
.end method

.method public blacklist getAccessibleSubscriptionInfoList(Ljava/lang/String;)Ljava/util/List;
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;"
        }
    .end annotation

    .line 2244
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mEuiccManager:Landroid/telephony/euicc/EuiccManager;

    if-eqz v0, :cond_51

    invoke-virtual {v0}, Landroid/telephony/euicc/EuiccManager;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_51

    .line 2249
    :cond_b
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mAppOpsManager:Landroid/app/AppOpsManager;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V

    .line 2250
    sget-object v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->BINDER_WRAPPER:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoStreamAsUser(Landroid/os/UserHandle;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda3;-><init>()V

    .line 2251
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda44;

    invoke-direct {v1, p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda44;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;)V

    .line 2252
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda25;

    invoke-direct {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda25;-><init>()V

    .line 2254
    invoke-static {p1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p1

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda26;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda26;-><init>()V

    .line 2255
    invoke-interface {p1, v0}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p1

    .line 2254
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 2256
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0

    :cond_51
    :goto_51
    const/4 p0, 0x0

    return-object p0
.end method

.method public blacklist getActiveDataSubscriptionId()I
    .registers 5

    .line 3572
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 3574
    :try_start_4
    invoke-static {}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getInstance()Lcom/android/internal/telephony/data/PhoneSwitcher;

    move-result-object v2

    if-eqz v2, :cond_1a

    .line 3576
    invoke-virtual {v2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getActiveDataSubId()I

    move-result v2

    .line 3577
    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->isUsableSubscriptionId(I)Z

    move-result v3
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_18

    if-eqz v3, :cond_1a

    .line 3585
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v2

    :catchall_18
    move-exception p0

    goto :goto_22

    .line 3583
    :cond_1a
    :try_start_1a
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result p0
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_18

    .line 3585
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :goto_22
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3586
    throw p0
.end method

.method public blacklist getActiveSubIdList(Z)[I
    .registers 4
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.READ_PRIVILEGED_PHONE_STATE"
    .end annotation

    .line 3333
    const-string v0, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "getActiveSubIdList"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 3335
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3338
    sget-object v0, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveSubIdListAsUser(ZLandroid/os/UserHandle;)[I

    move-result-object p0

    return-object p0
.end method

.method public blacklist getActiveSubInfoCount(Ljava/lang/String;Ljava/lang/String;Z)I
    .registers 10
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.READ_PHONE_STATE",
            "android.permission.READ_PRIVILEGED_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .line 2124
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 2125
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    const-string v5, "getAllSubInfoList"

    move-object v3, p1

    move-object v4, p2

    .line 2124
    invoke-static/range {v0 .. v5}, Lcom/android/internal/telephony/TelephonyPermissions;->checkReadPhoneStateOnAnyActiveSub(Landroid/content/Context;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_30

    if-eqz p3, :cond_19

    .line 2131
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissionAccessAllUserProfiles()V

    .line 2134
    :cond_19
    const-string p2, "getActiveSubInfoCount"

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p3, :cond_23

    .line 2137
    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    goto :goto_29

    :cond_23
    sget-object p1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->BINDER_WRAPPER:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;

    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    :goto_29
    const/4 p2, 0x0

    .line 2136
    invoke-direct {p0, p2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveSubIdListAsUser(ZLandroid/os/UserHandle;)[I

    move-result-object p0

    array-length p0, p0

    return p0

    .line 2127
    :cond_30
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Need READ_PHONE_STATE, READ_PRIVILEGED_PHONE_STATE, or carrier privilege"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist getActiveSubInfoCountMax()I
    .registers 1

    .line 2154
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result p0

    return p0
.end method

.method public blacklist getActiveSubscriptionInfo(ILjava/lang/String;Ljava/lang/String;)Landroid/telephony/SubscriptionInfo;
    .registers 6
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.READ_PHONE_STATE",
            "android.permission.READ_PRIVILEGED_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .line 1951
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    const-string v1, "getActiveSubscriptionInfo"

    invoke-static {v0, p1, p2, p3, v1}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadPhoneState(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 1957
    invoke-direct {p0, p2, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 1959
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 1960
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p1

    if-eqz p1, :cond_24

    .line 1961
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isActive()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 1962
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->toSubscriptionInfo()Landroid/telephony/SubscriptionInfo;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->conditionallyRemoveIdentifiers(Landroid/telephony/SubscriptionInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/telephony/SubscriptionInfo;

    move-result-object p0

    return-object p0

    :cond_24
    const/4 p0, 0x0

    return-object p0

    .line 1953
    :cond_26
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Need READ_PHONE_STATE, READ_PRIVILEGED_PHONE_STATE, or carrier privilege"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist getActiveSubscriptionInfoForIccId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/telephony/SubscriptionInfo;
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.READ_PRIVILEGED_PHONE_STATE"
    .end annotation

    .line 1984
    const-string p3, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p3

    const-string v0, "getActiveSubscriptionInfoForIccId"

    invoke-direct {p0, v0, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1987
    invoke-direct {p0, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 1989
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p2

    .line 1991
    :try_start_12
    invoke-static {p1}, Lcom/android/internal/telephony/uicc/IccUtils;->stripTrailingFs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1992
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 1993
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternalByIccId(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    if-eqz p0, :cond_2b

    .line 1995
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isActive()Z

    move-result p1

    if-eqz p1, :cond_2b

    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->toSubscriptionInfo()Landroid/telephony/SubscriptionInfo;

    move-result-object p0
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_29

    goto :goto_2c

    :catchall_29
    move-exception p0

    goto :goto_30

    :cond_2b
    const/4 p0, 0x0

    .line 1998
    :goto_2c
    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :goto_30
    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1999
    throw p0
.end method

.method public blacklist getActiveSubscriptionInfoForSimSlotIndex(ILjava/lang/String;Ljava/lang/String;)Landroid/telephony/SubscriptionInfo;
    .registers 7
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.READ_PHONE_STATE",
            "android.permission.READ_PRIVILEGED_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .line 2022
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, -0x1

    .line 2023
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 2022
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2025
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    const-string v2, "getActiveSubscriptionInfoForSimSlotIndex"

    invoke-static {v1, v0, p2, p3, v2}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadPhoneState(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_58

    .line 2033
    invoke-direct {p0, p2, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 2036
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v1

    if-eqz v1, :cond_41

    .line 2040
    iget-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 2041
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p1

    if-eqz p1, :cond_3f

    .line 2042
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isActive()Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 2043
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->toSubscriptionInfo()Landroid/telephony/SubscriptionInfo;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->conditionallyRemoveIdentifiers(Landroid/telephony/SubscriptionInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/telephony/SubscriptionInfo;

    move-result-object p0

    return-object p0

    :cond_3f
    const/4 p0, 0x0

    return-object p0

    .line 2037
    :cond_41
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid slot index "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2028
    :cond_58
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Need READ_PHONE_STATE, READ_PRIVILEGED_PHONE_STATE, or carrier privilege"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist getActiveSubscriptionInfoList(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/List;
    .registers 10
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.READ_PHONE_STATE",
            "android.permission.READ_PRIVILEGED_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;"
        }
    .end annotation

    .line 2075
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 2076
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    const-string v5, "getActiveSubscriptionInfoList"

    move-object v3, p1

    move-object v4, p2

    .line 2075
    invoke-static/range {v0 .. v5}, Lcom/android/internal/telephony/TelephonyPermissions;->checkReadPhoneStateOnAnyActiveSub(Landroid/content/Context;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 2081
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "getActiveSubscriptionInfoList: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " does not have enough permission. Returning empty list here."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    .line 2083
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 2086
    :cond_32
    const-string v0, "getActiveSubscriptionInfoList"

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p3, :cond_3c

    .line 2089
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissionAccessAllUserProfiles()V

    :cond_3c
    if-eqz p3, :cond_41

    .line 2092
    sget-object p3, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    goto :goto_47

    :cond_41
    sget-object p3, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->BINDER_WRAPPER:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;

    invoke-virtual {p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object p3

    .line 2091
    :goto_47
    invoke-direct {p0, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoStreamAsUser(Landroid/os/UserHandle;)Ljava/util/stream/Stream;

    move-result-object p3

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda2;-><init>()V

    .line 2093
    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p3

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda40;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda40;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;Ljava/lang/String;)V

    .line 2097
    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda25;

    invoke-direct {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda25;-><init>()V

    .line 2099
    invoke-static {p1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p1

    new-instance p2, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda26;

    invoke-direct {p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda26;-><init>()V

    .line 2100
    invoke-interface {p1, p2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p1

    .line 2099
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 2101
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public blacklist getAllSubInfoList(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.READ_PHONE_STATE",
            "android.permission.READ_PRIVILEGED_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;"
        }
    .end annotation

    .line 1906
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 1907
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    const-string v5, "getAllSubInfoList"

    move-object v3, p1

    move-object v4, p2

    .line 1906
    invoke-static/range {v0 .. v5}, Lcom/android/internal/telephony/TelephonyPermissions;->checkReadPhoneStateOnAnyActiveSub(Landroid/content/Context;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_56

    .line 1913
    const-string v0, "getAllSubInfoList"

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 1915
    sget-object v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->BINDER_WRAPPER:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoStreamAsUser(Landroid/os/UserHandle;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda29;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;Ljava/lang/String;)V

    .line 1918
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda30;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;Ljava/lang/String;)V

    .line 1924
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda25;

    invoke-direct {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda25;-><init>()V

    .line 1926
    invoke-static {p1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p1

    new-instance p2, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda26;

    invoke-direct {p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda26;-><init>()V

    .line 1927
    invoke-interface {p1, p2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p1

    .line 1926
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1928
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0

    .line 1909
    :cond_56
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Need READ_PHONE_STATE, READ_PRIVILEGED_PHONE_STATE, or carrier privilege"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist getAvailableSubscriptionInfoList(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;"
        }
    .end annotation

    .line 2175
    const-string p2, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    const-string v0, "getAvailableSubscriptionInfoList"

    invoke-direct {p0, v0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2178
    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 2180
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getAvailableSubscriptionsInternalStream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda112;

    invoke-direct {p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda112;-><init>()V

    .line 2181
    invoke-static {p1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p1

    new-instance p2, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda57;

    invoke-direct {p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda57;-><init>()V

    .line 2182
    invoke-interface {p1, p2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p1

    .line 2181
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda3;-><init>()V

    .line 2183
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 2184
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public blacklist getDefaultDataSubId()I
    .registers 1

    .line 3143
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mDefaultDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result p0

    return p0
.end method

.method public blacklist getDefaultSmsSubId()I
    .registers 2

    .line 3262
    sget-object v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->BINDER_WRAPPER:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSmsSubIdAsUser(I)I

    move-result p0

    return p0
.end method

.method public blacklist getDefaultSmsSubIdAsUser(I)I
    .registers 3

    .line 3275
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mDefaultSmsSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultAsUser(II)I

    move-result p0

    return p0
.end method

.method public blacklist getDefaultSubId()I
    .registers 2

    .line 3074
    sget-object v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->BINDER_WRAPPER:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSubIdAsUser(I)I

    move-result p0

    return p0
.end method

.method public blacklist getDefaultSubIdAsUser(I)I
    .registers 4

    .line 3083
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getDefaultVoiceSubIdAsUser"

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3086
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mDefaultSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultAsUser(II)I

    move-result p0

    return p0
.end method

.method public blacklist getDefaultVoiceSubId()I
    .registers 2

    .line 3204
    sget-object v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->BINDER_WRAPPER:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$BinderWrapper;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultVoiceSubIdAsUser(I)I

    move-result p0

    return p0
.end method

.method public blacklist getDefaultVoiceSubIdAsUser(I)I
    .registers 3

    .line 3213
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mDefaultVoiceSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultAsUser(II)I

    move-result p0

    return p0
.end method

.method public blacklist getEnabledSubscriptionId(I)I
    .registers 5
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.READ_PRIVILEGED_PHONE_STATE"
    .end annotation

    .line 3502
    const-string v0, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "getEnabledSubscriptionId"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 3505
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 3509
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3511
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 3513
    :try_start_1c
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v2, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda0;-><init>(I)V

    .line 3514
    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda1;-><init>()V

    .line 3515
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    .line 3516
    invoke-interface {p0}, Ljava/util/stream/IntStream;->findFirst()Ljava/util/OptionalInt;

    move-result-object p0

    const/4 p1, -0x1

    .line 3517
    invoke-virtual {p0, p1}, Ljava/util/OptionalInt;->orElse(I)I

    move-result p0
    :try_end_41
    .catchall {:try_start_1c .. :try_end_41} :catchall_45

    .line 3519
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_45
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3520
    throw p0

    .line 3506
    :cond_4a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid slot index "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected blacklist getIccId(I)Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1373
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccPort(I)Lcom/android/internal/telephony/uicc/UiccPort;

    move-result-object p0

    if-nez p0, :cond_b

    .line 1374
    const-string p0, ""

    goto :goto_17

    .line 1375
    :cond_b
    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/UiccPort;->getIccId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/uicc/IccUtils;->stripTrailingFs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1374
    invoke-static {p0}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_17
    return-object p0
.end method

.method public blacklist getOpportunisticSubscriptions(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.READ_PHONE_STATE",
            "android.permission.READ_PRIVILEGED_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;"
        }
    .end annotation

    .line 2751
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 2752
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    const-string v5, "getOpportunisticSubscriptions"

    move-object v3, p1

    move-object v4, p2

    .line 2751
    invoke-static/range {v0 .. v5}, Lcom/android/internal/telephony/TelephonyPermissions;->checkReadPhoneStateOnAnyActiveSub(Landroid/content/Context;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 2757
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getOpportunisticSubscriptions: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " does not have enough permission. Returning empty list here."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    .line 2759
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 2762
    :cond_32
    const-string v0, "getOpportunisticSubscriptions"

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 2764
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda23;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;Ljava/lang/String;)V

    .line 2767
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda24;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;Ljava/lang/String;)V

    .line 2774
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda25;

    invoke-direct {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda25;-><init>()V

    .line 2776
    invoke-static {p1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p1

    new-instance p2, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda26;

    invoke-direct {p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda26;-><init>()V

    .line 2777
    invoke-interface {p1, p2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p1

    .line 2776
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 2778
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public blacklist getPhoneId(I)I
    .registers 4

    const v0, 0x7fffffff

    if-ne p1, v0, :cond_9

    .line 3120
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSubId()I

    move-result p1

    .line 3123
    :cond_9
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v1

    if-nez v1, :cond_11

    const/4 p0, -0x1

    return p0

    .line 3128
    :cond_11
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSlotIndex(I)I

    move-result p0

    .line 3129
    invoke-static {p0}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result p1

    if-eqz p1, :cond_1c

    return p0

    :cond_1c
    return v0
.end method

.method public blacklist getPhoneNumber(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.READ_PHONE_NUMBERS",
            "android.permission.READ_PRIVILEGED_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .line 3788
    iget-object p4, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 3789
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const-string v1, "android.permission.READ_PHONE_NUMBERS"

    const-string v2, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 3788
    const-string v2, "getPhoneNumber"

    invoke-static {p4, p1, v0, v2, v1}, Lcom/android/internal/telephony/TelephonyPermissions;->enforceAnyPermissionGrantedOrCarrierPrivileges(Landroid/content/Context;IILjava/lang/String;[Ljava/lang/String;)V

    .line 3792
    invoke-direct {p0, p3, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3794
    iget-object p4, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p4}, Lcom/android/internal/telephony/flags/FeatureFlags;->saferGetPhoneNumber()Z

    move-result p4

    const-string v0, ""

    if-eqz p4, :cond_3c

    .line 3795
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->checkPhoneNumberSource(I)V

    .line 3796
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->checkAndGetSubId(I)I

    move-result p1

    const/4 p3, -0x1

    if-ne p1, p3, :cond_2b

    return-object v0

    .line 3799
    :cond_2b
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p3

    .line 3801
    :try_start_2f
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneNumberFromSourceInternal(II)Ljava/lang/String;

    move-result-object p0
    :try_end_33
    .catchall {:try_start_2f .. :try_end_33} :catchall_37

    .line 3803
    invoke-static {p3, p4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_37
    move-exception p0

    invoke-static {p3, p4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3804
    throw p0

    .line 3806
    :cond_3c
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 3808
    :try_start_40
    iget-object p4, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 3809
    invoke-virtual {p4, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p4

    if-nez p4, :cond_6a

    .line 3812
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Invalid sub id "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", callingPackage="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V
    :try_end_64
    .catchall {:try_start_40 .. :try_end_64} :catchall_68

    .line 3832
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v0

    :catchall_68
    move-exception p0

    goto :goto_b8

    :cond_6a
    const/4 p3, 0x1

    if-eq p2, p3, :cond_9a

    const/4 p0, 0x2

    if-eq p2, p0, :cond_92

    const/4 p0, 0x3

    if-ne p2, p0, :cond_7b

    .line 3827
    :try_start_73
    invoke-virtual {p4}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getNumberFromIms()Ljava/lang/String;

    move-result-object p0
    :try_end_77
    .catchall {:try_start_73 .. :try_end_77} :catchall_68

    .line 3832
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    .line 3829
    :cond_7b
    :try_start_7b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid number source "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 3825
    :cond_92
    invoke-virtual {p4}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getNumberFromCarrier()Ljava/lang/String;

    move-result-object p0
    :try_end_96
    .catchall {:try_start_7b .. :try_end_96} :catchall_68

    .line 3832
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    .line 3818
    :cond_9a
    :try_start_9a
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSlotIndex(I)I

    move-result p0

    invoke-static {p0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p0

    if-eqz p0, :cond_b0

    .line 3820
    invoke-interface {p0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getLine1Number()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_ac
    .catchall {:try_start_9a .. :try_end_ac} :catchall_68

    .line 3832
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    .line 3822
    :cond_b0
    :try_start_b0
    invoke-virtual {p4}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getNumber()Ljava/lang/String;

    move-result-object p0
    :try_end_b4
    .catchall {:try_start_b0 .. :try_end_b4} :catchall_68

    .line 3832
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :goto_b8
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3833
    throw p0
.end method

.method public blacklist getPhoneNumberFromFirstAvailableSource(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.READ_PHONE_NUMBERS",
            "android.permission.READ_PRIVILEGED_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .line 3922
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 3923
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const-string v2, "android.permission.READ_PHONE_NUMBERS"

    const-string v3, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 3922
    const-string v3, "getPhoneNumberFromFirstAvailableSource"

    invoke-static {v0, p1, v1, v3, v2}, Lcom/android/internal/telephony/TelephonyPermissions;->enforceAnyPermissionGrantedOrCarrierPrivileges(Landroid/content/Context;IILjava/lang/String;[Ljava/lang/String;)V

    .line 3927
    invoke-direct {p0, p2, v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3930
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->saferGetPhoneNumber()Z

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x2

    const-string v4, ""

    if-eqz v0, :cond_5c

    .line 3931
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->checkAndGetSubId(I)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_2b

    return-object v4

    .line 3934
    :cond_2b
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p2

    .line 3937
    :try_start_2f
    invoke-direct {p0, p1, v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneNumberFromSourceInternal(II)Ljava/lang/String;

    move-result-object v0

    .line 3940
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_37
    .catchall {:try_start_2f .. :try_end_37} :catchall_57

    if-nez v3, :cond_3d

    .line 3952
    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v0

    .line 3942
    :cond_3d
    :try_start_3d
    invoke-direct {p0, p1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneNumberFromSourceInternal(II)Ljava/lang/String;

    move-result-object v0

    .line 3945
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_45
    .catchall {:try_start_3d .. :try_end_45} :catchall_57

    if-nez v2, :cond_4b

    .line 3952
    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v0

    .line 3947
    :cond_4b
    :try_start_4b
    invoke-direct {p0, p1, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneNumberFromSourceInternal(II)Ljava/lang/String;

    move-result-object p0

    .line 3950
    invoke-static {p0}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_53
    .catchall {:try_start_4b .. :try_end_53} :catchall_57

    .line 3952
    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_57
    move-exception p0

    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3953
    throw p0

    .line 3955
    :cond_5c
    invoke-virtual {p0, p1, v3, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneNumber(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3958
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_67

    return-object v0

    .line 3961
    :cond_67
    invoke-virtual {p0, p1, v2, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneNumber(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3964
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_72

    return-object v0

    .line 3967
    :cond_72
    invoke-virtual {p0, p1, v1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneNumber(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 3970
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_7d

    return-object p0

    :cond_7d
    return-object v4
.end method

.method public blacklist getPreferredDataSubscriptionId()I
    .registers 5
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.READ_PRIVILEGED_PHONE_STATE"
    .end annotation

    .line 2708
    const-string v0, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "getPreferredDataSubscriptionId"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2710
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2713
    :try_start_f
    invoke-static {}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getInstance()Lcom/android/internal/telephony/data/PhoneSwitcher;

    move-result-object v2

    if-nez v2, :cond_37

    .line 2715
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getPreferredDataSubscriptionId: PhoneSwitcher not available. Return the default data sub "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2716
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2715
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    .line 2717
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result p0
    :try_end_31
    .catchall {:try_start_f .. :try_end_31} :catchall_35

    .line 2722
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_35
    move-exception p0

    goto :goto_3f

    .line 2720
    :cond_37
    :try_start_37
    invoke-virtual {v2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getAutoSelectedDataSubId()I

    move-result p0
    :try_end_3b
    .catchall {:try_start_37 .. :try_end_3b} :catchall_35

    .line 2722
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :goto_3f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2723
    throw p0
.end method

.method public blacklist getSatelliteEntitlementPlmnList(I)Ljava/util/List;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 4588
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    .line 4591
    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda152;

    invoke-direct {p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda152;-><init>()V

    .line 4592
    invoke-virtual {p0, p1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda37;

    invoke-direct {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda37;-><init>()V

    .line 4593
    invoke-virtual {p0, p1}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda38;

    invoke-direct {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda38;-><init>()V

    .line 4594
    invoke-virtual {p0, p1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 4595
    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public blacklist getSlotIndex(I)I
    .registers 4

    const v0, 0x7fffffff

    if-ne p1, v0, :cond_9

    .line 2997
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSubId()I

    move-result p1

    .line 3000
    :cond_9
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 3001
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, p1, :cond_13

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_36
    const/4 p0, -0x1

    return p0
.end method

.method public blacklist getSubId(I)I
    .registers 4

    const v0, 0x7fffffff

    if-ne p1, v0, :cond_d

    .line 3017
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSubId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSlotIndex(I)I

    move-result p1

    .line 3022
    :cond_d
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_17

    if-eq p1, v1, :cond_17

    return v1

    .line 3027
    :cond_17
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 3028
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 3027
    invoke-virtual {p0, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public blacklist getSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 4402
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 4403
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->toSubscriptionInfo()Landroid/telephony/SubscriptionInfo;

    move-result-object p0

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return-object p0
.end method

.method public blacklist getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 4390
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getSubscriptionInfoListAssociatedWithUser(Landroid/os/UserHandle;)Ljava/util/List;
    .registers 10
    .param p1    # Landroid/os/UserHandle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/UserHandle;",
            ")",
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;"
        }
    .end annotation

    .line 4225
    const-string v0, "android.permission.MANAGE_SUBSCRIPTION_USER_ASSOCIATION"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "getSubscriptionInfoListAssociatedWithUser"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 4228
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->enforceSubscriptionUserFilter()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 4229
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoStreamAsUser(Landroid/os/UserHandle;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda3;-><init>()V

    .line 4230
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 4231
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0

    .line 4234
    :cond_2b
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 4236
    :try_start_2f
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 4237
    invoke-virtual {v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v2

    .line 4238
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_46

    .line 4239
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V
    :try_end_40
    .catchall {:try_start_2f .. :try_end_40} :catchall_44

    .line 4267
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_44
    move-exception p0

    goto :goto_a7

    .line 4242
    :cond_46
    :try_start_46
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 4243
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 4244
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_54
    :goto_54
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_82

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    .line 4245
    invoke-virtual {v5}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getUserId()I

    move-result v6

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v7

    if-ne v6, v7, :cond_72

    .line 4247
    invoke-virtual {v5}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->toSubscriptionInfo()Landroid/telephony/SubscriptionInfo;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_54

    .line 4248
    :cond_72
    invoke-virtual {v5}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getUserId()I

    move-result v6

    const/16 v7, -0x2710

    if-ne v6, v7, :cond_54

    .line 4250
    invoke-virtual {v5}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->toSubscriptionInfo()Landroid/telephony/SubscriptionInfo;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_54

    .line 4254
    :cond_82
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    const-class v2, Landroid/os/UserManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    if-eqz p0, :cond_9c

    .line 4256
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/os/UserManager;->isManagedProfile(I)Z

    move-result p0
    :try_end_96
    .catchall {:try_start_46 .. :try_end_96} :catchall_44

    if-eqz p0, :cond_9c

    .line 4267
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v3

    .line 4264
    :cond_9c
    :try_start_9c
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result p0
    :try_end_a0
    .catchall {:try_start_9c .. :try_end_a0} :catchall_44

    if-eqz p0, :cond_a3

    move-object v3, v4

    .line 4267
    :cond_a3
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v3

    :goto_a7
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4268
    throw p0
.end method

.method public blacklist getSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.READ_PHONE_STATE",
            "android.permission.READ_PRIVILEGED_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .line 3421
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3422
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    const-string v1, "getSubscriptionProperty"

    invoke-static {v0, p1, p3, p4, v1}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadPhoneState(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_90

    .line 3430
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->onCheckGetSubscriptionPropertyColumnName(Ljava/lang/String;)V

    .line 3432
    invoke-direct {p0, p3, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3434
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p3

    .line 3436
    :try_start_17
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionProperty(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 3438
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_2b

    .line 3439
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_25
    .catch Ljava/lang/IllegalArgumentException; {:try_start_17 .. :try_end_25} :catch_6b
    .catchall {:try_start_17 .. :try_end_25} :catchall_29

    .line 3455
    invoke-static {p3, p4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_29
    move-exception p0

    goto :goto_8c

    .line 3440
    :cond_2b
    :try_start_2b
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_35

    .line 3441
    check-cast v0, Ljava/lang/String;
    :try_end_31
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2b .. :try_end_31} :catch_6b
    .catchall {:try_start_2b .. :try_end_31} :catchall_29

    .line 3455
    invoke-static {p3, p4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v0

    .line 3442
    :cond_35
    :try_start_35
    instance-of v1, v0, [B

    if-eqz v1, :cond_44

    .line 3443
    check-cast v0, [B

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0
    :try_end_40
    .catch Ljava/lang/IllegalArgumentException; {:try_start_35 .. :try_end_40} :catch_6b
    .catchall {:try_start_35 .. :try_end_40} :catchall_29

    .line 3455
    invoke-static {p3, p4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    .line 3447
    :cond_44
    :try_start_44
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected type "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getTypeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " was returned from SubscriptionDatabaseManager for column "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_6b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_44 .. :try_end_6b} :catch_6b
    .catchall {:try_start_44 .. :try_end_6b} :catchall_29

    .line 3452
    :catch_6b
    :try_start_6b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSubscriptionProperty: Invalid subId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", columnName="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V
    :try_end_87
    .catchall {:try_start_6b .. :try_end_87} :catchall_29

    .line 3455
    invoke-static {p3, p4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return-object p0

    :goto_8c
    invoke-static {p3, p4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3456
    throw p0

    .line 3425
    :cond_90
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Need READ_PHONE_STATE, READ_PRIVILEGED_PHONE_STATE, or carrier privilege"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist getSubscriptionUserHandle(I)Landroid/os/UserHandle;
    .registers 6
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MANAGE_SUBSCRIPTION_USER_ASSOCIATION"
    .end annotation

    .line 4097
    const-string v0, "android.permission.MANAGE_SUBSCRIPTION_USER_ASSOCIATION"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "getSubscriptionUserHandle"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 4099
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 4101
    :try_start_f
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 4102
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_f .. :try_end_15} :catchall_34

    const/4 p1, 0x0

    if-nez p0, :cond_1c

    .line 4113
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p1

    .line 4107
    :cond_1c
    :try_start_1c
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getUserId()I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    .line 4108
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v2
    :try_end_28
    .catchall {:try_start_1c .. :try_end_28} :catchall_34

    const/16 v3, -0x2710

    if-ne v2, v3, :cond_30

    .line 4113
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p1

    :cond_30
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_34
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4114
    throw p0
.end method

.method public blacklist getSubscriptionsInGroup(Landroid/os/ParcelUuid;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 8
    .param p1    # Landroid/os/ParcelUuid;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.READ_PHONE_STATE",
            "android.permission.READ_PRIVILEGED_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/ParcelUuid;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;"
        }
    .end annotation

    .line 2956
    const-string v0, "213902861"

    const-wide/32 v1, 0xcbfe60d

    .line 2957
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    .line 2956
    invoke-static {v1, v2, v3}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JI)Z

    move-result v1

    const-string v2, "getSubscriptionsInGroup"

    if-eqz v1, :cond_45

    const v1, 0x534e4554

    .line 2959
    :try_start_14
    iget-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-static {v3, p2, p3, v2}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadDeviceIdentifiers(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1d

    goto :goto_45

    .line 2961
    :cond_1d
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 2962
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Need to have carrier privileges or access to device identifiers to call getSubscriptionsInGroup"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_34
    .catch Ljava/lang/SecurityException; {:try_start_14 .. :try_end_34} :catch_34

    :catch_34
    move-exception p0

    .line 2966
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 2967
    throw p0

    .line 2971
    :cond_45
    :goto_45
    invoke-direct {p0, p2, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 2973
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda3;-><init>()V

    .line 2974
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda42;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda42;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Landroid/os/ParcelUuid;Ljava/lang/String;Ljava/lang/String;)V

    .line 2975
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda43;

    invoke-direct {v0, p0, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda43;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/String;Ljava/lang/String;)V

    .line 2980
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 2982
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public blacklist isActiveSubId(ILjava/lang/String;Ljava/lang/String;)Z
    .registers 6
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.READ_PHONE_STATE",
            "android.permission.READ_PRIVILEGED_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .line 3542
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    const-string v1, "isActiveSubId"

    invoke-static {v0, p1, p2, p3, v1}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCallingOrSelfReadPhoneState(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_2c

    .line 3548
    invoke-direct {p0, p2, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3550
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p2

    .line 3552
    :try_start_11
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 3553
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    if-eqz p0, :cond_23

    .line 3554
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isActive()Z

    move-result p0
    :try_end_1d
    .catchall {:try_start_11 .. :try_end_1d} :catchall_21

    if-eqz p0, :cond_23

    const/4 p0, 0x1

    goto :goto_24

    :catchall_21
    move-exception p0

    goto :goto_28

    :cond_23
    const/4 p0, 0x0

    .line 3556
    :goto_24
    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :goto_28
    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3557
    throw p0

    .line 3544
    :cond_2c
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Need READ_PHONE_STATE, READ_PRIVILEGED_PHONE_STATE, or carrier privilege"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist isEsimBootStrapProvisioningActivated()Z
    .registers 4

    .line 4607
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->esimBootstrapProvisioningFlag()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 4611
    :cond_a
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 4612
    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 4613
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 4612
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveSubscriptionInfoList(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/List;

    move-result-object p0

    .line 4615
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda7;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public blacklist isEsimBootStrapProvisioningActiveForSubId(I)Z
    .registers 4

    .line 4626
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->esimBootstrapProvisioningFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 4630
    :cond_a
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    if-eqz p0, :cond_18

    .line 4632
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getProfileClass()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_18

    move v1, p1

    :cond_18
    return v1
.end method

.method public blacklist isSubscriptionAssociatedWithCallingUser(I)Z
    .registers 4

    .line 4129
    const-string v0, "android.permission.READ_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "isSubscriptionAssociatedWithCallingUser"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 4132
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 4133
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v1}, Lcom/android/internal/telephony/flags/FeatureFlags;->subscriptionUserAssociationQuery()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 4134
    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isSubscriptionAssociatedWithUserNoCheck(ILandroid/os/UserHandle;)Z

    move-result p0

    if-eqz p0, :cond_23

    const/4 p0, 0x1

    goto :goto_24

    :cond_23
    const/4 p0, 0x0

    :goto_24
    return p0
.end method

.method public blacklist isSubscriptionAssociatedWithUser(ILandroid/os/UserHandle;)Z
    .registers 5
    .param p2    # Landroid/os/UserHandle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4151
    const-string v0, "android.permission.MANAGE_SUBSCRIPTION_USER_ASSOCIATION"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "isSubscriptionAssociatedWithUser"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 4154
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isSubscriptionAssociatedWithUserNoCheck(ILandroid/os/UserHandle;)Z

    move-result p0

    return p0
.end method

.method public blacklist isSubscriptionEnabled(I)Z
    .registers 4
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.READ_PRIVILEGED_PHONE_STATE"
    .end annotation

    .line 3472
    const-string v0, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "isSubscriptionEnabled"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 3474
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 3478
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3480
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 3482
    :try_start_1c
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 3483
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    if-eqz p0, :cond_2e

    .line 3484
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isActive()Z

    move-result p0
    :try_end_28
    .catchall {:try_start_1c .. :try_end_28} :catchall_2c

    if-eqz p0, :cond_2e

    const/4 p0, 0x1

    goto :goto_2f

    :catchall_2c
    move-exception p0

    goto :goto_33

    :cond_2e
    const/4 p0, 0x0

    .line 3486
    :goto_2f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :goto_33
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3487
    throw p0

    .line 3475
    :cond_37
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid subscription id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected blacklist isValidIccId(Ljava/lang/String;)Z
    .registers 2

    .line 4964
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public blacklist markSubscriptionsInactive(I)V
    .registers 4

    .line 1021
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "markSubscriptionsInactive: slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 1022
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1023
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda34;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda34;-><init>(I)V

    .line 1024
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda35;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda35;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)V

    .line 1025
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 1033
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateGroupDisabled()V

    .line 1034
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "markSubscriptionsInactive: current mapping "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->slotMappingToString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    return-void
.end method

.method protected blacklist needSkipUpdateSubscription(I)Z
    .registers 2

    .line 0
    const/4 p0, 0x6

    if-ne p1, p0, :cond_5

    const/4 p0, 0x1

    goto :goto_6

    :cond_5
    const/4 p0, 0x0

    :goto_6
    return p0
.end method

.method protected blacklist onCheckGetSubscriptionPropertyColumnName(Ljava/lang/String;)V
    .registers 4

    .line 4949
    invoke-static {}, Landroid/provider/Telephony$SimInfo;->getAllColumns()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2f

    .line 4955
    sget-object p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->DIRECT_ACCESS_SUBSCRIPTION_COLUMNS:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_13

    return-void

    .line 4956
    :cond_13
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Column "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not allowed be directly accessed through getSubscriptionProperty."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 4950
    :cond_2f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid column name "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected blacklist onCheckIfSubscriptionLoaded(I)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected blacklist onCheckSetSubscriptionPropertyColumnName(Ljava/lang/String;)V
    .registers 4

    .line 4934
    invoke-static {}, Landroid/provider/Telephony$SimInfo;->getAllColumns()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2f

    .line 4940
    sget-object p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->DIRECT_ACCESS_SUBSCRIPTION_COLUMNS:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_13

    return-void

    .line 4941
    :cond_13
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Column "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not allowed be directly accessed through setSubscriptionProperty."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 4935
    :cond_2f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid column name "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected blacklist onCreateSubscriptionDatabaseManager(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;)Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;
    .registers 5

    .line 4894
    new-instance p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;)V

    return-object p0
.end method

.method protected blacklist onGetIccId(I)Ljava/lang/String;
    .registers 4

    .line 4925
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccSlotForPhone(I)Lcom/android/internal/telephony/uicc/UiccSlot;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 4927
    :cond_a
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccPort(I)Lcom/android/internal/telephony/uicc/UiccPort;

    move-result-object p0

    if-nez p0, :cond_13

    goto :goto_17

    .line 4928
    :cond_13
    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/UiccPort;->getIccId()Ljava/lang/String;

    move-result-object v1

    :goto_17
    return-object v1
.end method

.method protected blacklist onHandleSimLoaded(I)V
    .registers 2

    .line 0
    return-void
.end method

.method protected blacklist onSubscriptionDatabaseManagerInitialized()V
    .registers 1

    .line 0
    return-void
.end method

.method public blacklist registerCallback(Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4338
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionManagerServiceCallbacks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public blacklist removeSubInfo(Ljava/lang/String;I)Z
    .registers 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 2349
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "removeSubInfo"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2351
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeSubInfo: uniqueId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2352
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->subscriptionTypeToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2353
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCallingPackage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2351
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 2355
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 2357
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2359
    :try_start_44
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 2360
    invoke-virtual {v2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternalByIccId(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_67

    .line 2362
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot find subscription with uniqueId "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V
    :try_end_61
    .catchall {:try_start_44 .. :try_end_61} :catchall_65

    .line 2373
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v3

    :catchall_65
    move-exception p0

    goto :goto_91

    .line 2365
    :cond_67
    :try_start_67
    invoke-virtual {v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionType()I

    move-result p1

    if-eq p1, p2, :cond_76

    .line 2366
    const-string p1, "The subscription type does not match."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V
    :try_end_72
    .catchall {:try_start_67 .. :try_end_72} :catchall_65

    .line 2373
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v3

    .line 2369
    :cond_76
    :try_start_76
    iget-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-virtual {v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSimSlotIndex()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2370
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->removeSubscriptionInfo(I)V
    :try_end_8c
    .catchall {:try_start_76 .. :try_end_8c} :catchall_65

    .line 2373
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :goto_91
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2374
    throw p0
.end method

.method public blacklist removeSubscriptionsFromGroup([ILandroid/os/ParcelUuid;Ljava/lang/String;)V
    .registers 12
    .param p1    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/ParcelUuid;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 2801
    const-string v0, ""

    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.MODIFY_PHONE_STATE"

    invoke-virtual {v1, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_21

    .line 2803
    invoke-direct {p0, p1, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->checkCarrierPrivilegeOnSubList([ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 2804
    invoke-direct {p0, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->canPackageManageGroup(Landroid/os/ParcelUuid;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_21

    .line 2805
    :cond_19
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "removeSubscriptionsFromGroup needs MODIFY_PHONE_STATE or carrier privilege permission on all specified subscriptions."

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2809
    :cond_21
    :goto_21
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2810
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2812
    array-length v1, p1

    if-eqz v1, :cond_ee

    .line 2816
    const-string v1, "removeSubscriptionsFromGroup"

    invoke-direct {p0, p3, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 2818
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 2821
    :try_start_33
    array-length v3, p1

    const/4 v4, 0x0

    :goto_35
    if-ge v4, v3, :cond_93

    aget v5, p1, v4

    .line 2822
    iget-object v6, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 2823
    invoke-virtual {v6, v5}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v6

    if-eqz v6, :cond_77

    .line 2828
    invoke-virtual {p2}, Landroid/os/ParcelUuid;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_52

    add-int/lit8 v4, v4, 0x1

    goto :goto_35

    .line 2829
    :cond_52
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Subscription "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " doesn\'t belong to group "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_75
    move-exception p0

    goto :goto_ea

    .line 2825
    :cond_77
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "The provided sub id "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " is not valid."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2835
    :cond_93
    iget-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_9d
    :goto_9d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    .line 2836
    invoke-static {p1}, Ljava/util/stream/IntStream;->of([I)Ljava/util/stream/IntStream;

    move-result-object v5

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda41;

    invoke-direct {v6, v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda41;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V

    invoke-interface {v5, v6}, Ljava/util/stream/IntStream;->anyMatch(Ljava/util/function/IntPredicate;)Z

    move-result v5

    if-eqz v5, :cond_cb

    .line 2838
    iget-object v5, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v4}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result v6

    invoke-virtual {v5, v6, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setGroupUuid(ILjava/lang/String;)V

    .line 2839
    iget-object v5, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v4}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result v4

    invoke-virtual {v5, v4, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setGroupOwner(ILjava/lang/String;)V

    goto :goto_9d

    .line 2840
    :cond_cb
    invoke-virtual {v4}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2}, Landroid/os/ParcelUuid;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9d

    .line 2843
    iget-object v5, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 2844
    invoke-virtual {v4}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result v4

    .line 2843
    invoke-virtual {v5, v4, p3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setGroupOwner(ILjava/lang/String;)V

    goto :goto_9d

    .line 2848
    :cond_e3
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateGroupDisabled()V
    :try_end_e6
    .catchall {:try_start_33 .. :try_end_e6} :catchall_75

    .line 2850
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_ea
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2851
    throw p0

    .line 2813
    :cond_ee
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "subIdList is empty."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist requestEmbeddedSubscriptionInfoListRefresh(I)V
    .registers 4

    .line 2264
    const-string v0, "android.permission.WRITE_EMBEDDED_SUBSCRIPTIONS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "requestEmbeddedSubscriptionInfoListRefresh"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2266
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateEmbeddedSubscriptions(Ljava/util/List;Ljava/lang/Runnable;)V

    return-void
.end method

.method public blacklist restoreAllSimSpecificSettingsFromBackup([B)V
    .registers 8
    .param p1    # [B
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 4302
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "restoreAllSimSpecificSettingsFromBackup"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 4305
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 4308
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 4310
    :try_start_16
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 4311
    const-string v4, "KEY_SIM_SPECIFIC_SETTINGS_DATA"

    invoke-virtual {v0, v4, p1}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 4312
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 4313
    iget-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v1, Landroid/telephony/SubscriptionManager;->SIM_INFO_BACKUP_AND_RESTORE_CONTENT_URI:Landroid/net/Uri;

    const-string v4, "restoreSimSpecificSettings"

    const/4 v5, 0x0

    invoke-virtual {p1, v1, v4, v5, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_61

    .line 4318
    const-string v0, "restoreSimSpecificSettingsDatabaseUpdated"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_61

    .line 4320
    const-string p1, "Sim specific settings changed the database."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 4321
    iget-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->reloadDatabaseSync()V

    .line 4322
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p0}, Lcom/android/internal/telephony/flags/FeatureFlags;->backupAndRestoreForEnable2g()Z

    move-result p0

    if-eqz p0, :cond_61

    .line 4323
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda6;

    invoke-direct {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda6;-><init>()V

    .line 4324
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_5e
    .catchall {:try_start_16 .. :try_end_5e} :catchall_5f

    goto :goto_61

    :catchall_5f
    move-exception p0

    goto :goto_65

    .line 4328
    :cond_61
    :goto_61
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_65
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4329
    throw p0
.end method

.method public blacklist setCarrierId(II)V
    .registers 4

    .line 871
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setCarrierId(II)V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_1a

    .line 873
    :catch_6
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setCarrierId: invalid subId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    :goto_1a
    return-void
.end method

.method public blacklist setCarrierName(ILjava/lang/String;)V
    .registers 4
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 938
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setCarrierName(ILjava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_1a

    .line 940
    :catch_6
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setCarrierName: invalid subId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    :goto_1a
    return-void
.end method

.method public blacklist setCountryIso(ILjava/lang/String;)V
    .registers 4
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 922
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setCountryIso(ILjava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_1a

    .line 924
    :catch_6
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setCountryIso: invalid subId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    :goto_1a
    return-void
.end method

.method public blacklist setDataRoaming(II)I
    .registers 6
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 2542
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setDataRoaming"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2545
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    if-ltz p1, :cond_1d

    .line 2551
    :try_start_11
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setDataRoaming(II)V
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_1b

    .line 2554
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_1b
    move-exception p0

    goto :goto_34

    .line 2548
    :cond_1d
    :try_start_1d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid roaming value "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_34
    .catchall {:try_start_1d .. :try_end_34} :catchall_1b

    .line 2554
    :goto_34
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2555
    throw p0
.end method

.method public blacklist setDefaultDataSubId(I)V
    .registers 5
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 3156
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setDefaultDataSubId"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    const v0, 0x7fffffff

    if-eq p1, v0, :cond_40

    .line 3162
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3164
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 3166
    :try_start_1b
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mDefaultDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->set(I)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 3167
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->remapRafIfApplicable()V

    .line 3169
    invoke-static {}, Lcom/android/internal/telephony/MultiSimSettingController;->getInstance()Lcom/android/internal/telephony/MultiSimSettingController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/MultiSimSettingController;->notifyDefaultDataSubChanged()V

    .line 3171
    const-string v2, "android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED"

    invoke-direct {p0, v2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->broadcastSubId(Ljava/lang/String;I)V

    .line 3174
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateDefaultSubId()V
    :try_end_35
    .catchall {:try_start_1b .. :try_end_35} :catchall_36

    goto :goto_38

    :catchall_36
    move-exception p0

    goto :goto_3c

    .line 3177
    :cond_38
    :goto_38
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_3c
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3178
    throw p0

    .line 3159
    :cond_40
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "setDefaultDataSubId called with DEFAULT_SUBSCRIPTION_ID"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setDefaultSmsSubId(I)V
    .registers 5
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 3288
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setDefaultSmsSubId"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    const v0, 0x7fffffff

    if-eq p1, v0, :cond_33

    .line 3294
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3296
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 3298
    :try_start_1b
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mDefaultSmsSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->set(I)Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 3299
    const-string v2, "android.telephony.action.DEFAULT_SMS_SUBSCRIPTION_CHANGED"

    invoke-direct {p0, v2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->broadcastSubId(Ljava/lang/String;I)V
    :try_end_28
    .catchall {:try_start_1b .. :try_end_28} :catchall_29

    goto :goto_2b

    :catchall_29
    move-exception p0

    goto :goto_2f

    .line 3304
    :cond_2b
    :goto_2b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_2f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3305
    throw p0

    .line 3291
    :cond_33
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "setDefaultSmsSubId called with DEFAULT_SUB_ID"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setDefaultVoiceSubId(I)V
    .registers 6
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 3226
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setDefaultVoiceSubId"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    const v0, 0x7fffffff

    if-eq p1, v0, :cond_50

    .line 3232
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3234
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 3236
    :try_start_1b
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mDefaultVoiceSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->set(I)Z

    move-result v2

    if-eqz v2, :cond_48

    .line 3237
    const-string v2, "android.intent.action.ACTION_DEFAULT_VOICE_SUBSCRIPTION_CHANGED"

    invoke-direct {p0, v2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->broadcastSubId(Ljava/lang/String;I)V

    const/4 v2, -0x1

    if-ne p1, v2, :cond_2d

    const/4 p1, 0x0

    goto :goto_33

    .line 3241
    :cond_2d
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, p1}, Landroid/telephony/TelephonyManager;->getPhoneAccountHandleForSubscriptionId(I)Landroid/telecom/PhoneAccountHandle;

    move-result-object p1

    .line 3243
    :goto_33
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    const-class v3, Landroid/telecom/TelecomManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telecom/TelecomManager;

    if-eqz v2, :cond_45

    .line 3245
    invoke-virtual {v2, p1}, Landroid/telecom/TelecomManager;->setUserSelectedOutgoingPhoneAccount(Landroid/telecom/PhoneAccountHandle;)V

    goto :goto_45

    :catchall_43
    move-exception p0

    goto :goto_4c

    .line 3248
    :cond_45
    :goto_45
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateDefaultSubId()V
    :try_end_48
    .catchall {:try_start_1b .. :try_end_48} :catchall_43

    .line 3252
    :cond_48
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_4c
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3253
    throw p0

    .line 3229
    :cond_50
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "setDefaultVoiceSubId called with DEFAULT_SUB_ID"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setDeviceToDeviceStatusSharing(II)I
    .registers 6
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 3685
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setDeviceToDeviceStatusSharing"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 3688
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3691
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    if-ltz p1, :cond_27

    const/4 v2, 0x3

    if-gt p1, v2, :cond_27

    .line 3698
    :try_start_1b
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setDeviceToDeviceStatusSharingPreference(II)V
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_25

    .line 3701
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_25
    move-exception p0

    goto :goto_3e

    .line 3695
    :cond_27
    :try_start_27
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid sharing "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3e
    .catchall {:try_start_27 .. :try_end_3e} :catchall_25

    .line 3701
    :goto_3e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3702
    throw p0
.end method

.method public blacklist setDeviceToDeviceStatusSharingContacts(Ljava/lang/String;I)I
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 3720
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setDeviceToDeviceStatusSharingContacts"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 3723
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3726
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 3728
    :try_start_16
    const-string v2, "contacts"

    invoke-static {p1, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 3729
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setDeviceToDeviceStatusSharingContacts(ILjava/lang/String;)V
    :try_end_20
    .catchall {:try_start_16 .. :try_end_20} :catchall_25

    .line 3732
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_25
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3733
    throw p0
.end method

.method public blacklist setDisplayNameUsingSrc(Ljava/lang/String;II)I
    .registers 11
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 2425
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setDisplayNameUsingSrc"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2427
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCallingPackage()Ljava/lang/String;

    move-result-object v0

    .line 2428
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 2430
    :try_start_13
    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    if-ltz p3, :cond_15e

    const/4 v1, 0x4

    if-gt p3, v1, :cond_15e

    .line 2437
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 2438
    invoke-virtual {v1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v1

    if-eqz v1, :cond_147

    .line 2445
    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getDisplayNameSource()I

    move-result v4

    invoke-static {v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getNameSourcePriority(I)I

    move-result v4

    .line 2446
    invoke-static {p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getNameSourcePriority(I)I

    move-result v5

    const/4 v6, 0x0

    if-gt v4, v5, :cond_10f

    .line 2447
    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getDisplayNameSource()I

    move-result v4

    invoke-static {v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getNameSourcePriority(I)I

    move-result v4

    .line 2448
    invoke-static {p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getNameSourcePriority(I)I

    move-result v5

    if-ne v4, v5, :cond_4f

    .line 2449
    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getDisplayName()Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4f

    goto/16 :goto_10f

    :catchall_4c
    move-exception p0

    goto/16 :goto_175

    .line 2459
    :cond_4f
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v4, 0x1

    if-nez v1, :cond_60

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_9b

    .line 2460
    :cond_60
    iget-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {p1, p2}, Landroid/telephony/TelephonyManager;->getSimOperatorName(I)Ljava/lang/String;

    move-result-object p1

    .line 2461
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_9b

    const/4 p1, 0x2

    if-ne p3, p1, :cond_92

    .line 2463
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSlotIndex(I)I

    move-result p1

    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result p1

    if-eqz p1, :cond_92

    .line 2464
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p1

    .line 2466
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSlotIndex(I)I

    move-result v1

    add-int/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v5, 0x104032f

    .line 2465
    invoke-virtual {p1, v5, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_9b

    .line 2468
    :cond_92
    iget-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    const v1, 0x104000e

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 2475
    :cond_9b
    :goto_9b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setDisplayNameUsingSrc: subId="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", name="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", nameSource="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2476
    invoke-static {p3}, Landroid/telephony/SubscriptionManager;->displayNameSourceToString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", calling package="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2475
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 2478
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0, p2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setDisplayName(ILjava/lang/String;)V

    .line 2479
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setDisplayNameSource(II)V

    .line 2482
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object p3

    if-eqz p3, :cond_10b

    .line 2483
    invoke-virtual {p3}, Landroid/telephony/SubscriptionInfo;->isEmbedded()Z

    move-result v0

    if-eqz v0, :cond_10b

    .line 2484
    invoke-virtual {p3}, Landroid/telephony/SubscriptionInfo;->getCardId()I

    move-result p3

    .line 2485
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Updating embedded sub nickname on cardId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 2486
    iget-object p3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mEuiccManager:Landroid/telephony/euicc/EuiccManager;

    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v1, 0x4000000

    .line 2490
    invoke-static {p0, v6, v0, v1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    .line 2486
    invoke-virtual {p3, p2, p1, p0}, Landroid/telephony/euicc/EuiccManager;->updateSubscriptionNickname(ILjava/lang/String;Landroid/app/PendingIntent;)V
    :try_end_10b
    .catchall {:try_start_13 .. :try_end_10b} :catchall_4c

    .line 2496
    :cond_10b
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v4

    .line 2450
    :cond_10f
    :goto_10f
    :try_start_10f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "No need to update the display name. nameSource="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2451
    invoke-static {p3}, Landroid/telephony/SubscriptionManager;->displayNameSourceToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", existing name="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2452
    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getDisplayName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", source="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2454
    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getDisplayNameSource()I

    move-result p2

    .line 2453
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->displayNameSourceToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2450
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V
    :try_end_143
    .catchall {:try_start_10f .. :try_end_143} :catchall_4c

    .line 2496
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v6

    .line 2441
    :cond_147
    :try_start_147
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Cannot find subscription info with sub id "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2434
    :cond_15e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "illegal name source "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_175
    .catchall {:try_start_147 .. :try_end_175} :catchall_4c

    .line 2496
    :goto_175
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2497
    throw p0
.end method

.method public blacklist setDisplayNumber(Ljava/lang/String;I)I
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 2514
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setDisplayNumber"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2515
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setDisplayNumber: subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", number="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/android/internal/telephony/util/TelephonyUtils;->IS_DEBUGGABLE:Z

    .line 2516
    invoke-static {v1, p1}, Lcom/android/telephony/Rlog;->pii(ZLjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", calling package="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2517
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCallingPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2515
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 2519
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2521
    :try_start_3d
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setNumber(ILjava/lang/String;)V
    :try_end_42
    .catchall {:try_start_3d .. :try_end_42} :catchall_47

    .line 2524
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_47
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2525
    throw p0
.end method

.method public blacklist setEnabledMobileDataPolicies(ILjava/lang/String;)V
    .registers 4
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 993
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setEnabledMobileDataPolicies(ILjava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_1a

    .line 996
    :catch_6
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setEnabledMobileDataPolicies: invalid subId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    :goto_1a
    return-void
.end method

.method public blacklist setGroupOwner(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 958
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setGroupOwner"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 960
    :try_start_b
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setGroupOwner(ILjava/lang/String;)V
    :try_end_10
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b .. :try_end_10} :catch_11

    goto :goto_25

    .line 964
    :catch_11
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setManaged: invalid subId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    :goto_25
    return-void
.end method

.method public blacklist setIconTint(II)I
    .registers 6
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 2392
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setIconTint"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2394
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2396
    :try_start_f
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 2400
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setIconTint(II)V
    :try_end_1a
    .catchall {:try_start_f .. :try_end_1a} :catchall_1f

    .line 2403
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_1f
    move-exception p0

    goto :goto_29

    .line 2397
    :cond_21
    :try_start_21
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid sub id passed as parameter"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_29
    .catchall {:try_start_21 .. :try_end_29} :catchall_1f

    .line 2403
    :goto_29
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2404
    throw p0
.end method

.method public blacklist setLastUsedTPMessageReference(II)V
    .registers 4

    .line 977
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setLastUsedTPMessageReference(II)V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_1a

    .line 980
    :catch_6
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setLastUsedTPMessageReference: invalid subId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    :goto_1a
    return-void
.end method

.method public blacklist setMccMnc(ILjava/lang/String;)V
    .registers 6
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 886
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setMcc(ILjava/lang/String;)V

    .line 887
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setMnc(ILjava/lang/String;)V
    :try_end_14
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_14} :catch_15

    goto :goto_29

    .line 889
    :catch_15
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setMccMnc: invalid subId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    :goto_29
    return-void
.end method

.method public blacklist setNtn(IZ)V
    .registers 4

    .line 901
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 907
    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setNtn(II)V
    :try_end_e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9 .. :try_end_e} :catch_f

    goto :goto_23

    .line 909
    :catch_f
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setOnlyNonTerrestrialNetwork: invalid subId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    :goto_23
    return-void
.end method

.method public blacklist setNumberFromIms(ILjava/lang/String;)V
    .registers 4
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1009
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setNumberFromIms(ILjava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_1a

    .line 1011
    :catch_6
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setNumberFromIms: invalid subId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    :goto_1a
    return-void
.end method

.method public blacklist setOpportunistic(ZILjava/lang/String;)I
    .registers 10
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.MODIFY_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .line 2576
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 2577
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    const-string v1, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v5

    const/4 v3, 0x1

    .line 2576
    const-string v4, "setOpportunistic"

    move v1, p2

    invoke-static/range {v0 .. v5}, Lcom/android/internal/telephony/TelephonyPermissions;->enforceAnyPermissionGrantedOrCarrierPrivileges(Landroid/content/Context;IIZLjava/lang/String;[Ljava/lang/String;)V

    .line 2580
    const-string v0, "setOpportunistic"

    invoke-direct {p0, p3, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 2582
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2584
    :try_start_1c
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setOpportunistic(IZ)V
    :try_end_21
    .catchall {:try_start_1c .. :try_end_21} :catchall_26

    .line 2587
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_26
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2588
    throw p0
.end method

.method public blacklist setPhoneNumber(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        value = "carrier privileges"
    .end annotation

    .line 3994
    iget-object p5, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-static {p5, p1}, Lcom/android/internal/telephony/TelephonyPermissions;->checkCarrierPrivilegeForSubId(Landroid/content/Context;I)Z

    move-result p5

    if-eqz p5, :cond_42

    const/4 p5, 0x2

    if-ne p2, p5, :cond_27

    .line 4003
    const-string p2, "setPhoneNumber"

    invoke-direct {p0, p4, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 4005
    const-string p2, "number"

    invoke-static {p3, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 4007
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p4

    .line 4009
    :try_start_19
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p1, p3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setNumberFromCarrier(ILjava/lang/String;)V
    :try_end_1e
    .catchall {:try_start_19 .. :try_end_1e} :catchall_22

    .line 4011
    invoke-static {p4, p5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_22
    move-exception p0

    invoke-static {p4, p5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4012
    throw p0

    .line 3999
    :cond_27
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "setPhoneNumber doesn\'t accept source "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4000
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->phoneNumberSourceToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 3995
    :cond_42
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "setPhoneNumber for CARRIER needs carrier privilege."

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setPreferredDataSubscriptionId(IZLcom/android/internal/telephony/ISetOpportunisticDataCallback;)V
    .registers 7
    .param p3    # Lcom/android/internal/telephony/ISetOpportunisticDataCallback;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 2670
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setPreferredDataSubscriptionId"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2673
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 2676
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2679
    :try_start_16
    invoke-static {}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getInstance()Lcom/android/internal/telephony/data/PhoneSwitcher;

    move-result-object v2

    if-nez v2, :cond_43

    .line 2681
    const-string p1, "Set preferred data sub: phoneSwitcher is null."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V
    :try_end_21
    .catchall {:try_start_16 .. :try_end_21} :catchall_28

    if-eqz p3, :cond_3f

    const/4 p1, 0x4

    .line 2684
    :try_start_24
    invoke-interface {p3, p1}, Lcom/android/internal/telephony/ISetOpportunisticDataCallback;->onComplete(I)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_27} :catch_2a
    .catchall {:try_start_24 .. :try_end_27} :catchall_28

    goto :goto_3f

    :catchall_28
    move-exception p0

    goto :goto_4a

    :catch_2a
    move-exception p1

    .line 2687
    :try_start_2b
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "RemoteException "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V
    :try_end_3f
    .catchall {:try_start_2b .. :try_end_3f} :catchall_28

    .line 2695
    :cond_3f
    :goto_3f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 2693
    :cond_43
    :try_start_43
    invoke-virtual {v2, p1, p2, p3}, Lcom/android/internal/telephony/data/PhoneSwitcher;->trySetOpportunisticDataSubscription(IZLcom/android/internal/telephony/ISetOpportunisticDataCallback;)V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_28

    .line 2695
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_4a
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2696
    throw p0
.end method

.method public blacklist setSatelliteEntitlementPlmnList(ILjava/util/List;)V
    .registers 4
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 4573
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setSatelliteEntitlementPlmnList(ILjava/util/List;)V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_1a

    .line 4576
    :catch_6
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setSatelliteEntitlementPlmnList: invalid subId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    :goto_1a
    return-void
.end method

.method public blacklist setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 3381
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setSubscriptionProperty"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 3383
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 3385
    :try_start_f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setSubscriptionProperty: subId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", columnName="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", value="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", calling package="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3386
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCallingPackage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3385
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 3389
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->onCheckSetSubscriptionPropertyColumnName(Ljava/lang/String;)V

    .line 3391
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/Object;)V
    :try_end_47
    .catchall {:try_start_f .. :try_end_47} :catchall_4b

    .line 3393
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_4b
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3394
    throw p0
.end method

.method public blacklist setSubscriptionUserHandle(Landroid/os/UserHandle;I)I
    .registers 5
    .param p1    # Landroid/os/UserHandle;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MANAGE_SUBSCRIPTION_USER_ASSOCIATION"
    .end annotation

    .line 4066
    const-string v0, "android.permission.MANAGE_SUBSCRIPTION_USER_ASSOCIATION"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setSubscriptionUserHandle"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    if-nez p1, :cond_13

    const/16 p1, -0x2710

    .line 4070
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    .line 4073
    :cond_13
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 4076
    :try_start_17
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {p0, p2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setUserId(II)V
    :try_end_20
    .catchall {:try_start_17 .. :try_end_20} :catchall_25

    .line 4079
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_25
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4080
    throw p0
.end method

.method public blacklist setTransferStatus(II)V
    .registers 5
    .annotation build Landroid/annotation/EnforcePermission;
        value = "android.permission.WRITE_EMBEDDED_SUBSCRIPTIONS"
    .end annotation

    .line 4549
    invoke-virtual {p0}, Lcom/android/internal/telephony/ISub$Stub;->setTransferStatus_enforcePermission()V

    .line 4550
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.WRITE_EMBEDDED_SUBSCRIPTIONS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1f

    .line 4556
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 4558
    :try_start_11
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setTransferStatus(II)V
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_1a

    .line 4560
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1a
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4561
    throw p0

    .line 4553
    :cond_1f
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Must have WRITE_EMBEDDED_SUBSCRIPTIONS tosetTransferStatus"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setUiccApplicationsEnabled(ZI)V
    .registers 6
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_PHONE_STATE"
    .end annotation

    .line 3638
    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setUiccApplicationsEnabled"

    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforcePermissions(Ljava/lang/String;[Ljava/lang/String;)V

    .line 3640
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setUiccApplicationsEnabled: subId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", enabled="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", calling package="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3641
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCallingPackage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3640
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 3643
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCurrentPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->enforceTelephonyFeatureWithException(Ljava/lang/String;Ljava/lang/String;)V

    .line 3646
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 3649
    :try_start_3e
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 3650
    invoke-virtual {v2, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v2

    if-eqz v2, :cond_62

    .line 3656
    invoke-virtual {v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->areUiccApplicationsEnabled()Z

    move-result v2

    if-eq v2, p1, :cond_5e

    .line 3657
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v2, p2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setUiccApplicationsEnabled(IZ)V

    .line 3658
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionManagerServiceCallbacks:Ljava/util/Set;

    new-instance p1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda36;

    invoke-direct {p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda36;-><init>(I)V

    invoke-interface {p0, p1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V
    :try_end_5b
    .catchall {:try_start_3e .. :try_end_5b} :catchall_5c

    goto :goto_5e

    :catchall_5c
    move-exception p0

    goto :goto_79

    .line 3663
    :cond_5e
    :goto_5e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 3652
    :cond_62
    :try_start_62
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setUiccApplicationsEnabled: Subscription doesn\'t exist. subId="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_79
    .catchall {:try_start_62 .. :try_end_79} :catchall_5c

    .line 3663
    :goto_79
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3664
    throw p0
.end method

.method public blacklist setUsageSetting(IILjava/lang/String;)I
    .registers 10
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.MODIFY_PHONE_STATE",
            "carrier privileges"
        }
    .end annotation

    .line 4033
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 4034
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const-string p3, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object v5

    const/4 v3, 0x1

    .line 4033
    const-string v4, "setUsageSetting"

    move v2, p2

    invoke-static/range {v0 .. v5}, Lcom/android/internal/telephony/TelephonyPermissions;->enforceAnyPermissionGrantedOrCarrierPrivileges(Landroid/content/Context;IIZLjava/lang/String;[Ljava/lang/String;)V

    if-ltz p1, :cond_2b

    const/4 p3, 0x2

    if-gt p1, p3, :cond_2b

    .line 4043
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 4045
    :try_start_1c
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {p0, p2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setUsageSetting(II)V
    :try_end_21
    .catchall {:try_start_1c .. :try_end_21} :catchall_26

    .line 4048
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_26
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4049
    throw p0

    .line 4039
    :cond_2b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "setUsageSetting: Invalid usage setting: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist syncGroupedSetting(I)V
    .registers 4

    .line 730
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda16;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public blacklist unregisterCallback(Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionManagerServiceCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4347
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionManagerServiceCallbacks:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public blacklist updateEmbeddedSubscriptions(Ljava/util/List;Ljava/lang/Runnable;)V
    .registers 5
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Runnable;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 1132
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mBackgroundHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda28;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;Ljava/lang/Runnable;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public blacklist updateGroupDisabled()V
    .registers 6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 4520
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 4521
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda2;-><init>()V

    .line 4522
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda3;-><init>()V

    .line 4523
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 4524
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 4525
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 4526
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFeatureId()Ljava/lang/String;

    move-result-object v2

    .line 4525
    invoke-virtual {p0, v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getOpportunisticSubscriptions(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/SubscriptionInfo;

    .line 4527
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda4;

    invoke-direct {v4, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda4;-><init>(Landroid/telephony/SubscriptionInfo;)V

    .line 4528
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->noneMatch(Ljava/util/function/Predicate;)Z

    move-result v3

    .line 4530
    iget-object v4, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 4531
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    .line 4530
    invoke-virtual {v4, v2, v3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setGroupDisabled(IZ)V

    goto :goto_3a

    :cond_5d
    return-void
.end method

.method public blacklist updateSimState(IILjava/util/concurrent/Executor;Ljava/lang/Runnable;)V
    .registers 13
    .param p3    # Ljava/util/concurrent/Executor;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Ljava/lang/Runnable;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 4464
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mHandler:Landroid/os/Handler;

    new-instance v7, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda39;

    move-object v1, v7

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda39;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;IILjava/util/concurrent/Executor;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public blacklist updateSimStateForInactivePort(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4413
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda22;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected blacklist updateSubscription(I)V
    .registers 11

    .line 1428
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSimState:[I

    aget v0, v0, p1

    .line 1429
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateSubscription: phoneId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", simState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1430
    invoke-static {v0}, Landroid/telephony/TelephonyManager;->simStateToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1429
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1431
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccSlots()[Lcom/android/internal/telephony/uicc/UiccSlot;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_2d
    if-ge v4, v2, :cond_4a

    aget-object v5, v1, v4

    if-eqz v5, :cond_47

    .line 1433
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "  "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    :cond_47
    add-int/lit8 v4, v4, 0x1

    goto :goto_2d

    .line 1437
    :cond_4a
    const-string v1, ""

    const/4 v2, 0x1

    if-ne v0, v2, :cond_a4

    .line 1438
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteController;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object v0

    if-eqz v0, :cond_62

    .line 1441
    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEnabled()Z

    move-result v2

    if-nez v2, :cond_81

    .line 1442
    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteBeingEnabled()Z

    move-result v0

    if-eqz v0, :cond_62

    goto :goto_81

    .line 1448
    :cond_62
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getIccIdsOfInsertedPhysicalSims()Ljava/util/List;

    move-result-object v0

    .line 1449
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda19;

    invoke-direct {v3, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda19;-><init>(Ljava/util/List;)V

    .line 1450
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda20;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda20;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;)V

    .line 1452
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 1463
    :cond_81
    :goto_81
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_90

    .line 1464
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->markSubscriptionsInactive(I)V

    .line 1467
    :cond_90
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->clearCachedImsPhoneNumberWhenDeviceLostImsRegistration()Z

    move-result v0

    if-eqz v0, :cond_318

    .line 1469
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubId(I)I

    move-result v0

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setNumberFromIms(ILjava/lang/String;)V

    goto/16 :goto_318

    .line 1473
    :cond_a4
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->needSkipUpdateSubscription(I)Z

    move-result v2

    if-eqz v2, :cond_fa

    .line 1477
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    .line 1478
    invoke-virtual {v0}, Lcom/android/internal/telephony/IccCard;->isEmptyProfile()Z

    move-result v2

    if-eqz v2, :cond_bd

    const-string v2, "updateSubscription: iccCard has empty profile."

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1479
    :cond_bd
    invoke-virtual {v0}, Lcom/android/internal/telephony/IccCard;->isEmptyProfile()Z

    move-result v0

    if-nez v0, :cond_cf

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->areUiccAppsEnabledOnCard(I)Z

    move-result v0

    if-eqz v0, :cond_cf

    .line 1480
    const-string p1, "updateSubscription: SIM_STATE_NOT_READY is not a final state. Will update subscription later."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    return-void

    .line 1484
    :cond_cf
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateSubscription: UICC app disabled on slot "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 1485
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->markSubscriptionsInactive(I)V

    .line 1487
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->clearCachedImsPhoneNumberWhenDeviceLostImsRegistration()Z

    move-result v0

    if-eqz v0, :cond_318

    .line 1489
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubId(I)I

    move-result v0

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setNumberFromIms(ILjava/lang/String;)V

    goto/16 :goto_318

    .line 1493
    :cond_fa
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getIccId(I)Ljava/lang/String;

    move-result-object v1

    .line 1494
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateSubscription: Found iccId="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " on phone "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1501
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v2

    .line 1502
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda21;

    invoke-direct {v4, p1, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda21;-><init>(ILjava/lang/String;)V

    .line 1503
    invoke-interface {v2, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 1505
    invoke-interface {v2}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v2

    const/4 v4, 0x0

    .line 1506
    invoke-virtual {v2, v4}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    if-eqz v2, :cond_166

    .line 1508
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "updateSubscription: Found previous active sub "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " that doesn\'t match current iccid on slot "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1510
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->markSubscriptionsInactive(I)V

    .line 1515
    :cond_166
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isValidIccId(Ljava/lang/String;)Z

    move-result v2

    const-string v5, "updateSubscription: current mapping "

    if-eqz v2, :cond_2e5

    .line 1518
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternalByIccId(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v2

    if-nez v2, :cond_199

    .line 1522
    invoke-direct {p0, v1, p1, v4, v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->insertSubscriptionInfo(Ljava/lang/String;ILjava/lang/String;I)I

    move-result v2

    .line 1524
    iget-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    iget-object v6, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 1525
    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    .line 1526
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getCardNumber(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const v8, 0x104032f

    .line 1525
    invoke-virtual {v6, v8, v7}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 1524
    invoke-virtual {v3, v2, v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setDisplayName(ILjava/lang/String;)V

    goto :goto_1b9

    .line 1528
    :cond_199
    invoke-virtual {v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result v2

    .line 1529
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "updateSubscription: Found existing subscription. subId= "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", phoneId="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1533
    :goto_1b9
    iget-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v3, v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v3

    if-eqz v3, :cond_1ef

    .line 1534
    invoke-virtual {v3}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->areUiccApplicationsEnabled()Z

    move-result v3

    if-eqz v3, :cond_1ef

    .line 1535
    iget-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1537
    iget-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v3, v2, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setSimSlotIndex(II)V

    .line 1538
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->slotMappingToString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 1542
    :cond_1ef
    iget-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {v3, p1}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccCardForPhone(I)Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v3

    if-eqz v3, :cond_202

    .line 1544
    invoke-virtual {v3}, Lcom/android/internal/telephony/uicc/UiccCard;->getCardId()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_202

    .line 1546
    iget-object v5, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v5, v2, v3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setCardString(ILjava/lang/String;)V

    .line 1551
    :cond_202
    iget-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPortIndex(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v2, v5}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setPortIndex(II)V

    const/16 v3, 0xa

    if-ne v0, v3, :cond_2ca

    .line 1554
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v2}, Landroid/telephony/TelephonyManager;->getSimOperatorNumeric(I)Ljava/lang/String;

    move-result-object v0

    .line 1555
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_22a

    .line 1556
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSubId()I

    move-result v3

    if-ne v2, v3, :cond_226

    .line 1557
    iget-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-static {v3, v0}, Lcom/android/internal/telephony/MccTable;->updateMccMncConfiguration(Landroid/content/Context;Ljava/lang/String;)V

    .line 1559
    :cond_226
    invoke-virtual {p0, v2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setMccMnc(ILjava/lang/String;)V

    goto :goto_22f

    .line 1561
    :cond_22a
    const-string v0, "updateSubscription: mcc/mnc is empty"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    .line 1564
    :goto_22f
    invoke-static {p1}, Landroid/telephony/TelephonyManager;->getSimCountryIsoForPhone(I)Ljava/lang/String;

    move-result-object v0

    .line 1566
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_23d

    .line 1567
    invoke-virtual {p0, v2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setCountryIso(ILjava/lang/String;)V

    goto :goto_242

    .line 1569
    :cond_23d
    const-string v0, "updateSubscription: sim country iso is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    .line 1572
    :goto_242
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getLine1Number()Ljava/lang/String;

    move-result-object v0

    .line 1573
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_253

    .line 1574
    invoke-virtual {p0, v0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDisplayNumber(Ljava/lang/String;I)I

    .line 1577
    :cond_253
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 1578
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_264

    .line 1580
    iget-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v3, v2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setImsi(ILjava/lang/String;)V

    .line 1583
    :cond_264
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    if-eqz v0, :cond_291

    .line 1585
    invoke-virtual {v0}, Lcom/android/internal/telephony/IccCard;->getIccRecords()Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v0

    if-eqz v0, :cond_28b

    .line 1587
    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/IccRecords;->getEhplmns()[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_27f

    .line 1589
    iget-object v5, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v5, v2, v3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setEhplmns(I[Ljava/lang/String;)V

    .line 1591
    :cond_27f
    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/IccRecords;->getPlmnsFromHplmnActRecord()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_296

    .line 1593
    iget-object v3, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v3, v2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setHplmns(I[Ljava/lang/String;)V

    goto :goto_296

    .line 1596
    :cond_28b
    const-string v0, "updateSubscription: ICC records are not available."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    goto :goto_296

    .line 1599
    :cond_291
    const-string v0, "updateSubscription: ICC card is not available."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->loge(Ljava/lang/String;)V

    .line 1603
    :cond_296
    :goto_296
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->onHandleSimLoaded(I)V

    .line 1607
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v3, Landroid/telephony/SubscriptionManager;->SIM_INFO_BACKUP_AND_RESTORE_CONTENT_URI:Landroid/net/Uri;

    const-string v5, "restoreSimSpecificSettings"

    invoke-virtual {v0, v3, v5, v1, v4}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_2ca

    .line 1611
    const-string v1, "restoreSimSpecificSettingsDatabaseUpdated"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2ca

    .line 1613
    const-string v0, "Sim specific settings changed the database."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 1614
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->reloadDatabaseSync()V

    .line 1615
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->backupAndRestoreForEnable2g()Z

    move-result v0

    if-eqz v0, :cond_2ca

    .line 1616
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1617
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->loadAllowedNetworksFromSubscriptionDatabase()V

    .line 1622
    :cond_2ca
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSubscription: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 1623
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1622
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    goto :goto_318

    .line 1625
    :cond_2e5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSubscription: No ICCID available for phone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1626
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1627
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->slotMappingToString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->logl(Ljava/lang/String;)V

    .line 1631
    :cond_318
    :goto_318
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->areAllSubscriptionsLoaded()Z

    move-result v0

    if-eqz v0, :cond_32a

    .line 1632
    const-string v0, "Notify all subscriptions loaded."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1633
    invoke-static {}, Lcom/android/internal/telephony/MultiSimSettingController;->getInstance()Lcom/android/internal/telephony/MultiSimSettingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/MultiSimSettingController;->notifyAllSubscriptionLoaded()V

    .line 1636
    :cond_32a
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateGroupDisabled()V

    .line 1637
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateDefaultSubId()V

    .line 1639
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_356

    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mSlotIndexToSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$SubscriptionMap;

    .line 1640
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->isEsimBootStrapProvisioningActiveForSubId(I)Z

    move-result p1

    if-eqz p1, :cond_356

    .line 1641
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->startEsimBootstrapTimer()V

    goto :goto_359

    .line 1643
    :cond_356
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->cancelEsimBootstrapTimer()V

    :goto_359
    return-void
.end method

.method public blacklist updateSubscriptionByCarrierConfig(ILjava/lang/String;Landroid/os/PersistableBundle;Ljava/lang/Runnable;)V
    .registers 13
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/os/PersistableBundle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Ljava/lang/Runnable;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1736
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->mHandler:Landroid/os/Handler;

    new-instance v7, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda27;

    move-object v1, v7

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$$ExternalSyntheticLambda27;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionManagerService;ILjava/lang/String;Landroid/os/PersistableBundle;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
