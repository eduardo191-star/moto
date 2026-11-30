.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructRtMsg.java"


# static fields
.field public static final STRUCT_SIZE:I = 0xc


# instance fields
.field public final dstLen:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final family:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final flags:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x8
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final protocol:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x5
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final scope:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x6
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final srcLen:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final table:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final tos:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final type:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x7
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(SSSSSSSSJ)V
    .registers 11

    .line 63
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 64
    iput-short p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->family:S

    .line 65
    iput-short p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->dstLen:S

    .line 66
    iput-short p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->srcLen:S

    .line 67
    iput-short p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->tos:S

    .line 68
    iput-short p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->table:S

    .line 69
    iput-short p6, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->protocol:S

    .line 70
    iput-short p7, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->scope:S

    .line 71
    iput-short p8, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->type:S

    .line 72
    iput-wide p9, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;->flags:J

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;
    .registers 3

    .line 84
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0xc

    if-ge v0, v1, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 87
    :cond_a
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtMsg;

    return-object p0
.end method


# virtual methods
.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 2

    .line 95
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    return-void
.end method
