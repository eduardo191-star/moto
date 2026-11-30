.class public Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;
.super Ljava/lang/Object;
.source "BpfInterfaceMapHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper$Dependencies;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BpfInterfaceMapHelper"


# instance fields
.field private final mIndexToIfaceBpfMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;


# direct methods
.method public static synthetic $r8$lambda$RrXMG3XHzT1Xa6brmBHnQiTJXxc(Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/server/net/InterfaceMapValue;)Ljava/lang/String;
    .registers 4

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ifaceIndex="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;->val:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " ifaceName="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/net/InterfaceMapValue;->getInterfaceNameString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 43
    new-instance v0, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper$Dependencies;-><init>()V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;-><init>(Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper$Dependencies;)V
    .registers 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper$Dependencies;->getInterfaceMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;->mIndexToIfaceBpfMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    return-void
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 5

    .line 89
    const-string v0, "BPF map status:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 90
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 91
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;->mIndexToIfaceBpfMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    const-string v1, "/sys/fs/bpf/netd_shared/map_netd_iface_index_name_map"

    const-string v2, "IfaceIndexNameMap"

    invoke-static {v0, p1, v2, v1}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMapStatus(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 94
    const-string v0, "BPF map content:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 95
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 96
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;->mIndexToIfaceBpfMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v0, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, p1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/util/function/BiFunction;)V

    .line 99
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    return-void
.end method

.method public getIfNameByIndex(I)Ljava/lang/String;
    .registers 6

    .line 71
    const-string v0, "No if name entry for index "

    const/4 v1, 0x0

    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;->mIndexToIfaceBpfMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {v2, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    invoke-interface {p0, v2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->getValue(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/net/InterfaceMapValue;

    if-nez p0, :cond_26

    .line 73
    sget-object p0, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :catch_24
    move-exception p0

    goto :goto_2b

    .line 76
    :cond_26
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/InterfaceMapValue;->getInterfaceNameString()Ljava/lang/String;

    move-result-object p0
    :try_end_2a
    .catch Landroid/system/ErrnoException; {:try_start_3 .. :try_end_2a} :catch_24

    return-object p0

    .line 78
    :goto_2b
    sget-object v0, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to get entry for index "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method
