.class public Landroid/net/connectivity/com/android/server/IpSecService$Dependencies;
.super Ljava/lang/Object;
.source "IpSecService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/IpSecService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getIpSecXfrmController()Landroid/net/connectivity/com/android/server/IpSecXfrmController;
    .registers 1

    .line 161
    new-instance p0, Landroid/net/connectivity/com/android/server/IpSecXfrmController;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/IpSecXfrmController;-><init>()V

    return-object p0
.end method

.method public getNetdInstance(Landroid/content/Context;)Landroid/net/connectivity/android/net/INetd;
    .registers 2

    .line 151
    const-string p0, "netd"

    .line 152
    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/IBinder;

    .line 151
    invoke-static {p0}, Landroid/net/connectivity/android/net/INetd$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/INetd;

    move-result-object p0

    if-eqz p0, :cond_f

    return-object p0

    .line 154
    :cond_f
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Failed to Get Netd Instance"

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
