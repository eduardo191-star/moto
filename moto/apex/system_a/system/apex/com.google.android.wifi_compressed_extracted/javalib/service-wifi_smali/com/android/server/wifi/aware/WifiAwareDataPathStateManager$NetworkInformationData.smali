.class public abstract Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData;
.super Ljava/lang/Object;
.source "WifiAwareDataPathStateManager.java"


# static fields
.field static final WFA_OUI:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x3

    .line 1837
    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData;->WFA_OUI:[B

    return-void

    nop

    :array_a
    .array-data 1
        0x50t
        0x6ft
        -0x66t
    .end array-data
.end method

.method public static buildTlv(II)[B
    .registers 8

    const/4 v0, -0x1

    if-nez p0, :cond_7

    if-ne p1, v0, :cond_7

    const/4 p0, 0x0

    return-object p0

    .line 1850
    :cond_7
    new-instance v1, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    const/4 v2, 0x1

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;-><init>(II)V

    .line 1851
    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v4}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->setByteOrder(Ljava/nio/ByteOrder;)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    const/16 v4, 0x14

    .line 1852
    invoke-virtual {v1, v4}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->allocate(I)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    .line 1854
    sget-object v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData;->WFA_OUI:[B

    invoke-virtual {v1, v5}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->putRawByteArray([B)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    .line 1855
    invoke-virtual {v1, v3}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->putRawByte(B)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    if-eqz p0, :cond_27

    const/4 v3, 0x0

    int-to-short p0, p0

    .line 1858
    invoke-virtual {v1, v3, p0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->putShort(IS)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    :cond_27
    if-eq p1, v0, :cond_2d

    int-to-byte p0, p1

    .line 1861
    invoke-virtual {v1, v2, p0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->putByte(IB)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    .line 1864
    :cond_2d
    invoke-virtual {v1}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->getArray()[B

    move-result-object p0

    .line 1866
    invoke-virtual {v1, v4}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->allocate(I)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    .line 1867
    invoke-virtual {v1, v2, p0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->putByteArray(I[B)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    .line 1869
    invoke-virtual {v1}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->getArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static parseServiceInfoTlv([B)Landroid/util/Pair;
    .registers 10

    .line 1938
    array-length v0, p0

    const/4 v1, 0x0

    const-string v2, "WifiAwareDataPathStMgr"

    const/4 v3, 0x4

    if-ge v0, v3, :cond_d

    .line 1939
    const-string p0, "NetworkInformationData: invalid SERVICE_INFO_TYPE length"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_d
    const/4 v0, 0x0

    .line 1942
    aget-byte v4, p0, v0

    sget-object v5, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData;->WFA_OUI:[B

    aget-byte v6, v5, v0

    if-ne v4, v6, :cond_dc

    const/4 v4, 0x1

    aget-byte v6, p0, v4

    aget-byte v7, v5, v4

    if-ne v6, v7, :cond_dc

    const/4 v6, 0x2

    aget-byte v7, p0, v6

    aget-byte v5, v5, v6

    if-eq v7, v5, :cond_26

    goto/16 :goto_dc

    :cond_26
    const/4 v5, 0x3

    .line 1946
    aget-byte v7, p0, v5

    if-eq v7, v6, :cond_3f

    .line 1947
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "NetworkInformationData: invalid type -- "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-byte p0, p0, v5

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 1950
    :cond_3f
    new-instance v5, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;

    array-length v7, p0

    .line 1951
    invoke-static {p0, v3, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    invoke-direct {v5, v4, v6, p0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;-><init>(II[B)V

    .line 1952
    sget-object p0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v5, p0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;->setByteOrder(Ljava/nio/ByteOrder;)V

    .line 1953
    invoke-virtual {v5}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v3, -0x1

    :cond_53
    :goto_53
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_cf

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;

    .line 1954
    iget v7, v5, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->type:I

    if-eqz v7, :cond_9a

    if-eq v7, v4, :cond_79

    .line 1984
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "NetworkInformationData: ignoring unknown SERVICE_INFO.T -- "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v5, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->type:I

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_53

    .line 1973
    :cond_79
    iget v3, v5, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->length:I

    if-eq v3, v4, :cond_91

    .line 1974
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "NetworkInformationData: invalid transport protocol TLV length -- "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v5, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->length:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 1978
    :cond_91
    invoke-virtual {v5}, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->getByte()B

    move-result v3

    if-gez v3, :cond_53

    add-int/lit16 v3, v3, 0x100

    goto :goto_53

    .line 1956
    :cond_9a
    iget v0, v5, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->length:I

    if-eq v0, v6, :cond_b2

    .line 1957
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "NetworkInformationData: invalid port TLV length -- "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v5, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->length:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 1962
    :cond_b2
    invoke-virtual {v5}, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->getShort()S

    move-result v0

    if-gez v0, :cond_bb

    const/high16 v5, 0x10000

    add-int/2addr v0, v5

    :cond_bb
    if-nez v0, :cond_53

    .line 1967
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "NetworkInformationData: invalid port "

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 1989
    :cond_cf
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 1943
    :cond_dc
    :goto_dc
    const-string p0, "NetworkInformationData: unexpected OUI"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public static parseTlv([B)Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;
    .registers 11

    .line 1890
    const-string v0, "WifiAwareDataPathStMgr"

    const/4 v1, 0x0

    .line 1895
    :try_start_3
    new-instance v2, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;

    const/4 v3, 0x2

    const/4 v4, 0x1

    invoke-direct {v2, v4, v3, p0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;-><init>(II[B)V

    .line 1896
    sget-object p0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, p0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;->setByteOrder(Ljava/nio/ByteOrder;)V

    .line 1897
    invoke-virtual {v2}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x0

    const/4 v3, -0x1

    move-object v5, v1

    :goto_16
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_82

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;

    .line 1898
    iget v7, v6, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->type:I

    if-eqz v7, :cond_60

    if-eq v7, v4, :cond_41

    .line 1917
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "NetworkInformationData: ignoring unknown T -- "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v6, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->type:I

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_16

    :catch_3f
    move-exception p0

    goto :goto_88

    .line 1909
    :cond_41
    invoke-virtual {v6}, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->getRawData()[B

    move-result-object v2

    .line 1908
    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData;->parseServiceInfoTlv([B)Landroid/util/Pair;

    move-result-object v2

    if-nez v2, :cond_4c

    return-object v1

    .line 1913
    :cond_4c
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1914
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move v9, v3

    move v3, v2

    move v2, v9

    goto :goto_16

    .line 1900
    :cond_60
    iget v5, v6, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->length:I

    const/16 v7, 0x8

    if-eq v5, v7, :cond_7d

    .line 1901
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "NetworkInformationData: invalid IPv6 TLV -- length: "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v6, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->length:I

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 1905
    :cond_7d
    invoke-virtual {v6}, Landroid/net/wifi/aware/TlvBufferUtils$TlvElement;->getRawData()[B

    move-result-object v5
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_81} :catch_3f

    goto :goto_16

    .line 1926
    :cond_82
    new-instance p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;

    invoke-direct {p0, v2, v3, v5}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;-><init>(II[B)V

    return-object p0

    .line 1923
    :goto_88
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "NetworkInformationData: error parsing TLV -- "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method
