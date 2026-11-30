.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixCacheInfo;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructPrefixCacheInfo.java"


# static fields
.field public static final STRUCT_SIZE:I = 0x8


# instance fields
.field public final preferred_time:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field

.field public final valid_time:J
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        order = 0x1
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->U32:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method constructor <init>(JJ)V
    .registers 5

    .line 47
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 48
    iput-wide p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixCacheInfo;->preferred_time:J

    .line 49
    iput-wide p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixCacheInfo;->valid_time:J

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixCacheInfo;
    .registers 4

    .line 61
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_11

    .line 67
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixCacheInfo;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructPrefixCacheInfo;

    return-object p0

    .line 62
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 63
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    .line 62
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid bytebuffer remaining size "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 63
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " for prefix_cacheinfo attribute"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 2

    .line 75
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    return-void
.end method
