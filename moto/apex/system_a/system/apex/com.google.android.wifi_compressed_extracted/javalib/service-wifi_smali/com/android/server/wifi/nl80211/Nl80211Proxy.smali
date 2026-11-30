.class public Lcom/android/server/wifi/nl80211/Nl80211Proxy;
.super Ljava/lang/Object;
.source "Nl80211Proxy.java"


# static fields
.field private static final sRequiredMulticastGroups:[Ljava/lang/String;


# instance fields
.field private mIsInitialized:Z

.field private mMulticastGroups:Ljava/util/Map;

.field private mNetlinkFd:Ljava/io/FileDescriptor;

.field private mNl80211FamilyId:S

.field private mSequenceNumber:I

.field private mWifiHandler:Landroid/os/Handler;

.field private mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 75
    const-string v0, "regulatory"

    const-string v1, "mlme"

    const-string v2, "scan"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->sRequiredMulticastGroups:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Lcom/android/server/wifi/WifiMetrics;)V
    .registers 4

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mMulticastGroups:Ljava/util/Map;

    .line 104
    iput-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mWifiHandler:Landroid/os/Handler;

    .line 105
    iput-object p2, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-void
.end method

.method private getSequenceNumber()I
    .registers 3

    .line 109
    iget v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mSequenceNumber:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mSequenceNumber:I

    return v0
.end method

.method protected static parseMulticastGroupsAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Ljava/util/Map;
    .registers 6

    const/4 v0, 0x2

    .line 416
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    const/4 v1, 0x1

    .line 415
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    .line 407
    invoke-static {p0}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getInnerNestedAttributes(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Ljava/util/Map;

    move-result-object p0

    if-nez p0, :cond_16

    .line 408
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0

    .line 410
    :cond_16
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 411
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_23
    :goto_23
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    .line 413
    invoke-static {v3}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getInnerNestedAttributes(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Ljava/util/Map;

    move-result-object v3

    if-eqz v3, :cond_23

    .line 415
    invoke-interface {v3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 416
    invoke-interface {v3, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_42

    goto :goto_23

    .line 421
    :cond_42
    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    invoke-virtual {v4}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsString()Ljava/lang/String;

    move-result-object v4

    .line 422
    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object v3

    if-eqz v4, :cond_23

    if-nez v3, :cond_5b

    goto :goto_23

    .line 426
    :cond_5b
    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_23

    :cond_5f
    return-object v2
.end method

.method private receiveNl80211Response(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/Nl80211Response;
    .registers 15

    .line 143
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x4

    .line 144
    invoke-virtual {p1, v1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->isFlagEnabled(S)Z

    move-result v1

    .line 145
    iget-object v2, p1, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->nlHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    const/4 v3, 0x0

    const-string v4, "Nl80211Proxy"

    if-nez v2, :cond_17

    .line 146
    const-string p0, "Sent message has no header!"

    invoke-static {v4, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 149
    :cond_17
    iget v2, v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    const/4 v5, 0x0

    move v6, v5

    :cond_1b
    :goto_1b
    if-nez v6, :cond_14a

    .line 157
    :try_start_1d
    iget-object v7, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mNetlinkFd:Ljava/io/FileDescriptor;

    const/16 v8, 0x2000

    const-wide/16 v9, 0xfa0

    .line 158
    invoke-static {v7, v8, v9, v10}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->recvMessage(Ljava/io/FileDescriptor;IJ)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 163
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 166
    :cond_2e
    :goto_2e
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v8

    if-lez v8, :cond_1b

    .line 167
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->mark()Ljava/nio/Buffer;

    .line 170
    invoke-static {v7}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->parse(Ljava/nio/ByteBuffer;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object v8

    const/4 v9, 0x5

    if-nez v8, :cond_4c

    .line 172
    const-string v0, "Unable to parse a received message"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, p1, v9}, Lcom/android/server/wifi/WifiMetrics;->reportNl80211CommandResult(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;I)V

    return-object v3

    :catch_49
    move-exception v0

    goto/16 :goto_13e

    .line 181
    :cond_4c
    iget v10, v8, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    if-eq v10, v2, :cond_9f

    .line 182
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Received a message with a mismatched sequence number. Expected: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ", got: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, v8, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_seq:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ". Skipping."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    iget v8, v8, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_len:I

    add-int/lit8 v8, v8, -0x10

    if-ltz v8, :cond_89

    .line 186
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v9

    if-le v8, v9, :cond_80

    goto :goto_89

    .line 190
    :cond_80
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->position()I

    move-result v9

    add-int/2addr v9, v8

    invoke-virtual {v7, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_2e

    .line 187
    :cond_89
    :goto_89
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Invalid payload length, unable to skip. "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1b

    .line 195
    :cond_9f
    iget-short v8, v8, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/4 v10, 0x2

    if-ne v8, v10, :cond_e5

    .line 196
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 v2, 0x6

    invoke-virtual {v0, p1, v2}, Lcom/android/server/wifi/WifiMetrics;->reportNl80211CommandResult(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;I)V

    .line 198
    invoke-static {v7}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgErr;->parse(Ljava/nio/ByteBuffer;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgErr;

    move-result-object v0

    if-nez v0, :cond_b6

    .line 200
    const-string v0, "Failed to parse error message"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 205
    :cond_b6
    iget v0, v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgErr;->error:I

    neg-int v0, v0

    .line 206
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Received NLMSG_ERROR with error "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " for message "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v1, :cond_df

    if-nez v0, :cond_df

    .line 209
    const-string v0, "Received unexpected NLMSG_ERROR ACK"

    invoke-static {v4, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 212
    :cond_df
    new-instance v1, Lcom/android/server/wifi/nl80211/Nl80211Response;

    invoke-direct {v1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Response;-><init>(I)V

    return-object v1

    :cond_e5
    const/4 v11, 0x3

    const/4 v12, 0x1

    if-ne v8, v11, :cond_105

    .line 217
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Received NLMSG_DONE for message "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    iget-object v6, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v6, p1, v12}, Lcom/android/server/wifi/WifiMetrics;->reportNl80211CommandResult(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;I)V

    :goto_102
    move v6, v12

    goto/16 :goto_1b

    .line 225
    :cond_105
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    .line 226
    invoke-static {v7}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object v8

    if-nez v8, :cond_128

    .line 228
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unable to parse a received message for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, p1, v9}, Lcom/android/server/wifi/WifiMetrics;->reportNl80211CommandResult(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;I)V

    return-object v3

    .line 233
    :cond_128
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 236
    invoke-virtual {v8, v10}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->isFlagEnabled(S)Z

    move-result v8

    if-nez v8, :cond_2e

    .line 237
    const-string v6, "Multi flag is not set"

    invoke-static {v4, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    iget-object v6, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/16 v7, 0x8

    invoke-virtual {v6, p1, v7}, Lcom/android/server/wifi/WifiMetrics;->reportNl80211CommandResult(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;I)V
    :try_end_13d
    .catch Landroid/system/ErrnoException; {:try_start_1d .. :try_end_13d} :catch_49
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d .. :try_end_13d} :catch_49
    .catch Ljava/io/InterruptedIOException; {:try_start_1d .. :try_end_13d} :catch_49

    goto :goto_102

    .line 246
    :goto_13e
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 v1, 0x7

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/WifiMetrics;->reportNl80211CommandResult(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;I)V

    .line 248
    const-string p0, "Unable to receive Nl80211 messages. "

    invoke-static {v4, p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v3

    .line 251
    :cond_14a
    new-instance p0, Lcom/android/server/wifi/nl80211/Nl80211Response;

    new-array p1, v5, [Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Response;-><init>([Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)V

    return-object p0
.end method

.method private sendNl80211Message(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Z
    .registers 11

    const/4 v1, 0x0

    if-nez p1, :cond_4

    return v1

    .line 130
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Sending Nl80211 message: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Nl80211Proxy"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    :try_start_17
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->toByteArray()[B

    move-result-object v4

    .line 133
    iget-object v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mNetlinkFd:Ljava/io/FileDescriptor;

    array-length v6, v4

    const-wide/16 v7, 0x12c

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkUtils;->sendMessage(Ljava/io/FileDescriptor;[BIIJ)I
    :try_end_24
    .catch Landroid/system/ErrnoException; {:try_start_17 .. :try_end_24} :catch_26
    .catch Ljava/lang/IllegalArgumentException; {:try_start_17 .. :try_end_24} :catch_26
    .catch Ljava/io/InterruptedIOException; {:try_start_17 .. :try_end_24} :catch_26

    const/4 p0, 0x1

    return p0

    :catch_26
    move-exception v0

    move-object p0, v0

    .line 137
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unable to send Nl80211 message. "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method


# virtual methods
.method public varargs createNl80211Request(SS[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;
    .registers 6

    .line 441
    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mIsInitialized:Z

    if-nez v0, :cond_d

    .line 442
    const-string p0, "Nl80211Proxy"

    const-string p1, "Instance has not been initialized"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 445
    :cond_d
    new-instance v0, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    iget-short v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mNl80211FamilyId:S

    or-int/lit8 p2, p2, 0x1

    int-to-short p2, p2

    .line 450
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->getSequenceNumber()I

    move-result p0

    invoke-direct {v0, p1, v1, p2, p0}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;-><init>(SSSI)V

    .line 451
    array-length p0, p3

    const/4 p1, 0x0

    :goto_1d
    if-ge p1, p0, :cond_27

    aget-object p2, p3, p1

    .line 452
    invoke-virtual {v0, p2}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_1d

    :cond_27
    return-object v0
.end method

.method public varargs createNl80211Request(S[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;
    .registers 4

    const/4 v0, 0x0

    .line 466
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->createNl80211Request(SS[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object p0

    return-object p0
.end method

.method public initialize()Z
    .registers 2

    .line 261
    const-string p0, "Nl80211Proxy"

    const-string v0, "Feature is not enabled"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z
    .registers 3

    .line 479
    const-string p0, "Nl80211Proxy"

    const-string p1, "Unable to register broadcast callback before initialization"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public sendMessageAndReceiveResponse(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/Nl80211Response;
    .registers 5

    .line 299
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mNetlinkFd:Ljava/io/FileDescriptor;

    const-string v1, "Nl80211Proxy"

    const/4 v2, 0x0

    if-nez v0, :cond_13

    .line 300
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiMetrics;->reportNl80211CommandResult(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;I)V

    .line 302
    const-string p0, "Netlink file descriptor is not available"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_13
    if-nez p1, :cond_21

    .line 306
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiMetrics;->reportNl80211CommandResult(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;I)V

    .line 308
    const-string p0, "Unable to send a null message"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 311
    :cond_21
    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->sendNl80211Message(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Z

    move-result v0

    if-nez v0, :cond_2e

    .line 312
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiMetrics;->reportNl80211CommandResult(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;I)V

    return-object v2

    .line 316
    :cond_2e
    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->receiveNl80211Response(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/Nl80211Response;

    move-result-object p0

    return-object p0
.end method

.method public unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z
    .registers 3

    .line 495
    const-string p0, "Nl80211Proxy"

    const-string p1, "Unable to unregister broadcast callback before initialization"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method
