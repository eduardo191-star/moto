.class public Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkMessage;
.source "XfrmNetlinkNewSaMessage.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "XfrmNetlinkNewSaMessage"


# instance fields
.field private final mXfrmReplayStateEsn:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;

.field private final mXfrmUsersaInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;)V
    .registers 4

    .line 58
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 59
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->mXfrmUsersaInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;

    .line 60
    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->mXfrmReplayStateEsn:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;

    return-void
.end method

.method static parseInternal(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;
    .registers 11

    .line 84
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;

    .line 85
    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_13

    .line 87
    sget-object p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->TAG:Ljava/lang/String;

    const-string p1, "parse: fail to parse xfrmUsersaInfo"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 93
    :cond_13
    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    add-int/lit8 v2, v2, -0x10

    const/16 v3, 0xe0

    move-object v4, v1

    :goto_1a
    if-ge v3, v2, :cond_45

    .line 96
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v5

    if-nez v5, :cond_2a

    .line 99
    sget-object p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->TAG:Ljava/lang/String;

    const-string p1, "parse: fail to parse netlink attributes"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 103
    :cond_2a
    iget-object v6, v5, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    invoke-static {v6}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 104
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 106
    iget-short v7, v5, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->nla_type:S

    const/16 v8, 0x17

    if-ne v7, v8, :cond_41

    .line 107
    invoke-static {v6}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;

    move-result-object v4

    .line 110
    :cond_41
    iget-short v5, v5, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->nla_len:S

    add-int/2addr v3, v5

    goto :goto_1a

    :cond_45
    if-nez v4, :cond_4f

    .line 116
    sget-object p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->TAG:Ljava/lang/String;

    const-string p1, "parse: xfrmReplayStateEsn not found"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 120
    :cond_4f
    new-instance p1, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;

    invoke-direct {p1, p0, v0, v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;)V

    return-object p1
.end method


# virtual methods
.method public getBitmap()[B
    .registers 1

    .line 138
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->mXfrmReplayStateEsn:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->getBitmap()[B

    move-result-object p0

    return-object p0
.end method

.method public getByteCount()J
    .registers 3

    .line 150
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->mXfrmUsersaInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->getCurrentLifetime()Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;

    move-result-object p0

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;->bytes:Ljava/math/BigInteger;

    invoke-virtual {p0}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getPacketCount()J
    .registers 3

    .line 144
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->mXfrmUsersaInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;->getCurrentLifetime()Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;

    move-result-object p0

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmLifetimeCur;->packets:Ljava/math/BigInteger;

    invoke-virtual {p0}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getRxSequenceNumber()J
    .registers 3

    .line 133
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->mXfrmReplayStateEsn:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->getRxSequenceNumber()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTxSequenceNumber()J
    .registers 3

    .line 128
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->mXfrmReplayStateEsn:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->getTxSequenceNumber()J

    move-result-wide v0

    return-wide v0
.end method

.method protected packPayload(Ljava/nio/ByteBuffer;)V
    .registers 3

    .line 65
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->mXfrmUsersaInfo:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmUsersaInfo;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    .line 66
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;->mXfrmReplayStateEsn:Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;

    if-eqz p0, :cond_c

    .line 67
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmReplayStateEsn;->writeToByteBuffer(Ljava/nio/ByteBuffer;)V

    :cond_c
    return-void
.end method
