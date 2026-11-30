.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;
.super Ljava/lang/Object;
.source "StructNfGenMsg.java"


# instance fields
.field public final nfgen_family:B

.field public final res_id:S

.field public final version:B


# direct methods
.method public constructor <init>(BBS)V
    .registers 4

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-byte p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;->nfgen_family:B

    .line 68
    iput-byte p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;->version:B

    .line 69
    iput-short p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;->res_id:S

    return-void
.end method

.method private static hasAvailableSpace(Ljava/nio/ByteBuffer;)Z
    .registers 2

    .line 92
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    const/4 v0, 0x4

    if-lt p0, v0, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;
    .registers 5

    .line 51
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;->hasAvailableSpace(Ljava/nio/ByteBuffer;)Z

    move-result v0

    if-nez v0, :cond_b

    const/4 p0, 0x0

    return-object p0

    .line 55
    :cond_b
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    .line 56
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 58
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v2

    .line 59
    sget-object v3, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 60
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    .line 61
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 63
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;

    invoke-direct {p0, v0, v1, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;-><init>(BBS)V

    return-object p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    .line 97
    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;->nfgen_family:B

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->stringForAddressFamily(I)Ljava/lang/String;

    move-result-object v0

    .line 99
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NfGenMsg{ nfgen_family{"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}, version{"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;->version:B

    .line 101
    invoke-static {v0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "}, res_id{"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;->res_id:S

    .line 102
    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "} }"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
