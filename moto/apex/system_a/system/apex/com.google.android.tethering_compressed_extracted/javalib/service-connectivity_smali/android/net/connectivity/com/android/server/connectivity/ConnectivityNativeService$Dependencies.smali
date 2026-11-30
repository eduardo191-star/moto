.class public Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService$Dependencies;
.super Ljava/lang/Object;
.source "ConnectivityNativeService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/ConnectivityNativeService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBlockPortsMap()Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;
    .registers 4

    .line 62
    :try_start_0
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;

    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_blocked_ports_map"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_7} :catch_8

    return-object p0

    :catch_8
    move-exception p0

    .line 64
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to create blocked ports map: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
