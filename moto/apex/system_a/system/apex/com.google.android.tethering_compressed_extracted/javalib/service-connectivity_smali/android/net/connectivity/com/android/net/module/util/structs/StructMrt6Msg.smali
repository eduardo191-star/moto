.class public Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructMrt6Msg.java"


# static fields
.field public static final MRT6MSG_NOCACHE:B = 0x1t


# instance fields
.field public final dst:Ljava/net/Inet6Address;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Ipv6Address:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final mbz:B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final mif:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        padding = 0x4
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U16:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final msgType:B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final src:Ljava/net/Inet6Address;
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->Ipv6Address:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(BBILjava/net/Inet6Address;Ljava/net/Inet6Address;)V
    .registers 6

    .line 39
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 40
    iput-byte p1, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;->mbz:B

    .line 41
    iput-byte p2, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;->msgType:B

    .line 42
    iput p3, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;->mif:I

    .line 43
    iput-object p4, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;->src:Ljava/net/Inet6Address;

    .line 44
    iput-object p5, p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;->dst:Ljava/net/Inet6Address;

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;
    .registers 2

    .line 48
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 49
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;

    return-object p0
.end method
