.class public Lcom/android/server/wifi/util/InformationElementUtil$Rnr;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field private mAffiliatedMloLinks:Ljava/util/List;

.field private mPresent:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 341
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 353
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Rnr;->mPresent:Z

    .line 354
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Rnr;->mAffiliatedMloLinks:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 406
    iget v2, v1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v3, 0xc9

    if-ne v2, v3, :cond_ad

    const/4 v3, 0x0

    .line 411
    :goto_b
    iget-object v4, v1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v4, v4

    add-int/lit8 v5, v3, 0x4

    const/4 v6, 0x1

    if-le v4, v5, :cond_aa

    .line 412
    iget-object v4, v1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v4, v4, v3

    and-int/lit16 v4, v4, 0xf0

    const/4 v7, 0x4

    shr-int/2addr v4, v7

    add-int/2addr v4, v6

    .line 417
    iget-object v8, v1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    add-int/lit8 v9, v3, 0x1

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    if-eq v8, v7, :cond_2f

    const/16 v9, 0x10

    if-lt v8, v9, :cond_2b

    goto :goto_2f

    :cond_2b
    move/from16 v16, v7

    goto/16 :goto_a4

    .line 424
    :cond_2f
    :goto_2f
    iget-object v9, v1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v9, v9

    mul-int v10, v8, v4

    add-int/2addr v10, v5

    if-ge v9, v10, :cond_38

    goto :goto_5a

    :cond_38
    const/4 v9, -0x1

    if-ne v8, v7, :cond_3d

    move v10, v9

    goto :goto_44

    :cond_3d
    const/16 v10, 0xd

    move/from16 v17, v10

    move v10, v6

    move/from16 v6, v17

    .line 445
    :goto_44
    iget-object v11, v1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    add-int/lit8 v12, v3, 0x2

    aget-byte v11, v11, v12

    and-int/lit16 v11, v11, 0xff

    .line 447
    iget-object v12, v1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    add-int/lit8 v13, v3, 0x3

    aget-byte v12, v12, v13

    and-int/lit16 v12, v12, 0xff

    .line 449
    invoke-static {v11, v12}, Landroid/net/wifi/ScanResult;->getBandFromOpClass(II)I

    move-result v11

    if-nez v11, :cond_5b

    :goto_5a
    return-void

    :cond_5b
    const/4 v13, 0x0

    :goto_5c
    if-ge v13, v4, :cond_2b

    .line 459
    iget-object v14, v1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    add-int v15, v5, v6

    aget-byte v14, v14, v15

    and-int/lit16 v14, v14, 0xff

    if-nez v14, :cond_9c

    .line 463
    iget-object v14, v1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    add-int/lit8 v15, v15, 0x1

    aget-byte v14, v14, v15

    and-int/lit8 v14, v14, 0xf

    .line 465
    new-instance v15, Landroid/net/wifi/MloLink;

    invoke-direct {v15}, Landroid/net/wifi/MloLink;-><init>()V

    .line 466
    invoke-virtual {v15, v14}, Landroid/net/wifi/MloLink;->setLinkId(I)V

    .line 467
    invoke-virtual {v15, v11}, Landroid/net/wifi/MloLink;->setBand(I)V

    .line 468
    invoke-virtual {v15, v12}, Landroid/net/wifi/MloLink;->setChannel(I)V

    if-eq v10, v9, :cond_94

    add-int v14, v5, v10

    .line 471
    iget-object v2, v1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    move/from16 v16, v7

    add-int/lit8 v7, v14, 0x6

    .line 472
    invoke-static {v2, v14, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    .line 471
    invoke-static {v2}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/net/wifi/MloLink;->setApMacAddress(Landroid/net/MacAddress;)V

    goto :goto_96

    :cond_94
    move/from16 v16, v7

    .line 476
    :goto_96
    iget-object v2, v0, Lcom/android/server/wifi/util/InformationElementUtil$Rnr;->mAffiliatedMloLinks:Ljava/util/List;

    invoke-interface {v2, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9e

    :cond_9c
    move/from16 v16, v7

    :goto_9e
    add-int/2addr v5, v8

    add-int/lit8 v13, v13, 0x1

    move/from16 v7, v16

    goto :goto_5c

    :goto_a4
    mul-int/2addr v4, v8

    add-int/lit8 v4, v4, 0x4

    add-int/2addr v3, v4

    goto/16 :goto_b

    .line 486
    :cond_aa
    iput-boolean v6, v0, Lcom/android/server/wifi/util/InformationElementUtil$Rnr;->mPresent:Z

    return-void

    .line 407
    :cond_ad
    const-string v0, "Element id is not RNR"

    invoke-static {v0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public getAffiliatedMloLinks()Ljava/util/List;
    .registers 1

    .line 367
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Rnr;->mAffiliatedMloLinks:Ljava/util/List;

    return-object p0
.end method

.method public isPresent()Z
    .registers 1

    .line 360
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$Rnr;->mPresent:Z

    return p0
.end method
