.class public Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "IngressDiscardValue.java"


# instance fields
.field public final iif1:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final iif2:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 30
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 31
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;->iif1:I

    .line 32
    iput p2, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/IngressDiscardValue;->iif2:I

    return-void
.end method
