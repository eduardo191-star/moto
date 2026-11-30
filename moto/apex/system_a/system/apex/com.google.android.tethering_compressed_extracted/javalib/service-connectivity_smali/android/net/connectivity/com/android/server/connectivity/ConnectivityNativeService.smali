.class public Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;
.super Landroid/net/connectivity/aidl/ConnectivityNative$Stub;
.source "ConnectivityNativeService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService$Dependencies;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mBpfBlockedPortsMap:Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;

.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 43
    const-class v0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 83
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService$Dependencies;-><init>()V

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;-><init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService$Dependencies;)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService$Dependencies;)V
    .registers 3

    .line 87
    invoke-direct {p0}, Landroid/net/connectivity/aidl/ConnectivityNative$Stub;-><init>()V

    .line 88
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->mContext:Landroid/content/Context;

    .line 89
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService$Dependencies;->getBlockPortsMap()Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->mBpfBlockedPortsMap:Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;

    return-void
.end method

.method private enforceBlockPortPermission()V
    .registers 3

    .line 71
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    if-eqz v0, :cond_14

    const/16 v1, 0x3e9

    if-ne v0, v1, :cond_f

    goto :goto_14

    .line 73
    :cond_f
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->mContext:Landroid/content/Context;

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermission(Landroid/content/Context;)V

    :cond_14
    :goto_14
    return-void
.end method

.method private ensureValidPortNumber(I)V
    .registers 2

    if-ltz p1, :cond_8

    const p0, 0xffff

    if-gt p1, p0, :cond_8

    return-void

    .line 78
    :cond_8
    const-string p0, "Invalid port number "

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public blockPortForBind(I)V
    .registers 3

    .line 94
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->enforceBlockPortPermission()V

    .line 95
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->ensureValidPortNumber(I)V

    .line 97
    :try_start_6
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->mBpfBlockedPortsMap:Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->set(I)V
    :try_end_b
    .catch Landroid/system/ErrnoException; {:try_start_6 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p0

    .line 99
    new-instance p1, Landroid/os/ServiceSpecificException;

    iget v0, p0, Landroid/system/ErrnoException;->errno:I

    invoke-virtual {p0}, Landroid/system/ErrnoException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw p1
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 147
    const-string p0, "037b467eb02b172a3161e11bbc3dd691aebb5fce"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getPortsBlockedForBind()[I
    .registers 7

    .line 127
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->enforceBlockPortPermission()V

    .line 129
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_9
    const v2, 0xffff

    if-gt v1, v2, :cond_35

    .line 132
    :try_start_e
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->mBpfBlockedPortsMap:Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;

    invoke-virtual {v2, v1}, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->get(I)Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1d
    .catch Landroid/system/ErrnoException; {:try_start_e .. :try_end_1d} :catch_1e

    goto :goto_32

    :catch_1e
    move-exception v2

    .line 134
    sget-object v3, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Failed to get index "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_32
    :goto_32
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 137
    :cond_35
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object p0

    return-object p0
.end method

.method public unblockAllPortsForBind()V
    .registers 5

    .line 117
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->enforceBlockPortPermission()V

    .line 119
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->mBpfBlockedPortsMap:Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->clear()V
    :try_end_8
    .catch Landroid/system/ErrnoException; {:try_start_3 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception p0

    .line 121
    new-instance v0, Landroid/os/ServiceSpecificException;

    iget v1, p0, Landroid/system/ErrnoException;->errno:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Could not clear map: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw v0
.end method

.method public unblockPortForBind(I)V
    .registers 6

    .line 105
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->enforceBlockPortPermission()V

    .line 106
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->ensureValidPortNumber(I)V

    .line 108
    :try_start_6
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;->mBpfBlockedPortsMap:Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->unset(I)V
    :try_end_b
    .catch Landroid/system/ErrnoException; {:try_start_6 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p0

    .line 110
    new-instance v0, Landroid/os/ServiceSpecificException;

    iget v1, p0, Landroid/system/ErrnoException;->errno:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Could not unset bitmap value for (port: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "): "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw v0
.end method
