.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructRtaCacheInfo.java"


# static fields
.field public static final STRUCT_SIZE:I = 0x20


# instance fields
.field public final clntref:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final error:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final expires:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final id:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x5
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final lastuse:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final ts:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x6
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final tsage:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x7
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final used:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method constructor <init>(JJIJJJJJ)V
    .registers 16

    .line 59
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 60
    iput-wide p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;->clntref:J

    .line 61
    iput-wide p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;->lastuse:J

    .line 62
    iput p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;->expires:I

    .line 63
    iput-wide p6, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;->error:J

    .line 64
    iput-wide p8, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;->used:J

    .line 65
    iput-wide p10, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;->id:J

    .line 66
    iput-wide p12, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;->ts:J

    .line 67
    iput-wide p14, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;->tsage:J

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;
    .registers 3

    .line 79
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x20

    if-ge v0, v1, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 82
    :cond_a
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructRtaCacheInfo;

    return-object p0
.end method


# virtual methods
.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 2

    .line 90
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    return-void
.end method
