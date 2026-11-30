.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructIfaddrMsg.java"


# static fields
.field public static final STRUCT_SIZE:I = 0x8


# instance fields
.field public final family:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final flags:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final index:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final prefixLen:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final scope:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(SSSSI)V
    .registers 6

    .line 52
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 53
    iput-short p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;->family:S

    .line 54
    iput-short p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;->prefixLen:S

    .line 55
    iput-short p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;->flags:S

    .line 56
    iput-short p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;->scope:S

    .line 57
    iput p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;->index:I

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;
    .registers 3

    .line 69
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x8

    if-ge v0, v1, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 72
    :cond_a
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfaddrMsg;

    return-object p0
.end method


# virtual methods
.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 2

    .line 80
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    return-void
.end method
