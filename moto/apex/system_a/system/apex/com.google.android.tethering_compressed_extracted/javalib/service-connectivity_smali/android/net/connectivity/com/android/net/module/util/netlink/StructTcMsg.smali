.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructTcMsg;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructTcMsg.java"


# static fields
.field public static final STRUCT_SIZE:I = 0x14


# instance fields
.field public final family:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        padding = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final handle:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final ifindex:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final info:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final parent:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(SIIII)V
    .registers 6

    .line 51
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 52
    iput-short p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructTcMsg;->family:S

    .line 53
    iput p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructTcMsg;->ifindex:I

    int-to-long p1, p3

    .line 54
    iput-wide p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructTcMsg;->handle:J

    int-to-long p1, p4

    .line 55
    iput-wide p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructTcMsg;->parent:J

    int-to-long p1, p5

    .line 56
    iput-wide p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructTcMsg;->info:J

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructTcMsg;
    .registers 3

    .line 68
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x14

    if-ge v0, v1, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 71
    :cond_a
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructTcMsg;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructTcMsg;

    return-object p0
.end method


# virtual methods
.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 2

    .line 79
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    return-void
.end method
