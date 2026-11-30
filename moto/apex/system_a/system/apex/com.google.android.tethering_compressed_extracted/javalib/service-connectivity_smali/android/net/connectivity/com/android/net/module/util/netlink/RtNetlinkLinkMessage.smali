.class public Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;
.super Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
.source "RtNetlinkLinkMessage.java"


# instance fields
.field private final mHardwareAddress:Landroid/net/MacAddress;

.field private final mIfinfomsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;

.field private final mInet6Flags:I

.field private final mInterfaceName:Ljava/lang/String;

.field private final mMtu:I


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;ILandroid/net/MacAddress;Ljava/lang/String;I)V
    .registers 7

    .line 114
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;)V

    .line 115
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mIfinfomsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;

    .line 116
    iput p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mMtu:I

    .line 117
    iput-object p4, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mHardwareAddress:Landroid/net/MacAddress;

    .line 118
    iput-object p5, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mInterfaceName:Ljava/lang/String;

    .line 119
    iput p6, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mInet6Flags:I

    return-void
.end method

.method public static build(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;ILandroid/net/MacAddress;Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;
    .registers 13

    const/4 v0, 0x0

    if-gez p2, :cond_4

    return-object v0

    :cond_4
    if-eqz p4, :cond_17

    .line 101
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_16

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    const/16 v2, 0x10

    if-le v1, v2, :cond_17

    :cond_16
    return-object v0

    .line 105
    :cond_17
    invoke-static {p2, p3, p4}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->calculateMessageLength(ILandroid/net/MacAddress;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    .line 107
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;

    const/4 v7, -0x1

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;ILandroid/net/MacAddress;Ljava/lang/String;I)V

    return-object v1
.end method

.method private static calculateMessageLength(ILandroid/net/MacAddress;Ljava/lang/String;)I
    .registers 4

    const/16 v0, 0x20

    if-eqz p0, :cond_b

    const/16 p0, 0x8

    .line 261
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result p0

    add-int/2addr v0, p0

    :cond_b
    if-eqz p1, :cond_14

    const/16 p0, 0xa

    .line 264
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result p0

    add-int/2addr v0, p0

    :cond_14
    if-eqz p2, :cond_21

    .line 270
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, 0x5

    .line 268
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result p0

    add-int/2addr v0, p0

    :cond_21
    return v0
.end method

.method public static varargs createSetFlagsMessage(II[I)Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;
    .registers 18

    move-object/from16 v0, p2

    const/4 v1, 0x0

    if-gtz p0, :cond_6

    return-object v1

    .line 363
    :cond_6
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    move v6, v5

    :goto_b
    if-ge v4, v2, :cond_26

    aget v7, v0, v4

    .line 364
    invoke-static {v7}, Ljava/lang/Integer;->bitCount(I)I

    move-result v8

    const/4 v9, 0x1

    if-ne v8, v9, :cond_19

    or-int/2addr v5, v7

    or-int/2addr v6, v7

    goto :goto_22

    :cond_19
    not-int v8, v7

    .line 367
    invoke-static {v8}, Ljava/lang/Integer;->bitCount(I)I

    move-result v10

    if-ne v10, v9, :cond_25

    and-int/2addr v5, v7

    or-int/2addr v6, v8

    :goto_22
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    :cond_25
    return-object v1

    .line 377
    :cond_26
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    const/16 v2, 0x10

    const/4 v4, 0x5

    move/from16 v7, p1

    invoke-direct {v0, v3, v2, v4, v7}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;-><init>(ISSI)V

    new-instance v7, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;

    sget v2, Landroid/system/OsConstants;->AF_UNSPEC:I

    int-to-short v8, v2

    int-to-long v11, v5

    int-to-long v13, v6

    const/4 v9, 0x0

    move v10, p0

    invoke-direct/range {v7 .. v14}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;-><init>(SIIJJ)V

    invoke-static {v0, v7, v3, v1, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->build(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;ILandroid/net/MacAddress;Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;
    .registers 9

    .line 183
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;

    move-result-object v2

    const/4 v0, 0x0

    if-nez v2, :cond_8

    return-object v0

    .line 190
    :cond_8
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    const/4 v3, 0x4

    .line 191
    invoke-static {v3, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_18

    .line 193
    invoke-virtual {v3, v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInt(I)I

    move-result v4

    :cond_18
    move v3, v4

    .line 198
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v4, 0x1

    .line 199
    invoke-static {v4, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v4

    if-eqz v4, :cond_28

    .line 201
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsMacAddress()Landroid/net/MacAddress;

    move-result-object v4

    goto :goto_29

    :cond_28
    move-object v4, v0

    .line 206
    :goto_29
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v5, 0x3

    .line 207
    invoke-static {v5, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v5

    if-eqz v5, :cond_38

    .line 209
    invoke-virtual {v5}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsString()Ljava/lang/String;

    move-result-object v5

    goto :goto_39

    :cond_38
    move-object v5, v0

    .line 213
    :goto_39
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_40

    return-object v0

    .line 217
    :cond_40
    invoke-static {p1, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->parseInet6Flags(Ljava/nio/ByteBuffer;I)I

    move-result v6

    .line 218
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;-><init>(Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;ILandroid/net/MacAddress;Ljava/lang/String;I)V

    return-object v0
.end method

.method private static parseInet6Flags(Ljava/nio/ByteBuffer;I)I
    .registers 5

    .line 150
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/16 v0, 0xc

    .line 151
    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eqz v0, :cond_1c

    .line 153
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 155
    invoke-virtual {v0, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInt(I)I

    move-result p0

    return p0

    .line 159
    :cond_1c
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/16 p1, 0x1a

    .line 160
    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    if-eqz p0, :cond_43

    .line 162
    sget p1, Landroid/system/OsConstants;->AF_INET6:I

    int-to-short p1, p1

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    if-eqz p0, :cond_43

    .line 164
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->findNextAttrOfType(SLjava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    if-eqz p0, :cond_43

    .line 166
    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInt(I)I

    move-result p0

    return p0

    :cond_43
    return v2
.end method


# virtual methods
.method public getHardwareAddress()Landroid/net/MacAddress;
    .registers 1

    .line 133
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mHardwareAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method public getIfinfoHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;
    .registers 1

    .line 128
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mIfinfomsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;

    return-object p0
.end method

.method public getInterfaceName()Ljava/lang/String;
    .registers 1

    .line 138
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mInterfaceName:Ljava/lang/String;

    return-object p0
.end method

.method protected pack(Ljava/nio/ByteBuffer;)V
    .registers 5

    .line 236
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->pack(Ljava/nio/ByteBuffer;)V

    .line 237
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mIfinfomsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;->pack(Ljava/nio/ByteBuffer;)V

    .line 239
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mMtu:I

    if-eqz v0, :cond_17

    .line 240
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v2, 0x4

    invoke-direct {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    .line 241
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    .line 243
    :cond_17
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mHardwareAddress:Landroid/net/MacAddress;

    if-eqz v0, :cond_24

    .line 244
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SLandroid/net/MacAddress;)V

    .line 245
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    .line 247
    :cond_24
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mInterfaceName:Ljava/lang/String;

    if-eqz p0, :cond_31

    .line 248
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;-><init>(SLjava/lang/String;)V

    .line 249
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    :cond_31
    return-void
.end method

.method public pack(Ljava/nio/ByteOrder;)[B
    .registers 4

    .line 225
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget v0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    new-array v0, v0, [B

    .line 226
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 227
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->pack(Ljava/nio/ByteBuffer;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 410
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RtNetlinkLinkMessage{ nlmsghdr{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    sget v2, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    .line 411
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->toString(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}, Ifinfomsg{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mIfinfomsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructIfinfoMsg;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}, Hardware Address{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mHardwareAddress:Landroid/net/MacAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}, MTU{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mMtu:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}, Ifname{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/RtNetlinkLinkMessage;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "} }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
