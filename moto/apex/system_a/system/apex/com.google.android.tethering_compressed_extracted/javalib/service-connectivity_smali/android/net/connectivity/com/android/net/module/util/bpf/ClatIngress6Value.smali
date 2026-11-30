.class public Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "ClatIngress6Value.java"


# instance fields
.field public final bytes:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U63:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final local4:Ljava/net/Inet4Address;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Ipv4Address:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final oif:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final packets:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U63:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(ILjava/net/Inet4Address;)V
    .registers 10

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    .line 48
    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;-><init>(ILjava/net/Inet4Address;JJ)V

    return-void
.end method

.method public constructor <init>(ILjava/net/Inet4Address;JJ)V
    .registers 7

    .line 40
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 41
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;->oif:I

    .line 42
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;->local4:Ljava/net/Inet4Address;

    .line 43
    iput-wide p3, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;->packets:J

    .line 44
    iput-wide p5, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Value;->bytes:J

    return-void
.end method
