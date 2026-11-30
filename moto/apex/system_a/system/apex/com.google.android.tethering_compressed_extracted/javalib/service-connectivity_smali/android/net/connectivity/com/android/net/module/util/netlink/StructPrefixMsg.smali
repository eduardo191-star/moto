.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructPrefixMsg.java"


# static fields
.field public static final STRUCT_SIZE:I = 0xc


# instance fields
.field public final prefix_family:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        padding = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final prefix_flags:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x4
        padding = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final prefix_ifindex:I
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->S32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final prefix_len:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x3
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final prefix_type:S
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x2
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U8:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(SISSS)V
    .registers 6

    .line 62
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 63
    iput-short p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;->prefix_family:S

    .line 64
    iput p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;->prefix_ifindex:I

    .line 65
    iput-short p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;->prefix_type:S

    .line 66
    iput-short p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;->prefix_len:S

    .line 67
    iput-short p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;->prefix_flags:S

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;
    .registers 4

    .line 78
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0xc

    if-lt v0, v1, :cond_11

    .line 84
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixMsg;

    return-object p0

    .line 79
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 80
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    .line 79
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid bytebuffer remaining size "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 80
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "for prefix_msg struct."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 2

    .line 92
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    return-void
.end method
