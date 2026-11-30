.class public Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;
.super Ljava/lang/Object;
.source "StructXfrmReplayStateEsn.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;
    }
.end annotation


# instance fields
.field private final mBitmap:[B

.field private final mWithoutBitmap:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;[B)V
    .registers 3

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->mWithoutBitmap:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;

    .line 60
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->mBitmap:[B

    .line 61
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->validate()V

    return-void
.end method

.method static getSequenceNumber(JJ)J
    .registers 6

    const/16 v0, 0x8

    .line 144
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 145
    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    long-to-int p0, p0

    .line 146
    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    long-to-int p1, p2

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 147
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 149
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide p0

    return-wide p0
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;
    .registers 3

    .line 94
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;

    .line 95
    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 100
    :cond_c
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->-$$Nest$fgetmBmpLenInBytes(Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;)I

    move-result v1

    new-array v1, v1, [B

    .line 101
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 103
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;[B)V

    return-object p0
.end method

.method private validate()V
    .registers 5

    .line 81
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->mWithoutBitmap:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->-$$Nest$fgetmBmpLenInBytes(Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;)I

    move-result v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->mBitmap:[B

    array-length v1, v1

    if-ne v0, v1, :cond_c

    return-void

    .line 82
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->mWithoutBitmap:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->-$$Nest$fgetmBmpLenInBytes(Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;)I

    move-result v1

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->mBitmap:[B

    array-length p0, p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mWithoutBitmap.mBmpLenInBytes not aligned with bitmap. mWithoutBitmap.mBmpLenInBytes: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " bitmap.length "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getBitmap()[B
    .registers 1

    .line 119
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->mBitmap:[B

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public getRxSequenceNumber()J
    .registers 5

    .line 139
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->mWithoutBitmap:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;

    iget-wide v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->seqHi:J

    iget-wide v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->seq:J

    invoke-static {v0, v1, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->getSequenceNumber(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public getTxSequenceNumber()J
    .registers 5

    .line 134
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->mWithoutBitmap:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;

    iget-wide v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->oSeqHi:J

    iget-wide v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;->oSeq:J

    invoke-static {v0, v1, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->getSequenceNumber(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public writeToByteBuffer(Ljava/nio/ByteBuffer;)V
    .registers 3

    .line 108
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->mWithoutBitmap:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn$StructXfrmReplayStateEsnWithoutBitmap;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    .line 109
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->mBitmap:[B

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    return-void
.end method
