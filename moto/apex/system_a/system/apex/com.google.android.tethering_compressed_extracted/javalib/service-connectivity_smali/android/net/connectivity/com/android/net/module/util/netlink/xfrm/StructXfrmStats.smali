.class public Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmStats;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructXfrmStats.java"


# static fields
.field public static final STRUCT_SIZE:I = 0xc


# instance fields
.field public final integrityFailed:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final replay:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final replayWindow:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 8

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v1, 0x0

    move-object v0, p0

    .line 59
    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmStats;-><init>(JJJ)V

    return-void
.end method

.method public constructor <init>(JJJ)V
    .registers 7

    .line 51
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 52
    iput-wide p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmStats;->replayWindow:J

    .line 53
    iput-wide p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmStats;->replay:J

    .line 54
    iput-wide p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmStats;->integrityFailed:J

    return-void
.end method
