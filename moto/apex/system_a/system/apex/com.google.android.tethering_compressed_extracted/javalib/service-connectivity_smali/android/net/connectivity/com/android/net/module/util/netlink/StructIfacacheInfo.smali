.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructIfacacheInfo.java"


# static fields
.field public static final STRUCT_SIZE:I = 0x10


# instance fields
.field public final cstamp:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final preferred:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final tstamp:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final valid:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method constructor <init>(JJJJ)V
    .registers 9

    .line 50
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 51
    iput-wide p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;->preferred:J

    .line 52
    iput-wide p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;->valid:J

    .line 53
    iput-wide p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;->cstamp:J

    .line 54
    iput-wide p7, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;->tstamp:J

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;
    .registers 3

    .line 66
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x10

    if-ge v0, v1, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 69
    :cond_a
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfacacheInfo;

    return-object p0
.end method


# virtual methods
.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 2

    .line 77
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    return-void
.end method
