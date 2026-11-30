.class public Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$Dependencies;
.super Ljava/lang/Object;
.source "KeepaliveTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 971
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createConnectivityResources(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;
    .registers 2

    .line 990
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    return-object p0
.end method

.method public getSupportedKeepalives(Landroid/content/Context;)[I
    .registers 2

    .line 982
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveResourceUtil;->getSupportedKeepalives(Landroid/content/Context;)[I

    move-result-object p0

    return-object p0
.end method

.method public isAddressTranslationEnabled(Landroid/content/Context;)Z
    .registers 4

    const-wide v0, 0x201451b8a0L

    .line 1003
    invoke-static {p1, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isFeatureSupported(Landroid/content/Context;J)Z

    move-result p0

    if-eqz p0, :cond_15

    const-string p0, "disable_clat_address_translate"

    .line 1004
    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method
