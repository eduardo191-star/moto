.class public abstract Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;
.super Ljava/lang/Object;
.source "NetlinkConstants.java"


# static fields
.field private static final HEX_DIGITS:[C


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x10

    .line 277
    new-array v0, v0, [C

    fill-array-data v0, :array_a

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->HEX_DIGITS:[C

    return-void

    :array_a
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data
.end method

.method public static final alignedLengthOf(I)I
    .registers 1

    if-gtz p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    add-int/lit8 p0, p0, 0x3

    .line 63
    div-int/lit8 p0, p0, 0x4

    mul-int/lit8 p0, p0, 0x4

    return p0
.end method

.method public static final alignedLengthOf(S)I
    .registers 2

    const v0, 0xffff

    and-int/2addr p0, v0

    .line 55
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->alignedLengthOf(I)I

    move-result p0

    return p0
.end method

.method public static hexify(Ljava/nio/ByteBuffer;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 98
    const-string p0, "(null)"

    return-object p0

    .line 100
    :cond_5
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    .line 99
    invoke-static {v0, v1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->toHexString([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static hexify([B)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 90
    const-string p0, "(null)"

    return-object p0

    :cond_5
    const/4 v0, 0x0

    .line 91
    array-length v1, p0

    invoke-static {p0, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->toHexString([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static stringForAddressFamily(I)Ljava/lang/String;
    .registers 2

    .line 70
    sget v0, Landroid/system/OsConstants;->AF_INET:I

    if-ne p0, v0, :cond_7

    const-string p0, "AF_INET"

    return-object p0

    .line 71
    :cond_7
    sget v0, Landroid/system/OsConstants;->AF_INET6:I

    if-ne p0, v0, :cond_e

    const-string p0, "AF_INET6"

    return-object p0

    .line 72
    :cond_e
    sget v0, Landroid/system/OsConstants;->AF_NETLINK:I

    if-ne p0, v0, :cond_15

    const-string p0, "AF_NETLINK"

    return-object p0

    .line 73
    :cond_15
    sget v0, Landroid/system/OsConstants;->AF_UNSPEC:I

    if-ne p0, v0, :cond_1c

    const-string p0, "AF_UNSPEC"

    return-object p0

    .line 74
    :cond_1c
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static stringForCtlMsgType(S)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_28

    const/4 v0, 0x2

    if-eq p0, v0, :cond_25

    const/4 v0, 0x3

    if-eq p0, v0, :cond_22

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1f

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unknown control message type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 190
    :cond_1f
    const-string p0, "NLMSG_OVERRUN"

    return-object p0

    .line 189
    :cond_22
    const-string p0, "NLMSG_DONE"

    return-object p0

    .line 188
    :cond_25
    const-string p0, "NLMSG_ERROR"

    return-object p0

    .line 187
    :cond_28
    const-string p0, "NLMSG_NOOP"

    return-object p0
.end method

.method private static stringForInetDiagMsgType(S)Ljava/lang/String;
    .registers 3

    const/16 v0, 0x14

    if-eq p0, v0, :cond_17

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unknown SOCK_DIAG type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 229
    :cond_17
    const-string p0, "SOCK_DIAG_BY_FAMILY"

    return-object p0
.end method

.method private static stringForNfMsgType(S)Ljava/lang/String;
    .registers 4

    shr-int/lit8 v0, p0, 0x8

    int-to-byte v0, v0

    int-to-byte v1, p0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_8

    goto :goto_b

    :cond_8
    packed-switch v1, :pswitch_data_36

    .line 255
    :goto_b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unknown NETFILTER type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 251
    :pswitch_1e
    const-string p0, "IPCTNL_MSG_CT_GET_UNCONFIRMED"

    return-object p0

    .line 250
    :pswitch_21
    const-string p0, "IPCTNL_MSG_CT_GET_DYING"

    return-object p0

    .line 249
    :pswitch_24
    const-string p0, "IPCTNL_MSG_CT_GET_STATS"

    return-object p0

    .line 248
    :pswitch_27
    const-string p0, "IPCTNL_MSG_CT_GET_STATS_CPU"

    return-object p0

    .line 247
    :pswitch_2a
    const-string p0, "IPCTNL_MSG_CT_GET_CTRZERO"

    return-object p0

    .line 246
    :pswitch_2d
    const-string p0, "IPCTNL_MSG_CT_DELETE"

    return-object p0

    .line 245
    :pswitch_30
    const-string p0, "IPCTNL_MSG_CT_GET"

    return-object p0

    .line 244
    :pswitch_33
    const-string p0, "IPCTNL_MSG_CT_NEW"

    return-object p0

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
    .end packed-switch
.end method

.method public static stringForNlMsgType(SI)Ljava/lang/String;
    .registers 3

    const/16 v0, 0xf

    if-gt p0, v0, :cond_9

    .line 265
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->stringForCtlMsgType(S)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 270
    :cond_9
    sget v0, Landroid/system/OsConstants;->NETLINK_ROUTE:I

    if-ne p1, v0, :cond_12

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->stringForRtMsgType(S)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 271
    :cond_12
    sget v0, Landroid/system/OsConstants;->NETLINK_INET_DIAG:I

    if-ne p1, v0, :cond_1b

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->stringForInetDiagMsgType(S)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 272
    :cond_1b
    sget v0, Landroid/system/OsConstants;->NETLINK_NETFILTER:I

    if-ne p1, v0, :cond_24

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->stringForNfMsgType(S)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 274
    :cond_24
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "unknown type: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static stringForProtocol(I)Ljava/lang/String;
    .registers 2

    .line 81
    sget v0, Landroid/system/OsConstants;->IPPROTO_TCP:I

    if-ne p0, v0, :cond_7

    const-string p0, "IPPROTO_TCP"

    return-object p0

    .line 82
    :cond_7
    sget v0, Landroid/system/OsConstants;->IPPROTO_UDP:I

    if-ne p0, v0, :cond_e

    const-string p0, "IPPROTO_UDP"

    return-object p0

    .line 83
    :cond_e
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static stringForRtMsgType(S)Ljava/lang/String;
    .registers 3

    const/16 v0, 0x34

    if-eq p0, v0, :cond_5a

    const/16 v0, 0x44

    if-eq p0, v0, :cond_57

    packed-switch p0, :pswitch_data_5e

    packed-switch p0, :pswitch_data_70

    packed-switch p0, :pswitch_data_7a

    packed-switch p0, :pswitch_data_84

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unknown RTM type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 216
    :pswitch_27
    const-string p0, "RTM_GETRULE"

    return-object p0

    .line 215
    :pswitch_2a
    const-string p0, "RTM_DELRULE"

    return-object p0

    .line 214
    :pswitch_2d
    const-string p0, "RTM_NEWRULE"

    return-object p0

    .line 213
    :pswitch_30
    const-string p0, "RTM_GETNEIGH"

    return-object p0

    .line 212
    :pswitch_33
    const-string p0, "RTM_DELNEIGH"

    return-object p0

    .line 211
    :pswitch_36
    const-string p0, "RTM_NEWNEIGH"

    return-object p0

    .line 210
    :pswitch_39
    const-string p0, "RTM_GETROUTE"

    return-object p0

    .line 209
    :pswitch_3c
    const-string p0, "RTM_DELROUTE"

    return-object p0

    .line 208
    :pswitch_3f
    const-string p0, "RTM_NEWROUTE"

    return-object p0

    .line 207
    :pswitch_42
    const-string p0, "RTM_GETADDR"

    return-object p0

    .line 206
    :pswitch_45
    const-string p0, "RTM_DELADDR"

    return-object p0

    .line 205
    :pswitch_48
    const-string p0, "RTM_NEWADDR"

    return-object p0

    .line 204
    :pswitch_4b
    const-string p0, "RTM_SETLINK"

    return-object p0

    .line 203
    :pswitch_4e
    const-string p0, "RTM_GETLINK"

    return-object p0

    .line 202
    :pswitch_51
    const-string p0, "RTM_DELLINK"

    return-object p0

    .line 201
    :pswitch_54
    const-string p0, "RTM_NEWLINK"

    return-object p0

    .line 218
    :cond_57
    const-string p0, "RTM_NEWNDUSEROPT"

    return-object p0

    .line 217
    :cond_5a
    const-string p0, "RTM_NEWPREFIX"

    return-object p0

    nop

    :pswitch_data_5e
    .packed-switch 0x10
        :pswitch_54
        :pswitch_51
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_42
    .end packed-switch

    :pswitch_data_70
    .packed-switch 0x18
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
    .end packed-switch

    :pswitch_data_7a
    .packed-switch 0x1c
        :pswitch_36
        :pswitch_33
        :pswitch_30
    .end packed-switch

    :pswitch_data_84
    .packed-switch 0x20
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
    .end packed-switch
.end method

.method public static toHexString([BII)Ljava/lang/String;
    .registers 10

    mul-int/lit8 v0, p2, 0x2

    .line 283
    new-array v0, v0, [C

    const/4 v1, 0x0

    move v2, p1

    :goto_6
    add-int v3, p1, p2

    if-ge v2, v3, :cond_23

    .line 287
    aget-byte v3, p0, v2

    add-int/lit8 v4, v1, 0x1

    .line 288
    sget-object v5, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->HEX_DIGITS:[C

    ushr-int/lit8 v6, v3, 0x4

    and-int/lit8 v6, v6, 0xf

    aget-char v6, v5, v6

    aput-char v6, v0, v1

    add-int/lit8 v1, v1, 0x2

    and-int/lit8 v3, v3, 0xf

    .line 289
    aget-char v3, v5, v3

    aput-char v3, v0, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 292
    :cond_23
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method
