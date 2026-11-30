.class public Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Key;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "ClatEgress4Key.java"


# instance fields
.field public final iif:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final local4:Ljava/net/Inet4Address;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Ipv4Address:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(ILjava/net/Inet4Address;)V
    .registers 3

    .line 33
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 34
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Key;->iif:I

    .line 35
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/ClatEgress4Key;->local4:Ljava/net/Inet4Address;

    return-void
.end method
