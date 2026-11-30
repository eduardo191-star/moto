.class public Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field private mAffiliatedLinks:Ljava/util/List;

.field private mLinkId:I

.field private mMldMacAddress:Landroid/net/MacAddress;

.field private mPresent:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1246
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1282
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->mPresent:Z

    const/4 v0, -0x1

    .line 1283
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->mLinkId:I

    const/4 v0, 0x0

    .line 1284
    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->mMldMacAddress:Landroid/net/MacAddress;

    .line 1285
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->mAffiliatedLinks:Ljava/util/List;

    return-void
.end method

.method private parseCommonInfoField(Landroid/net/wifi/ScanResult$InformationElement;)I
    .registers 7

    .line 1320
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v1, 0x2

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    const/4 v2, 0x7

    const/4 v3, 0x0

    if-ge v0, v2, :cond_c

    return v3

    .line 1335
    :cond_c
    iget-object v2, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v4, 0x1

    aget-byte v2, v2, v4

    and-int/2addr v1, v2

    if-eqz v1, :cond_15

    return v3

    .line 1346
    :cond_15
    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v1, v1, v3

    and-int/lit8 v1, v1, 0x10

    const/16 v2, 0x9

    if-eqz v1, :cond_2f

    .line 1349
    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    const/16 v4, 0xa

    if-ge v1, v4, :cond_27

    return v3

    .line 1357
    :cond_27
    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v1, v1, v2

    and-int/lit8 v1, v1, 0xf

    iput v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->mLinkId:I

    :cond_2f
    const/4 v1, 0x3

    .line 1362
    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    .line 1363
    invoke-static {p1, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    .line 1362
    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->mMldMacAddress:Landroid/net/MacAddress;

    return v0
.end method

.method private parseLinkInfoField(Landroid/net/wifi/ScanResult$InformationElement;I)Z
    .registers 9

    .line 1425
    :goto_0
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v0, v0

    add-int/lit8 v1, p2, 0x5

    if-lt v0, v1, :cond_59

    .line 1426
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v0, v0, p2

    const/16 v1, 0xff

    and-int/2addr v0, v1

    .line 1427
    iget-object v2, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    add-int/lit8 v3, p2, 0x1

    aget-byte v2, v2, v3

    and-int/2addr v2, v1

    .line 1430
    iget-object v3, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v3, v3

    add-int/lit8 v4, p2, 0x2

    add-int/2addr v4, v2

    const/4 v5, 0x0

    if-lt v3, v4, :cond_58

    if-nez v2, :cond_21

    goto :goto_58

    :cond_21
    if-eqz v0, :cond_27

    add-int/lit8 v2, v2, 0x2

    add-int/2addr p2, v2

    goto :goto_0

    :cond_27
    if-ne v2, v1, :cond_47

    .line 1448
    new-instance v0, Lcom/android/server/wifi/util/InformationElementUtil$DefragmentElement;

    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/16 v2, 0xfe

    invoke-direct {v0, v1, p2, v5, v2}, Lcom/android/server/wifi/util/InformationElementUtil$DefragmentElement;-><init>([BIII)V

    .line 1454
    iget v1, v0, Lcom/android/server/wifi/util/InformationElementUtil$DefragmentElement;->bytesRead:I

    if-eqz v1, :cond_46

    .line 1455
    iget-object v0, v0, Lcom/android/server/wifi/util/InformationElementUtil$DefragmentElement;->bytes:[B

    if-nez v0, :cond_3b

    goto :goto_46

    .line 1458
    :cond_3b
    array-length v2, v0

    invoke-direct {p0, v0, v5, v2}, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->parsePerStaSubElement([BII)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_56

    :cond_46
    :goto_46
    return v5

    :cond_47
    add-int/lit8 v1, v2, 0x2

    .line 1463
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-direct {p0, v0, p2, v2}, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->parsePerStaSubElement([BII)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_56

    return v5

    :cond_56
    add-int/2addr p2, v1

    goto :goto_0

    :cond_58
    :goto_58
    return v5

    :cond_59
    const/4 p0, 0x1

    return p0
.end method

.method private parsePerStaSubElement([BII)Ljava/lang/Boolean;
    .registers 8

    .line 1370
    new-instance v0, Landroid/net/wifi/MloLink;

    invoke-direct {v0}, Landroid/net/wifi/MloLink;-><init>()V

    add-int/lit8 v1, p2, 0x2

    .line 1371
    aget-byte v2, p1, v1

    and-int/lit8 v2, v2, 0xf

    invoke-virtual {v0, v2}, Landroid/net/wifi/MloLink;->setLinkId(I)V

    add-int/lit8 v2, p2, 0x4

    .line 1375
    aget-byte v2, p1, v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v2, 0x4

    if-ge p3, v3, :cond_1b

    .line 1382
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    .line 1386
    :cond_1b
    aget-byte p3, p1, v1

    and-int/lit8 p3, p3, 0x20

    if-eqz p3, :cond_36

    const/4 p3, 0x7

    if-ge v2, p3, :cond_27

    .line 1394
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    :cond_27
    add-int/lit8 p3, p2, 0x5

    add-int/lit8 p2, p2, 0xb

    .line 1403
    invoke-static {p1, p3, p2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    .line 1402
    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p1

    .line 1401
    invoke-virtual {v0, p1}, Landroid/net/wifi/MloLink;->setApMacAddress(Landroid/net/MacAddress;)V

    .line 1405
    :cond_36
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->mAffiliatedLinks:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1406
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 5

    .line 1500
    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v1, 0xff

    if-ne v0, v1, :cond_38

    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->idExt:I

    const/16 v1, 0x6b

    if-ne v0, v1, :cond_38

    .line 1506
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v0, v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_13

    goto :goto_33

    .line 1516
    :cond_13
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v2, 0x0

    aget-byte v0, v0, v2

    and-int/lit8 v0, v0, 0x7

    if-eqz v0, :cond_1d

    goto :goto_33

    .line 1526
    :cond_1d
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v0, v0

    const/16 v2, 0x9

    if-ge v0, v2, :cond_25

    goto :goto_33

    .line 1534
    :cond_25
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->parseCommonInfoField(Landroid/net/wifi/ScanResult$InformationElement;)I

    move-result v0

    if-nez v0, :cond_2c

    goto :goto_33

    :cond_2c
    add-int/2addr v0, v1

    .line 1539
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->parseLinkInfoField(Landroid/net/wifi/ScanResult$InformationElement;I)Z

    move-result p1

    if-nez p1, :cond_34

    :goto_33
    return-void

    :cond_34
    const/4 p1, 0x1

    .line 1543
    iput-boolean p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->mPresent:Z

    return-void

    .line 1502
    :cond_38
    const-string p0, "Element id is not Multi-Link: "

    iget p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void
.end method

.method public getAffiliatedLinks()Ljava/util/List;
    .registers 2

    .line 1304
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->mAffiliatedLinks:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getLinkId()I
    .registers 1

    .line 1299
    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->mLinkId:I

    return p0
.end method

.method public getMldMacAddress()Landroid/net/MacAddress;
    .registers 1

    .line 1294
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->mMldMacAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method public isPresent()Z
    .registers 1

    .line 1289
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$MultiLink;->mPresent:Z

    return p0
.end method
