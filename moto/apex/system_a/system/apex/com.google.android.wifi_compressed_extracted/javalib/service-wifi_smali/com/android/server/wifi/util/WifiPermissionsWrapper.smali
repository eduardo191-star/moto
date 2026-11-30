.class public Lcom/android/server/wifi/util/WifiPermissionsWrapper;
.super Ljava/lang/Object;
.source "WifiPermissionsWrapper.java"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getCurrentUser()I
    .registers 1

    .line 35
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result p0

    return p0
.end method

.method public getOverrideWifiConfigPermission(I)I
    .registers 3

    const/4 v0, -0x1

    .line 76
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getOverrideWifiConfigPermission(II)I

    move-result p0

    return p0
.end method

.method public getOverrideWifiConfigPermission(II)I
    .registers 4

    .line 67
    const-string v0, "android.permission.OVERRIDE_WIFI_CONFIG"

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;II)I

    move-result p0

    return p0
.end method

.method public getUidPermission(Ljava/lang/String;I)I
    .registers 4

    const/4 v0, -0x1

    .line 56
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->getUidPermission(Ljava/lang/String;II)I

    move-result p0

    return p0
.end method

.method public getUidPermission(Ljava/lang/String;II)I
    .registers 4

    .line 47
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsWrapper;->mContext:Landroid/content/Context;

    invoke-virtual {p0, p1, p3, p2}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p0

    return p0
.end method
