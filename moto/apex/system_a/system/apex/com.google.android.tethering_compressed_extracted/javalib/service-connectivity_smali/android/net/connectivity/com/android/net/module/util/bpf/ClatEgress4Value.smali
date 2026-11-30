.class public Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "ClatEgress4Value.java"


# instance fields
.field public final bytes:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x5
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U63:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final local6:Ljava/net/Inet6Address;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Ipv6Address:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final oif:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final oifIsEthernet:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        padding = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final packets:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U63:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final pfx96:Ljava/net/Inet6Address;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Ipv6Address:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(ILjava/net/Inet6Address;Ljava/net/Inet6Address;S)V
    .registers 14

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 57
    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;-><init>(ILjava/net/Inet6Address;Ljava/net/Inet6Address;SJJ)V

    return-void
.end method

.method public constructor <init>(ILjava/net/Inet6Address;Ljava/net/Inet6Address;SJJ)V
    .registers 9

    .line 46
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 47
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;->oif:I

    .line 48
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;->local6:Ljava/net/Inet6Address;

    .line 49
    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;->pfx96:Ljava/net/Inet6Address;

    .line 50
    iput-short p4, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;->oifIsEthernet:S

    .line 51
    iput-wide p5, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;->packets:J

    .line 52
    iput-wide p7, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Value;->bytes:J

    return-void
.end method
