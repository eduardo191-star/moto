.class public Lcom/mediatek/networkpolicyservice/utils/NPSAddress;
.super Ljava/lang/Object;
.source "NPSAddress.java"


# static fields
.field private static final IPV4_PATTERN:Ljava/util/regex/Pattern;

.field private static final IPV6_HEX_COMPRESSED_PATTERN:Ljava/util/regex/Pattern;

.field private static final IPV6_IPV4_COMPATIBLE_PATTERN:Ljava/util/regex/Pattern;

.field private static final IPV6_STD_PATTERN:Ljava/util/regex/Pattern;

.field private static final IP_FORMAT_IPV4:I = 0x1

.field private static final IP_FORMAT_IPV6:I = 0x2

.field private static final IP_FORMAT_UNKONWN:I = 0x0

.field private static final TAG:Ljava/lang/String; = "NPSAddress"

.field private static final sIpv4AddrBroadAll:Ljava/lang/String; = "255.255.255.255"

.field private static final sIpv4AddrInvalid:Ljava/lang/String; = "0.0.0.0"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 52
    nop

    .line 53
    const-string v0, "^(25[0-5]|2[0-4]\\d|[0-1]?\\d?\\d)(\\.(25[0-5]|2[0-4]\\d|[0-1]?\\d?\\d)){3}$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->IPV4_PATTERN:Ljava/util/regex/Pattern;

    .line 56
    nop

    .line 57
    const-string v0, "^(?:[0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->IPV6_STD_PATTERN:Ljava/util/regex/Pattern;

    .line 59
    nop

    .line 60
    const-string v0, "^((?:[0-9A-Fa-f]{1,4}(?::[0-9A-Fa-f]{1,4})*)?)::((?:[0-9A-Fa-f]{1,4}(?::[0-9A-Fa-f]{1,4})*)?)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->IPV6_HEX_COMPRESSED_PATTERN:Ljava/util/regex/Pattern;

    .line 63
    nop

    .line 64
    const-string v0, "^::[fF]{4}:(25[0-5]|2[0-4]\\d|[0-1]?\\d?\\d)(\\.(25[0-5]|2[0-4]\\d|[0-1]?\\d?\\d)){3}$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->IPV6_IPV4_COMPATIBLE_PATTERN:Ljava/util/regex/Pattern;

    .line 63
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getMethodName(Z)Ljava/lang/String;
    .registers 3
    .param p0, "moreDepth"    # Z

    .line 237
    const/4 v0, 0x3

    .line 244
    .local v0, "layer":I
    const/4 v1, 0x0

    return-object v1
.end method

.method public static isIPv4Address(Ljava/lang/String;)Z
    .registers 2
    .param p0, "input"    # Ljava/lang/String;

    .line 74
    sget-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->IPV4_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    return v0
.end method

.method public static isIPv4MulticastAddress(Ljava/lang/String;)Z
    .registers 5
    .param p0, "input"    # Ljava/lang/String;

    .line 95
    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 97
    .local v0, "items":[Ljava/lang/String;
    array-length v1, v0

    const/4 v2, 0x0

    if-lez v1, :cond_1a

    .line 98
    aget-object v1, v0, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 101
    .local v1, "ipStartValue":I
    const/16 v3, 0xe0

    if-lt v1, v3, :cond_1a

    const/16 v3, 0xef

    if-gt v1, v3, :cond_1a

    .line 102
    const/4 v2, 0x1

    return v2

    .line 105
    .end local v1    # "ipStartValue":I
    :cond_1a
    return v2
.end method

.method public static isIPv4SourceAddress(Ljava/lang/String;)Z
    .registers 3
    .param p0, "input"    # Ljava/lang/String;

    .line 84
    const-string v0, "0.0.0.0/0"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1a

    .line 85
    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->isIPv4Address(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, "0.0.0.0"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_1a

    :cond_18
    const/4 v1, 0x0

    goto :goto_1b

    :cond_1a
    :goto_1a
    nop

    .line 84
    :goto_1b
    return v1
.end method

.method public static isIPv6Address(Ljava/lang/String;)Z
    .registers 2
    .param p0, "input"    # Ljava/lang/String;

    .line 144
    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->isIPv6StdAddress(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_15

    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->isIPv6HexCompressedAddress(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 145
    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->isIPv6IPv4CompatibleAddress(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 v0, 0x1

    .line 144
    :goto_16
    return v0
.end method

.method public static isIPv6HexCompressedAddress(Ljava/lang/String;)Z
    .registers 2
    .param p0, "input"    # Ljava/lang/String;

    .line 125
    sget-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->IPV6_HEX_COMPRESSED_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    return v0
.end method

.method public static isIPv6IPv4CompatibleAddress(Ljava/lang/String;)Z
    .registers 2
    .param p0, "input"    # Ljava/lang/String;

    .line 135
    sget-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->IPV6_IPV4_COMPATIBLE_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    return v0
.end method

.method public static isIPv6SourceAddress(Ljava/lang/String;)Z
    .registers 3
    .param p0, "input"    # Ljava/lang/String;

    .line 155
    const-string v0, "::/0"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_11

    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->isIPv6Address(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :cond_11
    :goto_11
    return v1
.end method

.method public static isIPv6StdAddress(Ljava/lang/String;)Z
    .registers 2
    .param p0, "input"    # Ljava/lang/String;

    .line 115
    sget-object v0, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->IPV6_STD_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    return v0
.end method

.method public static isIpPairValid(Ljava/lang/String;Ljava/lang/String;II)Z
    .registers 9
    .param p0, "srcIp"    # Ljava/lang/String;
    .param p1, "dstIp"    # Ljava/lang/String;
    .param p2, "srcPort"    # I
    .param p3, "dstPort"    # I

    .line 169
    const/4 v0, 0x0

    .line 170
    .local v0, "srcFormat":I
    const/4 v1, 0x0

    .line 174
    .local v1, "dstFormat":I
    const/4 v2, 0x0

    const/4 v3, -0x1

    if-lt p2, v3, :cond_df

    const v4, 0xffff

    if-gt p2, v4, :cond_df

    if-lt p3, v3, :cond_df

    if-le p3, v4, :cond_11

    goto/16 :goto_df

    .line 179
    :cond_11
    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->isIPv4SourceAddress(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 180
    const/4 v0, 0x1

    goto :goto_20

    .line 181
    :cond_19
    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->isIPv6SourceAddress(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c8

    .line 182
    const/4 v0, 0x2

    .line 188
    :goto_20
    invoke-static {p1}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->isIPv4Address(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 189
    const/4 v1, 0x1

    goto :goto_2f

    .line 190
    :cond_28
    invoke-static {p1}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->isIPv6Address(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b1

    .line 191
    const/4 v1, 0x2

    .line 198
    :goto_2f
    if-eq v0, v1, :cond_52

    .line 199
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "not match, srcIp:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", dstIp:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->logd(Ljava/lang/String;)V

    .line 200
    return v2

    .line 204
    :cond_52
    const/4 v3, 0x1

    if-ne v1, v3, :cond_b0

    .line 207
    const-string v4, "127"

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_74

    .line 208
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "violate, loopback address, dstIp:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->logd(Ljava/lang/String;)V

    .line 209
    return v2

    .line 213
    :cond_74
    const-string v4, "255.255.255.255"

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-ne v4, v3, :cond_93

    .line 214
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "violate, broadcast, dstIp:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->logd(Ljava/lang/String;)V

    .line 215
    return v2

    .line 219
    :cond_93
    invoke-static {p1}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->isIPv4MulticastAddress(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b0

    .line 220
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "violate, multicasting, dstIp:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->logd(Ljava/lang/String;)V

    .line 221
    return v2

    .line 224
    :cond_b0
    return v3

    .line 193
    :cond_b1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dstip unknown:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->logd(Ljava/lang/String;)V

    .line 194
    return v2

    .line 184
    :cond_c8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "srcIp unknown:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->logd(Ljava/lang/String;)V

    .line 185
    return v2

    .line 175
    :cond_df
    :goto_df
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "invalid port, src:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", dst:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->logd(Ljava/lang/String;)V

    .line 176
    return v2
.end method

.method private static logd(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPSAddress"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    return-void
.end method

.method private static loge(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 265
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPSAddress"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    return-void
.end method

.method private static loge(ZLjava/lang/String;)V
    .registers 4
    .param p0, "moreDepth"    # Z
    .param p1, "message"    # Ljava/lang/String;

    .line 273
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPSAddress"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    return-void
.end method

.method private static logi(Ljava/lang/String;)V
    .registers 3
    .param p0, "message"    # Ljava/lang/String;

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JXNPS: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/networkpolicyservice/utils/NPSAddress;->getMethodName(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NPSAddress"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    return-void
.end method
