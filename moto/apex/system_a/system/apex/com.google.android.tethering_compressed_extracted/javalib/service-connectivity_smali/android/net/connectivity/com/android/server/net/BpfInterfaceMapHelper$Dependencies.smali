.class public Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper$Dependencies;
.super Ljava/lang/Object;
.source "BpfInterfaceMapHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterfaceMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 5

    .line 59
    :try_start_0
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_iface_index_name_map"

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const-class v2, Landroid/net/connectivity/com/android/server/net/InterfaceMapValue;

    const/16 v3, 0x8

    invoke-direct {p0, v0, v3, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;)V
    :try_end_d
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_d} :catch_e

    return-object p0

    :catch_e
    move-exception p0

    .line 62
    invoke-static {}, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot create interface map: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method
