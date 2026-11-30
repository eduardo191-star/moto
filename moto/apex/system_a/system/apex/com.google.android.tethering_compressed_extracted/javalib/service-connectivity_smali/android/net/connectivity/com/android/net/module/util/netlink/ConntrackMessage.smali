.class public Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
.source "ConntrackMessage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;,
        Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleIpv4;,
        Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleProto;
    }
.end annotation


# instance fields
.field public final nfGenMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;

.field public final status:I

.field public final timeoutSec:I

.field public final tupleOrig:Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;

.field public final tupleReply:Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;II)V
    .registers 7

    .line 455
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 456
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->nfGenMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;

    .line 457
    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->tupleOrig:Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;

    .line 458
    iput-object p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->tupleReply:Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;

    .line 459
    iput p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->status:I

    .line 460
    iput p6, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->timeoutSec:I

    return-void
.end method

.method private static castToInet4Address(Ljava/net/InetAddress;)Ljava/net/Inet4Address;
    .registers 2

    if-eqz p0, :cond_a

    .line 342
    instance-of v0, p0, Ljava/net/Inet4Address;

    if-nez v0, :cond_7

    goto :goto_a

    .line 343
    :cond_7
    check-cast p0, Ljava/net/Inet4Address;

    return-object p0

    :cond_a
    :goto_a
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;
    .registers 11

    .line 237
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;

    move-result-object v2

    const/4 v0, 0x0

    if-nez v2, :cond_8

    return-object v0

    .line 242
    :cond_8
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    const/4 v3, 0x3

    .line 243
    invoke-static {v3, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1a

    .line 246
    invoke-virtual {v3, v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsBe32(I)I

    move-result v3

    move v5, v3

    goto :goto_1b

    :cond_1a
    move v5, v4

    .line 249
    :goto_1b
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v3, 0x7

    .line 250
    invoke-static {v3, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v3

    if-eqz v3, :cond_29

    .line 253
    invoke-virtual {v3, v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsBe32(I)I

    move-result v4

    :cond_29
    move v6, v4

    .line 256
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v3, 0x1

    .line 257
    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->makeNestedType(S)S

    move-result v3

    invoke-static {v3, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v3

    if-eqz v3, :cond_41

    .line 260
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->parseTuple(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;

    move-result-object v3

    goto :goto_42

    :cond_41
    move-object v3, v0

    .line 263
    :goto_42
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v4, 0x2

    .line 264
    invoke-static {v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->makeNestedType(S)S

    move-result v4

    invoke-static {v4, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v4

    if-eqz v4, :cond_59

    .line 267
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-static {v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->parseTuple(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;

    move-result-object v4

    goto :goto_5a

    :cond_59
    move-object v4, v0

    .line 271
    :goto_5a
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 273
    iget v7, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    add-int/lit8 v7, v7, -0x14

    invoke-static {v7}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result v7

    .line 275
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v8

    if-ge v8, v7, :cond_6c

    return-object v0

    :cond_6c
    add-int/2addr v1, v7

    .line 278
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 280
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;II)V

    return-object v0
.end method

.method private static parseTuple(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 323
    :cond_4
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    const/4 v2, 0x1

    .line 324
    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->makeNestedType(S)S

    move-result v2

    invoke-static {v2, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v2

    if-eqz v2, :cond_1c

    .line 326
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->parseTupleIpv4(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleIpv4;

    move-result-object v2

    goto :goto_1d

    :cond_1c
    move-object v2, v0

    :goto_1d
    if-nez v2, :cond_20

    return-object v0

    .line 330
    :cond_20
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v1, 0x2

    .line 331
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->makeNestedType(S)S

    move-result v1

    invoke-static {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    if-eqz p0, :cond_37

    .line 333
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->parseTupleProto(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleProto;

    move-result-object p0

    goto :goto_38

    :cond_37
    move-object p0, v0

    :goto_38
    if-nez p0, :cond_3b

    return-object v0

    .line 337
    :cond_3b
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;

    invoke-direct {v0, v2, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleIpv4;Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleProto;)V

    return-object v0
.end method

.method private static parseTupleIpv4(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleIpv4;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 353
    :cond_4
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    const/4 v2, 0x1

    .line 354
    invoke-static {v2, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v2

    if-eqz v2, :cond_18

    .line 356
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInetAddress()Ljava/net/InetAddress;

    move-result-object v2

    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->castToInet4Address(Ljava/net/InetAddress;)Ljava/net/Inet4Address;

    move-result-object v2

    goto :goto_19

    :cond_18
    move-object v2, v0

    :goto_19
    if-nez v2, :cond_1c

    return-object v0

    .line 360
    :cond_1c
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v1, 0x2

    .line 361
    invoke-static {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    if-eqz p0, :cond_2f

    .line 363
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInetAddress()Ljava/net/InetAddress;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->castToInet4Address(Ljava/net/InetAddress;)Ljava/net/Inet4Address;

    move-result-object p0

    goto :goto_30

    :cond_2f
    move-object p0, v0

    :goto_30
    if-nez p0, :cond_33

    return-object v0

    .line 367
    :cond_33
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleIpv4;

    invoke-direct {v0, v2, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleIpv4;-><init>(Ljava/net/Inet4Address;Ljava/net/Inet4Address;)V

    return-object v0
.end method

.method private static parseTupleProto(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleProto;
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 378
    :cond_4
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    const/4 v2, 0x1

    .line 379
    invoke-static {v2, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_15

    .line 381
    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByte(B)B

    move-result v2

    goto :goto_16

    :cond_15
    move v2, v3

    .line 383
    :goto_16
    sget v4, Landroid/system/OsConstants;->IPPROTO_TCP:I

    if-eq v2, v4, :cond_1f

    sget v4, Landroid/system/OsConstants;->IPPROTO_UDP:I

    if-eq v2, v4, :cond_1f

    return-object v0

    .line 385
    :cond_1f
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v4, 0x2

    .line 386
    invoke-static {v4, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v4

    if-eqz v4, :cond_2e

    .line 388
    invoke-virtual {v4, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsBe16(S)S

    move-result v4

    goto :goto_2f

    :cond_2e
    move v4, v3

    :goto_2f
    if-nez v4, :cond_32

    return-object v0

    .line 392
    :cond_32
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v1, 0x3

    .line 393
    invoke-static {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    if-eqz p0, :cond_40

    .line 395
    invoke-virtual {p0, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsBe16(S)S

    move-result v3

    :cond_40
    if-nez v3, :cond_43

    return-object v0

    .line 399
    :cond_43
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleProto;

    invoke-direct {p0, v2, v4, v3}, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleProto;-><init>(BSS)V

    return-object p0
.end method

.method public static stringForIpConntrackStatus(I)Ljava/lang/String;
    .registers 4

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    and-int/lit8 v1, p0, 0x1

    if-eqz v1, :cond_e

    .line 482
    const-string v1, "IPS_EXPECTED"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_e
    and-int/lit8 v1, p0, 0x2

    .line 484
    const-string v2, "|"

    if-eqz v1, :cond_22

    .line 485
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_1d

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 486
    :cond_1d
    const-string v1, "IPS_SEEN_REPLY"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_22
    and-int/lit8 v1, p0, 0x4

    if-eqz v1, :cond_34

    .line 489
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_2f

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 490
    :cond_2f
    const-string v1, "IPS_ASSURED"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_34
    and-int/lit8 v1, p0, 0x8

    if-eqz v1, :cond_46

    .line 493
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_41

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 494
    :cond_41
    const-string v1, "IPS_CONFIRMED"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_46
    and-int/lit8 v1, p0, 0x10

    if-eqz v1, :cond_58

    .line 497
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_53

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 498
    :cond_53
    const-string v1, "IPS_SRC_NAT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_58
    and-int/lit8 v1, p0, 0x20

    if-eqz v1, :cond_6a

    .line 501
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_65

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 502
    :cond_65
    const-string v1, "IPS_DST_NAT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6a
    and-int/lit8 v1, p0, 0x40

    if-eqz v1, :cond_7c

    .line 505
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_77

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 506
    :cond_77
    const-string v1, "IPS_SEQ_ADJUST"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7c
    and-int/lit16 v1, p0, 0x80

    if-eqz v1, :cond_8e

    .line 509
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_89

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 510
    :cond_89
    const-string v1, "IPS_SRC_NAT_DONE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8e
    and-int/lit16 v1, p0, 0x100

    if-eqz v1, :cond_a0

    .line 513
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_9b

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 514
    :cond_9b
    const-string v1, "IPS_DST_NAT_DONE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a0
    and-int/lit16 v1, p0, 0x200

    if-eqz v1, :cond_b2

    .line 517
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_ad

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 518
    :cond_ad
    const-string v1, "IPS_DYING"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b2
    and-int/lit16 v1, p0, 0x400

    if-eqz v1, :cond_c4

    .line 521
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_bf

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 522
    :cond_bf
    const-string v1, "IPS_FIXED_TIMEOUT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_c4
    and-int/lit16 v1, p0, 0x800

    if-eqz v1, :cond_d6

    .line 525
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_d1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 526
    :cond_d1
    const-string v1, "IPS_TEMPLATE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_d6
    and-int/lit16 v1, p0, 0x1000

    if-eqz v1, :cond_e8

    .line 529
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_e3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 530
    :cond_e3
    const-string v1, "IPS_UNTRACKED"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_e8
    and-int/lit16 v1, p0, 0x2000

    if-eqz v1, :cond_fa

    .line 533
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_f5

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 534
    :cond_f5
    const-string v1, "IPS_HELPER"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_fa
    and-int/lit16 v1, p0, 0x4000

    if-eqz v1, :cond_10c

    .line 537
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_107

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 538
    :cond_107
    const-string v1, "IPS_OFFLOAD"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_10c
    const v1, 0x8000

    and-int/2addr p0, v1

    if-eqz p0, :cond_120

    .line 541
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_11b

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 542
    :cond_11b
    const-string p0, "IPS_HW_OFFLOAD"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 544
    :cond_120
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    .line 549
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ConntrackMessage{nlmsghdr{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 551
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    if-nez v1, :cond_e

    const-string v1, ""

    goto :goto_18

    :cond_e
    sget v2, Landroid/system/OsConstants;->NETLINK_NETFILTER:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->toString(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v1

    :goto_18
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, nfgenmsg{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->nfGenMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNfGenMsg;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}, tuple_orig{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->tupleOrig:Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}, tuple_reply{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->tupleReply:Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$Tuple;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}, status{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->status:I

    .line 556
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->stringForIpConntrackStatus(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")}, timeout_sec{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;->timeoutSec:I

    .line 557
    invoke-static {p0}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "}}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
