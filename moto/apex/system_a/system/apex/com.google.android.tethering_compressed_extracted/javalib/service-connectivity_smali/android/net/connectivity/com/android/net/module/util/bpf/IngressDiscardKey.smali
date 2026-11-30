.class public Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardKey;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "IngressDiscardKey.java"


# instance fields
.field public final dstAddr:Ljava/net/InetAddress;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->IpAddress:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/net/InetAddress;)V
    .registers 2

    .line 28
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 29
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardKey;->dstAddr:Ljava/net/InetAddress;

    return-void
.end method
