.class public Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo;
.super Ljava/lang/Object;
.source "VersionInfo.java"


# static fields
.field private static blacklist sIsLocalBuildForTesting:Ljava/lang/Boolean;

.field private static blacklist sIsOfficialBuildForTesting:Ljava/lang/Boolean;

.field private static blacklist sIsStableBuildForTesting:Ljava/lang/Boolean;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getBuildVersion()I
    .registers 1

    .line 100
    const/16 v0, 0x1d4c

    return v0
.end method

.method public static blacklist getChannelString()Ljava/lang/String;
    .registers 1

    .line 65
    const/4 v0, 0x0

    packed-switch v0, :pswitch_data_14

    .line 70
    const-string v0, "default"

    goto :goto_12

    .line 66
    :pswitch_7
    const-string v0, "stable"

    goto :goto_12

    .line 67
    :pswitch_a
    const-string v0, "beta"

    goto :goto_12

    .line 68
    :pswitch_d
    const-string v0, "dev"

    goto :goto_12

    .line 69
    :pswitch_10
    const-string v0, "canary"

    .line 65
    :goto_12
    return-object v0

    nop

    :pswitch_data_14
    .packed-switch 0x1
        :pswitch_10
        :pswitch_d
        :pswitch_a
        :pswitch_7
    .end packed-switch
.end method

.method public static blacklist getProductMajorVersion()I
    .registers 1

    .line 93
    const/16 v0, 0x90

    return v0
.end method

.method public static blacklist getProductVersion()Ljava/lang/String;
    .registers 1

    .line 86
    const-string v0, "144.0.7500.8"

    return-object v0
.end method

.method public static blacklist isBetaBuild()Z
    .registers 1

    .line 47
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist isCanaryBuild()Z
    .registers 1

    .line 33
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist isDevBuild()Z
    .registers 1

    .line 40
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist isLocalBuild()Z
    .registers 1

    .line 25
    sget-object v0, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo;->sIsLocalBuildForTesting:Ljava/lang/Boolean;

    if-eqz v0, :cond_b

    sget-object v0, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo;->sIsLocalBuildForTesting:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 26
    :cond_b
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist isOfficialBuild()Z
    .registers 1

    .line 78
    sget-object v0, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo;->sIsOfficialBuildForTesting:Ljava/lang/Boolean;

    if-eqz v0, :cond_b

    sget-object v0, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo;->sIsOfficialBuildForTesting:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 79
    :cond_b
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist isStableBuild()Z
    .registers 1

    .line 54
    sget-object v0, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo;->sIsStableBuildForTesting:Ljava/lang/Boolean;

    if-eqz v0, :cond_b

    sget-object v0, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo;->sIsStableBuildForTesting:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 55
    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic blacklist lambda$setOverridesForTesting$0()V
    .registers 1

    .line 109
    const/4 v0, 0x0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo;->sIsOfficialBuildForTesting:Ljava/lang/Boolean;

    .line 110
    sput-object v0, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo;->sIsStableBuildForTesting:Ljava/lang/Boolean;

    .line 111
    sput-object v0, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo;->sIsLocalBuildForTesting:Ljava/lang/Boolean;

    .line 112
    return-void
.end method

.method public static blacklist setOverridesForTesting(Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)V
    .registers 4
    .param p0, "official"    # Ljava/lang/Boolean;
    .param p1, "stable"    # Ljava/lang/Boolean;
    .param p2, "local"    # Ljava/lang/Boolean;

    .line 104
    sput-object p0, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo;->sIsOfficialBuildForTesting:Ljava/lang/Boolean;

    .line 105
    sput-object p1, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo;->sIsStableBuildForTesting:Ljava/lang/Boolean;

    .line 106
    sput-object p2, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo;->sIsLocalBuildForTesting:Ljava/lang/Boolean;

    .line 107
    new-instance v0, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/version_info/VersionInfo$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 113
    return-void
.end method
