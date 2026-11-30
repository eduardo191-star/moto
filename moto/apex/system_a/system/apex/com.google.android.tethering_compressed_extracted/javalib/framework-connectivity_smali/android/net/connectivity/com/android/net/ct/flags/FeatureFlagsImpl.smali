.class public final Landroid/net/connectivity/com/android/net/ct/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Landroid/net/connectivity/com/android/net/ct/flags/FeatureFlags;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist certificateTransparencyJob()Z
    .registers 2

    .line 9
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist certificateTransparencyService()Z
    .registers 2

    .line 15
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist flatbuffersLogList()Z
    .registers 2

    .line 21
    const/4 v0, 0x0

    return v0
.end method
