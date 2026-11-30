.class public Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;
.super Ljava/lang/Object;
.source "GenericNetlinkMsg.java"


# instance fields
.field public final attributes:Ljava/util/Map;

.field public final genNlHeader:Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;

.field public final nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;


# direct methods
.method private constructor <init>(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;Ljava/util/Map;)V
    .registers 4

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    .line 65
    iput-object p2, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->genNlHeader:Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;

    .line 66
    iput-object p3, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->attributes:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(SSSI)V
    .registers 6

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->attributes:Ljava/util/Map;

    .line 53
    new-instance v0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;-><init>(S)V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->genNlHeader:Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;

    .line 54
    new-instance p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-direct {p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    const/16 p0, 0x14

    .line 55
    iput p0, p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    const/4 p0, 0x0

    .line 56
    iput p0, p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_pid:I

    .line 57
    iput-short p3, p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    .line 58
    iput-short p2, p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    .line 59
    iput p4, p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    return-void
.end method

.method private static attributesAreEqual(Ljava/util/Map;Ljava/util/Map;)Z
    .registers 6

    .line 318
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_c

    return v2

    .line 319
    :cond_c
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 320
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 321
    invoke-interface {v0, v1}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_1b

    return v2

    .line 323
    :cond_1b
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Short;

    invoke-virtual {v1}, Ljava/lang/Short;->shortValue()S

    .line 324
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    .line 325
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    .line 326
    iget-object v3, v3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    iget-object v1, v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    invoke-static {v3, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_1f

    return v2

    :cond_45
    const/4 p0, 0x1

    return p0
.end method

.method public static getInnerNestedAttributes(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Ljava/util/Map;
    .registers 2

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 183
    :cond_4
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    if-nez p0, :cond_b

    return-object v0

    .line 185
    :cond_b
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-static {p0, v0}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->parseAttributesToMap(Ljava/nio/ByteBuffer;I)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;
    .registers 7

    .line 294
    const-string v0, "GenericNetlinkMsg"

    const/4 v1, 0x0

    if-eqz p0, :cond_3d

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    const/16 v3, 0x14

    if-ge v2, v3, :cond_e

    goto :goto_3d

    .line 299
    :cond_e
    invoke-static {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->parse(Ljava/nio/ByteBuffer;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object v2

    .line 300
    invoke-static {p0}, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;

    move-result-object v4

    if-eqz v2, :cond_37

    if-nez v4, :cond_1b

    goto :goto_37

    .line 306
    :cond_1b
    iget v5, v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    sub-int/2addr v5, v3

    .line 307
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    if-ge v3, v5, :cond_2a

    .line 308
    const-string p0, "Byte buffer is smaller than the expected message size"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 311
    :cond_2a
    invoke-static {p0, v5}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->parseAttributesToMap(Ljava/nio/ByteBuffer;I)Ljava/util/Map;

    move-result-object p0

    if-nez p0, :cond_31

    return-object v1

    .line 313
    :cond_31
    new-instance v0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    invoke-direct {v0, v2, v4, p0}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;-><init>(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;Ljava/util/Map;)V

    return-object v0

    .line 302
    :cond_37
    :goto_37
    const-string p0, "Unable to parse message headers"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 295
    :cond_3d
    :goto_3d
    const-string p0, "Invalid byte buffer received"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method protected static parseAttributesToMap(Ljava/nio/ByteBuffer;I)Ljava/util/Map;
    .registers 8

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 261
    :cond_4
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    move v2, p1

    :goto_a
    const/4 v3, 0x4

    .line 264
    const-string v4, "GenericNetlinkMsg"

    if-lt v2, v3, :cond_5a

    .line 265
    invoke-static {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->parse(Ljava/nio/ByteBuffer;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v3

    if-nez v3, :cond_2b

    .line 267
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Unable to parse attribute. bufRemaining="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 270
    :cond_2b
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getAlignedLength()I

    move-result v5

    sub-int/2addr v2, v5

    if-gez v2, :cond_50

    .line 272
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Attribute is larger than the remaining size. attributeSize="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 273
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getAlignedLength()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", remainingSize="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 272
    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 276
    :cond_50
    iget-short v4, v3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_type:S

    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_5a
    if-eqz v2, :cond_76

    .line 280
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Expected size does not match the parsed size. expected="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", remaining="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_76
    return-object v1
.end method


# virtual methods
.method public addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 76
    :cond_3
    iget-short v0, p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_type:S

    .line 77
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->attributes:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 79
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->attributes:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    .line 80
    iget-object v2, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget v3, v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getAlignedLength()I

    move-result v1

    sub-int/2addr v3, v1

    iput v3, v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    .line 82
    :cond_28
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget v2, v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getAlignedLength()I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    .line 83
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->attributes:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 8

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_45

    .line 336
    instance-of v2, p1, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    if-nez v2, :cond_c

    goto :goto_45

    .line 337
    :cond_c
    check-cast p1, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    .line 338
    iget-object v2, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget v3, v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    iget-object v4, p1, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget v5, v4, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    if-ne v3, v5, :cond_45

    iget-short v3, v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    iget-short v5, v4, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    if-ne v3, v5, :cond_45

    iget v3, v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_pid:I

    iget v5, v4, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_pid:I

    if-ne v3, v5, :cond_45

    iget v3, v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    iget v5, v4, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    if-ne v3, v5, :cond_45

    iget-short v2, v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    iget-short v3, v4, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    if-ne v2, v3, :cond_45

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->genNlHeader:Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;

    iget-object v3, p1, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->genNlHeader:Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;

    .line 343
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_45

    iget-object p0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->attributes:Ljava/util/Map;

    iget-object p1, p1, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->attributes:Ljava/util/Map;

    .line 344
    invoke-static {p0, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->attributesAreEqual(Ljava/util/Map;Ljava/util/Map;)Z

    move-result p0

    if-eqz p0, :cond_45

    return v0

    :cond_45
    :goto_45
    return v1
.end method

.method public getAttribute(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;
    .registers 2

    .line 93
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->attributes:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    return-object p0
.end method

.method public getAttributeValueAsByte(S)Ljava/lang/Byte;
    .registers 4

    .line 136
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttribute(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_8

    return-object p1

    .line 139
    :cond_8
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    if-eqz p0, :cond_1f

    .line 140
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_16

    goto :goto_1f

    .line 143
    :cond_16
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    :cond_1f
    :goto_1f
    return-object p1
.end method

.method public getAttributeValueAsByteArray(S)[B
    .registers 2

    .line 154
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttribute(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 156
    :cond_8
    iget-object p0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    return-object p0
.end method

.method public getAttributeValueAsInteger(S)Ljava/lang/Integer;
    .registers 2

    .line 122
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttribute(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 125
    :cond_8
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getAttributeValueAsShort(S)Ljava/lang/Short;
    .registers 4

    .line 104
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttribute(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_8

    return-object p1

    .line 107
    :cond_8
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object p0

    if-eqz p0, :cond_1f

    .line 108
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_16

    goto :goto_1f

    .line 111
    :cond_16
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0

    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    return-object p0

    :cond_1f
    :goto_1f
    return-object p1
.end method

.method public getAttributeValueAsString(S)Ljava/lang/String;
    .registers 2

    .line 167
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttribute(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 169
    :cond_8
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getCommand()S
    .registers 1

    .line 217
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->genNlHeader:Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;

    iget-short p0, p0, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->command:S

    return p0
.end method

.method public hashCode()I
    .registers 8

    .line 349
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget v0, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget-short v0, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    iget-object v0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget v0, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_pid:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget v0, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    .line 350
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget-short v0, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v5

    iget-object v0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->genNlHeader:Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;

    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 349
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    .line 352
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->attributes:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 353
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 354
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_4d
    if-ge v3, v2, :cond_7f

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/lang/Short;

    invoke-virtual {v4}, Ljava/lang/Short;->shortValue()S

    .line 355
    iget-object v5, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->attributes:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    .line 356
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-short v5, v4, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_type:S

    invoke-static {v5}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v5

    iget-object v4, v4, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    invoke-static {v4}, Ljava/util/Arrays;->hashCode([B)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v5, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    goto :goto_4d

    :cond_7f
    return v0
.end method

.method public isFlagEnabled(S)Z
    .registers 2

    .line 210
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget-short p0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_flags:S

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 4

    if-eqz p1, :cond_3f

    .line 234
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    iget-object v1, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget v1, v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    if-ge v0, v1, :cond_d

    goto :goto_3f

    .line 238
    :cond_d
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->order()Ljava/nio/ByteOrder;

    move-result-object v0

    .line 239
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 241
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-virtual {v1, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->pack(Ljava/nio/ByteBuffer;)V

    .line 242
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->genNlHeader:Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;->pack(Ljava/nio/ByteBuffer;)V

    .line 244
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->attributes:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    .line 245
    invoke-virtual {v1, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->pack(Ljava/nio/ByteBuffer;)V

    goto :goto_2c

    .line 247
    :cond_3c
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    :cond_3f
    :goto_3f
    return-void
.end method

.method public toByteArray()[B
    .registers 3

    .line 224
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    iget v0, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    new-array v0, v0, [B

    .line 225
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 226
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->pack(Ljava/nio/ByteBuffer;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 363
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GenericNetlinkMsg{ nlHeader{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}, genNlHeader{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->genNlHeader:Lcom/android/server/wifi/nl80211/StructGenNlMsgHdr;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}, attributes{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->attributes:Ljava/util/Map;

    .line 366
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "} }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
