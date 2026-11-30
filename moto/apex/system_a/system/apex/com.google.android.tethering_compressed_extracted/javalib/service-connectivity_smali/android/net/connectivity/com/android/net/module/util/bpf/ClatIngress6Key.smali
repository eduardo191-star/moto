.class public Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "ClatIngress6Key.java"


# instance fields
.field public final iif:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final local6:Ljava/net/Inet6Address;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Ipv6Address:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final pfx96:Ljava/net/Inet6Address;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Ipv6Address:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(ILjava/net/Inet6Address;Ljava/net/Inet6Address;)V
    .registers 4

    .line 36
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 37
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;->iif:I

    .line 38
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;->pfx96:Ljava/net/Inet6Address;

    .line 39
    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatIngress6Key;->local6:Ljava/net/Inet6Address;

    return-void
.end method
