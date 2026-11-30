.class public Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "CookieTagMapValue.java"


# instance fields
.field public final tag:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final uid:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(IJ)V
    .registers 4

    .line 33
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 34
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;->uid:I

    .line 35
    iput-wide p2, p0, Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;->tag:J

    return-void
.end method
