.class public abstract Lcom/android/server/wifi/hotspot2/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# static fields
.field private static final PLMNText:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 31
    const-string v0, "mnc*"

    const-string v1, "wlan"

    const-string v2, "org"

    const-string v3, "3gppnetwork"

    const-string v4, "mcc*"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/hotspot2/Utils;->PLMNText:[Ljava/lang/String;

    return-void
.end method

.method public static fromHex(CZ)I
    .registers 4

    const/16 v0, 0x39

    if-gt p0, v0, :cond_a

    const/16 v0, 0x30

    if-lt p0, v0, :cond_a

    sub-int/2addr p0, v0

    return p0

    :cond_a
    const/16 v0, 0x61

    if-lt p0, v0, :cond_15

    const/16 v0, 0x66

    if-gt p0, v0, :cond_15

    add-int/lit8 p0, p0, -0x57

    return p0

    :cond_15
    const/16 v0, 0x46

    if-gt p0, v0, :cond_20

    const/16 v0, 0x41

    if-lt p0, v0, :cond_20

    add-int/lit8 p0, p0, -0x37

    return p0

    :cond_20
    if-eqz p1, :cond_24

    const/4 p0, -0x1

    return p0

    .line 217
    :cond_24
    new-instance p1, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Bad hex-character: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static getMccMnc(Ljava/util/List;)Ljava/lang/String;
    .registers 7

    .line 101
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    sget-object v1, Lcom/android/server/wifi/hotspot2/Utils;->PLMNText:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_b

    return-object v2

    :cond_b
    const/4 v0, 0x0

    move v1, v0

    .line 105
    :goto_d
    sget-object v3, Lcom/android/server/wifi/hotspot2/Utils;->PLMNText:[Ljava/lang/String;

    array-length v4, v3

    if-ge v1, v4, :cond_37

    .line 106
    aget-object v3, v3, v1

    .line 107
    const-string v4, "*"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_23

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    goto :goto_27

    :cond_23
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    .line 108
    :goto_27
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5, v0, v3, v0, v4}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v3

    if-nez v3, :cond_34

    return-object v2

    :cond_34
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_37
    const/4 v1, 0x2

    .line 113
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v3, 0x3

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 114
    :goto_51
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_68

    .line 115
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x30

    if-lt v1, v3, :cond_67

    const/16 v3, 0x39

    if-le v1, v3, :cond_64

    goto :goto_67

    :cond_64
    add-int/lit8 v0, v0, 0x1

    goto :goto_51

    :cond_67
    :goto_67
    return-object v2

    :cond_68
    return-object p0
.end method

.method private static getRcoiPrefix(J)J
    .registers 6

    .line 0
    const-wide v0, 0xffffffffffL

    and-long/2addr v0, p0

    const-wide v2, 0xffff000000L

    and-long/2addr p0, v2

    const-wide/16 v2, 0x0

    cmp-long p0, p0, v2

    if-eqz p0, :cond_17

    const/16 p0, 0x10

    shr-long p0, v0, p0

    return-wide p0

    :cond_17
    return-wide v0
.end method

.method public static getRoamingType(Landroid/net/wifi/WifiConfiguration;)I
    .registers 5

    .line 372
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 375
    :cond_8
    iget-boolean v0, p0, Landroid/net/wifi/WifiConfiguration;->isHomeProviderNetwork:Z

    if-eqz v0, :cond_e

    const/4 p0, 0x2

    return p0

    .line 379
    :cond_e
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getSelectedRcoi()J

    move-result-wide v0

    .line 380
    invoke-static {v0, v1}, Lcom/android/server/wifi/hotspot2/Utils;->isFreeOpenRoaming(J)Z

    move-result p0

    if-eqz p0, :cond_1c

    const/4 p0, 0x4

    return p0

    .line 383
    :cond_1c
    invoke-static {v0, v1}, Lcom/android/server/wifi/hotspot2/Utils;->isSettledOpenRoaming(J)Z

    move-result p0

    if-eqz p0, :cond_24

    const/4 p0, 0x5

    return p0

    :cond_24
    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_2c

    const/4 p0, 0x3

    return p0

    :cond_2c
    const/4 p0, 0x6

    return p0
.end method

.method public static isFreeOpenRoaming(J)Z
    .registers 5

    .line 327
    invoke-static {p0, p1}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v0

    const/16 v1, 0x18

    const/4 v2, 0x0

    if-ge v0, v1, :cond_a

    return v2

    .line 328
    :cond_a
    invoke-static {p0, p1}, Lcom/android/server/wifi/hotspot2/Utils;->getRcoiPrefix(J)J

    move-result-wide p0

    const-wide/32 v0, 0x5a03ba

    cmp-long p0, p0, v0

    if-nez p0, :cond_17

    const/4 p0, 0x1

    return p0

    :cond_17
    return v2
.end method

.method public static isSettledOpenRoaming(J)Z
    .registers 5

    .line 346
    invoke-static {p0, p1}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v0

    const/16 v1, 0x18

    const/4 v2, 0x0

    if-ge v0, v1, :cond_a

    return v2

    .line 347
    :cond_a
    invoke-static {p0, p1}, Lcom/android/server/wifi/hotspot2/Utils;->getRcoiPrefix(J)J

    move-result-wide p0

    const-wide/32 v0, 0xbaa2d0

    cmp-long p0, p0, v0

    if-nez p0, :cond_17

    const/4 p0, 0x1

    return p0

    :cond_17
    return v2
.end method

.method public static macToString(J)Ljava/lang/String;
    .registers 10

    const-wide/high16 v0, -0x1000000000000L

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/16 v1, 0x8

    if-eqz v0, :cond_d

    move v0, v1

    goto :goto_e

    :cond_d
    const/4 v0, 0x6

    .line 86
    :goto_e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x1

    sub-int/2addr v0, v3

    mul-int/2addr v0, v1

    :goto_16
    if-ltz v0, :cond_4a

    if-eqz v3, :cond_1d

    const/4 v1, 0x0

    move v3, v1

    goto :goto_22

    :cond_1d
    const/16 v1, 0x3a

    .line 92
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_22
    ushr-long v4, p0, v0

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    const-wide/16 v6, 0xf

    cmp-long v1, v4, v6

    if-lez v1, :cond_32

    .line 95
    invoke-static {v4, v5}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_44

    :cond_32
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "0"

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4, v5}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_44
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, -0x8

    goto :goto_16

    .line 97
    :cond_4a
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseMac(Ljava/lang/String;)J
    .registers 7

    if-eqz p0, :cond_43

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    move-wide v2, v1

    move v1, v0

    .line 66
    :goto_7
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x1

    if-ge v0, v4, :cond_21

    .line 67
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4, v5}, Lcom/android/server/wifi/hotspot2/Utils;->fromHex(CZ)I

    move-result v4

    if-ltz v4, :cond_1e

    const/4 v5, 0x4

    shl-long/2addr v2, v5

    int-to-long v4, v4

    or-long/2addr v2, v4

    add-int/lit8 v1, v1, 0x1

    :cond_1e
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_21
    const/16 v0, 0xc

    if-lt v1, v0, :cond_2a

    and-int/lit8 v0, v1, 0x1

    if-eq v0, v5, :cond_2a

    return-wide v2

    .line 74
    :cond_2a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad MAC address: \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 62
    :cond_43
    const-string p0, "Null MAC adddress"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static roamingConsortiumsToString(Ljava/util/Collection;)Ljava/lang/String;
    .registers 7

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 137
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x1

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_47

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    if-eqz v1, :cond_1e

    const/4 v1, 0x0

    goto :goto_23

    .line 141
    :cond_1e
    const-string v5, ", "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    :goto_23
    invoke-static {v3, v4}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v3

    const/16 v4, 0x28

    if-le v3, v4, :cond_39

    .line 144
    const-string v3, "%06x"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a

    .line 146
    :cond_39
    const-string v3, "%010x"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a

    .line 149
    :cond_47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static roamingConsortiumsToString([J)Ljava/lang/String;
    .registers 6

    if-nez p0, :cond_5

    .line 125
    const-string p0, "null"

    return-object p0

    .line 127
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 128
    array-length v1, p0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_1b

    aget-wide v3, p0, v2

    .line 129
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 131
    :cond_1b
    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/Utils;->roamingConsortiumsToString(Ljava/util/Collection;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static splitDomain(Ljava/lang/String;)Ljava/util/List;
    .registers 5

    .line 45
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 46
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_13
    const/16 v0, 0x40

    .line 47
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_21

    add-int/lit8 v0, v0, 0x1

    .line 49
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 51
    :cond_21
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 52
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 53
    array-length v2, p0

    :goto_31
    if-ge v1, v2, :cond_3b

    aget-object v3, p0, v1

    .line 54
    invoke-virtual {v0, v3}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_31

    :cond_3b
    return-object v0
.end method

.method public static toHMS(J)Ljava/lang/String;
    .registers 11

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_7

    goto :goto_8

    :cond_7
    neg-long p0, p0

    :goto_8
    const-wide/16 v1, 0x3e8

    .line 269
    div-long v3, p0, v1

    mul-long/2addr v1, v3

    sub-long/2addr p0, v1

    const-wide/16 v1, 0x3c

    .line 273
    div-long v5, v3, v1

    mul-long v7, v5, v1

    sub-long/2addr v3, v7

    .line 277
    div-long v7, v5, v1

    mul-long/2addr v1, v7

    sub-long/2addr v5, v1

    if-gez v0, :cond_1e

    .line 280
    const-string v0, "-"

    goto :goto_20

    :cond_1e
    const-string v0, ""

    :goto_20
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%s%d:%02d:%02d.%03d"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
