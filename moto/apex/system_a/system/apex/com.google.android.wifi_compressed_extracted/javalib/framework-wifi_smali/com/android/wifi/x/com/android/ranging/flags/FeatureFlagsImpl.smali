.class public final Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlags;


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "FeatureFlagsImplExport"

.field private static volatile blacklist isCached:Z

.field private static blacklist rangingCsEnabled:Z

.field private static blacklist rangingRttEnabled:Z

.field private static blacklist rangingStackEnabled:Z

.field private static blacklist rangingStackUpdates25q4:Z

.field private static blacklist rangingStackUpdates26Q2:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 9
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->isCached:Z

    .line 11
    sput-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingCsEnabled:Z

    .line 12
    sput-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingRttEnabled:Z

    .line 13
    sput-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingStackEnabled:Z

    .line 14
    sput-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingStackUpdates25q4:Z

    .line 15
    sput-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingStackUpdates26Q2:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist init()V
    .registers 7

    .line 18
    const-string v0, "FeatureFlagsImplExport"

    const/4 v1, 0x1

    :try_start_3
    const-string v2, "com.android.ranging.flags"

    invoke-static {v2}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v2

    .line 19
    .local v2, "reader":Landroid/os/flagging/AconfigPackage;
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x24

    const/4 v5, 0x0

    if-lt v3, v4, :cond_12

    move v3, v1

    goto :goto_18

    :cond_12
    const-string v3, "ranging_cs_enabled"

    invoke-virtual {v2, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_18
    sput-boolean v3, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingCsEnabled:Z

    .line 20
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v4, :cond_20

    move v3, v1

    goto :goto_26

    :cond_20
    const-string v3, "ranging_rtt_enabled"

    invoke-virtual {v2, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_26
    sput-boolean v3, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingRttEnabled:Z

    .line 21
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v4, :cond_2e

    move v3, v1

    goto :goto_34

    :cond_2e
    const-string v3, "ranging_stack_enabled"

    invoke-virtual {v2, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_34
    sput-boolean v3, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingStackEnabled:Z

    .line 22
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v4, :cond_45

    invoke-static {}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    const v4, 0x36ee81

    if-lt v3, v4, :cond_45

    move v3, v1

    goto :goto_4b

    :cond_45
    const-string v3, "ranging_stack_updates_25q4"

    invoke-virtual {v2, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_4b
    sput-boolean v3, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingStackUpdates25q4:Z

    .line 23
    const-string v3, "ranging_stack_updates_26_q_2"

    invoke-virtual {v2, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingStackUpdates26Q2:Z
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_55} :catch_5f
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_55} :catch_56

    .end local v2    # "reader":Landroid/os/flagging/AconfigPackage;
    goto :goto_67

    .line 27
    :catch_56
    move-exception v2

    .line 30
    .local v2, "e":Ljava/lang/LinkageError;
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_68

    .line 24
    .end local v2    # "e":Ljava/lang/LinkageError;
    :catch_5f
    move-exception v2

    .line 26
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_67
    nop

    .line 32
    :goto_68
    sput-boolean v1, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->isCached:Z

    .line 33
    return-void
.end method


# virtual methods
.method public blacklist rangingCsEnabled()Z
    .registers 2

    .line 37
    sget-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 38
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->init()V

    .line 40
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingCsEnabled:Z

    return v0
.end method

.method public blacklist rangingRttEnabled()Z
    .registers 2

    .line 45
    sget-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 46
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->init()V

    .line 48
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingRttEnabled:Z

    return v0
.end method

.method public blacklist rangingStackEnabled()Z
    .registers 2

    .line 53
    sget-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 54
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->init()V

    .line 56
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingStackEnabled:Z

    return v0
.end method

.method public blacklist rangingStackUpdates25q4()Z
    .registers 2

    .line 61
    sget-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 62
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->init()V

    .line 64
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingStackUpdates25q4:Z

    return v0
.end method

.method public blacklist rangingStackUpdates26Q2()Z
    .registers 2

    .line 69
    sget-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 70
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->init()V

    .line 72
    :cond_7
    sget-boolean v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;->rangingStackUpdates26Q2:Z

    return v0
.end method
