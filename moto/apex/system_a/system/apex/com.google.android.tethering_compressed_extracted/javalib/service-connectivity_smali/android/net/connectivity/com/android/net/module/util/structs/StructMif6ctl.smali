.class public Landroid/net/connectivity/com/android/net/module/util/structs/StructMif6ctl;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructMif6ctl.java"


# instance fields
.field public final mif6cFlags:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final mif6cMifi:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final mif6cPifi:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final vifcRateLimit:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        padding = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final vifcThreshold:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(ISSIJ)V
    .registers 7

    .line 38
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 39
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMif6ctl;->mif6cMifi:I

    .line 40
    iput-short p2, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMif6ctl;->mif6cFlags:S

    .line 41
    iput-short p3, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMif6ctl;->vifcThreshold:S

    .line 42
    iput p4, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMif6ctl;->mif6cPifi:I

    .line 43
    iput-wide p5, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMif6ctl;->vifcRateLimit:J

    return-void
.end method
