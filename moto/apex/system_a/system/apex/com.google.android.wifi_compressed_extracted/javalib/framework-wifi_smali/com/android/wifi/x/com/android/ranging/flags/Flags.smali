.class public final Lcom/android/wifi/x/com/android/ranging/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlags; = null

.field public static final blacklist FLAG_RANGING_CS_ENABLED:Ljava/lang/String; = "com.android.ranging.flags.ranging_cs_enabled"

.field public static final blacklist FLAG_RANGING_RTT_ENABLED:Ljava/lang/String; = "com.android.ranging.flags.ranging_rtt_enabled"

.field public static final blacklist FLAG_RANGING_STACK_ENABLED:Ljava/lang/String; = "com.android.ranging.flags.ranging_stack_enabled"

.field public static final blacklist FLAG_RANGING_STACK_UPDATES_25Q4:Ljava/lang/String; = "com.android.ranging.flags.ranging_stack_updates_25q4"

.field public static final blacklist FLAG_RANGING_STACK_UPDATES_26_Q_2:Ljava/lang/String; = "com.android.ranging.flags.ranging_stack_updates_26_q_2"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 50
    new-instance v0, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/wifi/x/com/android/ranging/flags/Flags;->FEATURE_FLAGS:Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist rangingCsEnabled()Z
    .registers 2

    .line 19
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    .line 20
    const/4 v0, 0x1

    return v0

    .line 22
    :cond_8
    sget-object v0, Lcom/android/wifi/x/com/android/ranging/flags/Flags;->FEATURE_FLAGS:Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlags;->rangingCsEnabled()Z

    move-result v0

    return v0
.end method

.method public static blacklist rangingRttEnabled()Z
    .registers 2

    .line 26
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    .line 27
    const/4 v0, 0x1

    return v0

    .line 29
    :cond_8
    sget-object v0, Lcom/android/wifi/x/com/android/ranging/flags/Flags;->FEATURE_FLAGS:Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlags;->rangingRttEnabled()Z

    move-result v0

    return v0
.end method

.method public static blacklist rangingStackEnabled()Z
    .registers 2

    .line 33
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    .line 34
    const/4 v0, 0x1

    return v0

    .line 36
    :cond_8
    sget-object v0, Lcom/android/wifi/x/com/android/ranging/flags/Flags;->FEATURE_FLAGS:Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlags;->rangingStackEnabled()Z

    move-result v0

    return v0
.end method

.method public static blacklist rangingStackUpdates25q4()Z
    .registers 2

    .line 40
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    .line 41
    const/4 v0, 0x1

    return v0

    .line 43
    :cond_11
    sget-object v0, Lcom/android/wifi/x/com/android/ranging/flags/Flags;->FEATURE_FLAGS:Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlags;->rangingStackUpdates25q4()Z

    move-result v0

    return v0
.end method

.method public static blacklist rangingStackUpdates26Q2()Z
    .registers 1

    .line 47
    sget-object v0, Lcom/android/wifi/x/com/android/ranging/flags/Flags;->FEATURE_FLAGS:Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/wifi/x/com/android/ranging/flags/FeatureFlags;->rangingStackUpdates26Q2()Z

    move-result v0

    return v0
.end method
