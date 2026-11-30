.class public final Lcom/android/x/ranging/com/android/ranging/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Lcom/android/x/ranging/com/android/ranging/flags/FeatureFlags; = null

.field public static final blacklist FLAG_RANGING_CS_ENABLED:Ljava/lang/String; = "com.android.x.ranging.com.android.ranging.flags.ranging_cs_enabled"

.field public static final blacklist FLAG_RANGING_RTT_ENABLED:Ljava/lang/String; = "com.android.x.ranging.com.android.ranging.flags.ranging_rtt_enabled"

.field public static final blacklist FLAG_RANGING_STACK_ENABLED:Ljava/lang/String; = "com.android.x.ranging.com.android.ranging.flags.ranging_stack_enabled"

.field public static final blacklist FLAG_RANGING_STACK_UPDATES_25Q4:Ljava/lang/String; = "com.android.x.ranging.com.android.ranging.flags.ranging_stack_updates_25q4"

.field public static final blacklist FLAG_RANGING_STACK_UPDATES_26_Q_2:Ljava/lang/String; = "com.android.x.ranging.com.android.ranging.flags.ranging_stack_updates_26_q_2"

.field public static final blacklist FLAG_RANGING_TECHNOLOGY_TRANSITIONING:Ljava/lang/String; = "com.android.x.ranging.com.android.ranging.flags.ranging_technology_transitioning"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 56
    new-instance v0, Lcom/android/x/ranging/com/android/ranging/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/x/ranging/com/android/ranging/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/x/ranging/com/android/ranging/flags/Flags;->FEATURE_FLAGS:Lcom/android/x/ranging/com/android/ranging/flags/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist rangingCsEnabled()Z
    .registers 1

    .line 23
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist rangingRttEnabled()Z
    .registers 1

    .line 29
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist rangingStackEnabled()Z
    .registers 1

    .line 35
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist rangingStackUpdates25q4()Z
    .registers 1

    .line 41
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist rangingStackUpdates26Q2()Z
    .registers 1

    .line 47
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist rangingTechnologyTransitioning()Z
    .registers 1

    .line 53
    const/4 v0, 0x1

    return v0
.end method
