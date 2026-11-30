.class public final Lcom/motorola/server/security/frameworkproxy/OEMNetdProxy;
.super Ljava/lang/Object;
.source "OEMNetdProxy.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static enableBlocklistWithUnsecureNetIfName(Landroid/content/Context;ZLjava/lang/String;)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "enabled"    # Z
    .param p2, "ifName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    invoke-static {p0}, Lcom/motorola/server/security/frameworkproxy/OEMNetdProxy;->getINetd(Landroid/content/Context;)Landroid/net/INetd;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/security/frameworkproxy/OEMNetdProxy;->getIOEMNedService(Landroid/net/INetd;)Lcom/android/internal/net/IOemNetd;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/android/internal/net/IOemNetd;->enableBlocklistWithUnsecureNetIfName(ZLjava/lang/String;)V

    .line 25
    return-void
.end method

.method private static getINetd(Landroid/content/Context;)Landroid/net/INetd;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 32
    nop

    .line 33
    const-string v0, "netd"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 32
    invoke-static {v0}, Landroid/net/INetd$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/INetd;

    move-result-object v0

    return-object v0
.end method

.method private static getIOEMNedService(Landroid/net/INetd;)Lcom/android/internal/net/IOemNetd;
    .registers 2
    .param p0, "netd"    # Landroid/net/INetd;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 28
    invoke-interface {p0}, Landroid/net/INetd;->getOemNetd()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/net/IOemNetd$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/net/IOemNetd;

    move-result-object v0

    return-object v0
.end method

.method public static setUidBlockedOnUnsecureNet(Landroid/content/Context;ZI)V
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "blocked"    # Z
    .param p2, "uid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 20
    invoke-static {p0}, Lcom/motorola/server/security/frameworkproxy/OEMNetdProxy;->getINetd(Landroid/content/Context;)Landroid/net/INetd;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/security/frameworkproxy/OEMNetdProxy;->getIOEMNedService(Landroid/net/INetd;)Lcom/android/internal/net/IOemNetd;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/android/internal/net/IOemNetd;->setUidBlockedOnUnsecureNet(ZI)V

    .line 21
    return-void
.end method
