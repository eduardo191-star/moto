.class public Lcom/android/server/nearby/presence/ExtendedAdvertisement;
.super Lcom/android/server/nearby/presence/Advertisement;
.source "ExtendedAdvertisement.java"


# instance fields
.field private final mData:[B

.field private final mDataElements:Ljava/util/List;

.field private final mKeySeed:[B


# direct methods
.method private constructor <init>(I[B[B[BLjava/util/List;Ljava/util/List;)V
    .registers 8

    .line 79
    invoke-direct {p0}, Lcom/android/server/nearby/presence/Advertisement;-><init>()V

    const/4 v0, 0x1

    .line 80
    iput v0, p0, Lcom/android/server/nearby/presence/Advertisement;->mVersion:I

    .line 81
    iput p1, p0, Lcom/android/server/nearby/presence/Advertisement;->mIdentityType:I

    .line 82
    iput-object p2, p0, Lcom/android/server/nearby/presence/Advertisement;->mIdentity:[B

    .line 83
    iput-object p3, p0, Lcom/android/server/nearby/presence/Advertisement;->mSalt:[B

    .line 84
    iput-object p4, p0, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->mKeySeed:[B

    .line 85
    iput-object p6, p0, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->mDataElements:Ljava/util/List;

    .line 86
    iput-object p5, p0, Lcom/android/server/nearby/presence/Advertisement;->mActions:Ljava/util/List;

    .line 87
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->toBytesInternal()[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->mData:[B

    return-void
.end method

.method public static createFromRequest(Landroid/nearby/PresenceBroadcastRequest;)Lcom/android/server/nearby/presence/ExtendedAdvertisement;
    .registers 12

    .line 97
    invoke-virtual {p0}, Landroid/nearby/PresenceBroadcastRequest;->getVersion()I

    move-result v0

    const/4 v1, 0x0

    const-string v2, "NearbyService"

    const/4 v3, 0x1

    if-eq v0, v3, :cond_10

    .line 98
    const-string p0, "ExtendedAdvertisement only supports V1 now."

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 102
    :cond_10
    invoke-virtual {p0}, Landroid/nearby/PresenceBroadcastRequest;->getSalt()[B

    move-result-object v6

    .line 103
    array-length v0, v6

    const/4 v4, 0x2

    const/16 v5, 0x10

    if-eq v0, v4, :cond_23

    array-length v0, v6

    if-eq v0, v5, :cond_23

    .line 104
    const-string p0, "Salt does not match correct length"

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 108
    :cond_23
    invoke-virtual {p0}, Landroid/nearby/PresenceBroadcastRequest;->getCredential()Landroid/nearby/PrivateCredential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/nearby/PrivateCredential;->getMetadataEncryptionKey()[B

    move-result-object v0

    .line 109
    invoke-virtual {p0}, Landroid/nearby/PresenceBroadcastRequest;->getCredential()Landroid/nearby/PrivateCredential;

    move-result-object v4

    invoke-virtual {v4}, Landroid/nearby/PrivateCredential;->getAuthenticityKey()[B

    move-result-object v7

    .line 110
    array-length v4, v0

    if-eq v4, v5, :cond_3c

    .line 111
    const-string p0, "Identity does not match correct length"

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 115
    :cond_3c
    invoke-virtual {p0}, Landroid/nearby/PresenceBroadcastRequest;->getActions()Ljava/util/List;

    move-result-object v8

    .line 116
    invoke-virtual {p0}, Landroid/nearby/PresenceBroadcastRequest;->getExtendedProperties()Ljava/util/List;

    move-result-object v9

    .line 118
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_48
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_68

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 119
    new-instance v4, Landroid/nearby/DataElement;

    int-to-byte v2, v2

    new-array v5, v3, [B

    const/4 v10, 0x0

    aput-byte v2, v5, v10

    const/4 v2, 0x6

    invoke-direct {v4, v2, v5}, Landroid/nearby/DataElement;-><init>(I[B)V

    invoke-interface {v9, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_48

    .line 122
    :cond_68
    new-instance v3, Lcom/android/server/nearby/presence/ExtendedAdvertisement;

    .line 123
    invoke-virtual {p0}, Landroid/nearby/PresenceBroadcastRequest;->getCredential()Landroid/nearby/PrivateCredential;

    move-result-object p0

    invoke-virtual {p0}, Landroid/nearby/PrivateCredential;->getIdentityType()I

    move-result v4

    move-object v5, v0

    invoke-direct/range {v3 .. v9}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;-><init>(I[B[B[BLjava/util/List;Ljava/util/List;)V

    return-object v3
.end method

.method public static fromBytes([BLandroid/nearby/PublicCredential;)Lcom/android/server/nearby/presence/ExtendedAdvertisement;
    .registers 24

    move-object/from16 v0, p0

    .line 138
    invoke-static {v0}, Lcom/android/server/nearby/presence/ExtendedAdvertisementUtils;->getVersion([B)I

    move-result v1

    .line 139
    const-string v2, "NearbyService"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v4, :cond_1e

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "ExtendedAdvertisement is used in V1 only and version is "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 144
    :cond_1e
    invoke-virtual/range {p1 .. p1}, Landroid/nearby/PublicCredential;->getAuthenticityKey()[B

    move-result-object v8

    .line 145
    invoke-virtual/range {p1 .. p1}, Landroid/nearby/PublicCredential;->getEncryptedMetadataKeyTag()[B

    move-result-object v5

    if-eqz v8, :cond_2a

    if-nez v5, :cond_2e

    :cond_2a
    move-object/from16 v17, v3

    goto/16 :goto_14a

    :cond_2e
    const/4 v6, 0x0

    .line 152
    aget-byte v7, v0, v6

    new-array v10, v4, [B

    aput-byte v7, v10, v6

    .line 155
    aget-byte v7, v0, v4

    new-array v11, v4, [B

    aput-byte v7, v11, v6

    const/4 v7, 0x2

    .line 158
    invoke-static {v0, v7}, Lcom/android/server/nearby/presence/ExtendedAdvertisementUtils;->getDataElementHeader([BI)[B

    move-result-object v12

    .line 159
    invoke-static {v1, v12}, Lcom/android/server/nearby/presence/DataElementHeader;->fromBytes(I[B)Lcom/android/server/nearby/presence/DataElementHeader;

    move-result-object v9

    if-nez v9, :cond_4c

    .line 161
    const-string v0, "Cannot find salt."

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 164
    :cond_4c
    invoke-virtual {v9}, Lcom/android/server/nearby/presence/DataElementHeader;->getDataType()I

    move-result v13

    const/16 v14, 0x10

    if-eqz v13, :cond_5c

    if-eq v13, v14, :cond_5c

    .line 166
    const-string v0, "First data element has to be Salt or Encryption Info."

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 169
    :cond_5c
    array-length v15, v12

    add-int/2addr v7, v15

    .line 170
    invoke-virtual {v9}, Lcom/android/server/nearby/presence/DataElementHeader;->getDataLength()I

    move-result v15

    new-array v15, v15, [B

    move-object/from16 v17, v3

    move v3, v6

    .line 171
    :goto_67
    invoke-virtual {v9}, Lcom/android/server/nearby/presence/DataElementHeader;->getDataLength()I

    move-result v6

    if-ge v3, v6, :cond_77

    add-int/lit8 v6, v7, 0x1

    .line 172
    aget-byte v7, v0, v7

    aput-byte v7, v15, v3

    add-int/lit8 v3, v3, 0x1

    move v7, v6

    goto :goto_67

    .line 174
    :cond_77
    invoke-static {v13, v15}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->getNonce(I[B)[B

    move-result-object v3

    if-nez v3, :cond_7e

    return-object v17

    :cond_7e
    if-nez v13, :cond_83

    move-object v6, v15

    move-object v13, v6

    goto :goto_8d

    .line 179
    :cond_83
    new-instance v6, Lcom/android/server/nearby/presence/EncryptionInfo;

    invoke-direct {v6, v15}, Lcom/android/server/nearby/presence/EncryptionInfo;-><init>([B)V

    invoke-virtual {v6}, Lcom/android/server/nearby/presence/EncryptionInfo;->getSalt()[B

    move-result-object v6

    move-object v13, v15

    .line 182
    :goto_8d
    invoke-static {v0, v7}, Lcom/android/server/nearby/presence/ExtendedAdvertisementUtils;->getDataElementHeader([BI)[B

    move-result-object v15

    .line 184
    invoke-static {v1, v15}, Lcom/android/server/nearby/presence/DataElementHeader;->fromBytes(I[B)Lcom/android/server/nearby/presence/DataElementHeader;

    move-result-object v9

    if-eqz v9, :cond_145

    .line 185
    invoke-virtual {v9}, Lcom/android/server/nearby/presence/DataElementHeader;->getDataLength()I

    move-result v4

    if-eq v4, v14, :cond_9f

    goto/16 :goto_145

    .line 189
    :cond_9f
    array-length v4, v15

    add-int/2addr v7, v4

    .line 191
    invoke-virtual {v9}, Lcom/android/server/nearby/presence/DataElementHeader;->getDataType()I

    move-result v4

    invoke-static {v4}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->toPresenceCredentialIdentityType(I)I

    move-result v4

    const/4 v9, 0x1

    if-eq v4, v9, :cond_b5

    const/4 v9, 0x3

    if-eq v4, v9, :cond_b5

    .line 194
    const-string v0, "Only supports encrypted advertisement."

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-object v17

    .line 198
    :cond_b5
    invoke-static {}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->getInstance()Lcom/android/server/nearby/util/encryption/CryptorMicImp;

    move-result-object v9

    .line 199
    array-length v14, v0

    sub-int/2addr v14, v7

    invoke-virtual {v9}, Lcom/android/server/nearby/util/encryption/Cryptor;->getSignatureLength()I

    move-result v18

    sub-int v14, v14, v18

    move/from16 v18, v4

    new-array v4, v14, [B

    move-object/from16 v19, v6

    const/4 v6, 0x0

    .line 200
    invoke-static {v0, v7, v4, v6, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 201
    invoke-virtual {v9, v4, v3, v8}, Lcom/android/server/nearby/util/encryption/Cryptor;->decrypt([B[B[B)[B

    move-result-object v7

    if-nez v7, :cond_d2

    return-object v17

    :cond_d2
    move-object/from16 v16, v3

    const/16 v14, 0x10

    .line 209
    new-array v3, v14, [B

    .line 210
    invoke-static {v7, v6, v3, v6, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 213
    invoke-static {v3, v8}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->generateMetadataEncryptionKeyTag([B[B)[B

    move-result-object v6

    .line 215
    invoke-static {v6, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-nez v5, :cond_eb

    .line 216
    const-string v0, "The calculated metadata encryption key tag is different from the metadata encryption key unsigned adv tag in the SharedCredential."

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v17

    .line 222
    :cond_eb
    invoke-virtual {v9}, Lcom/android/server/nearby/util/encryption/Cryptor;->getSignatureLength()I

    move-result v5

    new-array v5, v5, [B

    .line 223
    array-length v6, v0

    .line 224
    invoke-virtual {v9}, Lcom/android/server/nearby/util/encryption/Cryptor;->getSignatureLength()I

    move-result v20

    sub-int v6, v6, v20

    .line 225
    invoke-virtual {v9}, Lcom/android/server/nearby/util/encryption/Cryptor;->getSignatureLength()I

    move-result v14

    move-object/from16 v21, v3

    const/4 v3, 0x0

    .line 223
    invoke-static {v0, v6, v5, v3, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v0, v9

    .line 226
    sget-object v9, Lcom/android/server/nearby/presence/PresenceConstants;->PRESENCE_UUID_BYTES:[B

    move-object/from16 v14, v16

    const/16 v3, 0x10

    move-object/from16 v16, v4

    filled-new-array/range {v9 .. v16}, [[B

    move-result-object v4

    invoke-static {v4}, Lcom/android/server/nearby/util/ArrayUtils;->concatByteArrays([[B)[B

    move-result-object v4

    .line 230
    invoke-virtual {v0, v4, v8, v5}, Lcom/android/server/nearby/util/encryption/Cryptor;->verify([B[B[B)Z

    move-result v0

    if-nez v0, :cond_11f

    .line 231
    const-string v0, "HMAC tag not match."

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v17

    .line 235
    :cond_11f
    array-length v0, v7

    sub-int/2addr v0, v3

    new-array v2, v0, [B

    const/4 v6, 0x0

    .line 236
    invoke-static {v7, v3, v2, v6, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 238
    invoke-static {v1, v2}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->getDataElementsFromBytes(I[B)Ljava/util/List;

    move-result-object v10

    .line 239
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_132

    return-object v17

    .line 242
    :cond_132
    invoke-static {v10}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->getActionsFromDataElements(Ljava/util/List;)Ljava/util/List;

    move-result-object v9

    if-nez v9, :cond_139

    return-object v17

    .line 246
    :cond_139
    new-instance v4, Lcom/android/server/nearby/presence/ExtendedAdvertisement;

    move/from16 v5, v18

    move-object/from16 v7, v19

    move-object/from16 v6, v21

    invoke-direct/range {v4 .. v10}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;-><init>(I[B[B[BLjava/util/List;Ljava/util/List;)V

    return-object v4

    .line 186
    :cond_145
    :goto_145
    const-string v0, "The second element has to be a 16-bytes identity."

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :goto_14a
    return-object v17
.end method

.method private static getActionsFromDataElements(Ljava/util/List;)Ljava/util/List;
    .registers 5

    .line 479
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 480
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9
    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/nearby/DataElement;

    .line 481
    invoke-virtual {v1}, Landroid/nearby/DataElement;->getKey()I

    move-result v2

    const/4 v3, 0x6

    if-ne v2, v3, :cond_9

    .line 482
    invoke-virtual {v1}, Landroid/nearby/DataElement;->getValue()[B

    move-result-object v1

    .line 483
    array-length v2, v1

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2d

    .line 484
    const-string p0, "NearbyService"

    const-string v0, "Action should be only 1 byte."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    :cond_2d
    const/4 v2, 0x0

    .line 487
    aget-byte v1, v1, v2

    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_3c
    return-object v0
.end method

.method private getCiphertext([BLjava/util/List;)[B
    .registers 6

    .line 412
    invoke-static {}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->getInstance()Lcom/android/server/nearby/util/encryption/CryptorMicImp;

    move-result-object v0

    .line 413
    iget-object v1, p0, Lcom/android/server/nearby/presence/Advertisement;->mIdentity:[B

    .line 414
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/nearby/DataElement;

    .line 416
    invoke-static {v2}, Lcom/android/server/nearby/presence/ExtendedAdvertisementUtils;->convertDataElementToBytes(Landroid/nearby/DataElement;)[B

    move-result-object v2

    filled-new-array {v1, v2}, [[B

    move-result-object v1

    .line 415
    invoke-static {v1}, Lcom/android/server/nearby/util/ArrayUtils;->concatByteArrays([[B)[B

    move-result-object v1

    goto :goto_a

    .line 418
    :cond_23
    iget-object p0, p0, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->mKeySeed:[B

    invoke-virtual {v0, v1, p1, p0}, Lcom/android/server/nearby/util/encryption/Cryptor;->encrypt([B[B[B)[B

    move-result-object p0

    return-object p0
.end method

.method private static getDataElementsFromBytes(I[B)Ljava/util/List;
    .registers 10

    .line 423
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 424
    invoke-static {p1}, Lcom/android/server/nearby/util/ArrayUtils;->isEmpty([B)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_66

    :cond_c
    const/4 v1, 0x0

    move v2, v1

    .line 428
    :goto_e
    array-length v3, p1

    if-ge v2, v3, :cond_66

    .line 430
    invoke-static {p1, v2}, Lcom/android/server/nearby/presence/ExtendedAdvertisementUtils;->getDataElementHeader([BI)[B

    move-result-object v3

    .line 431
    invoke-static {p0, v3}, Lcom/android/server/nearby/presence/DataElementHeader;->fromBytes(I[B)Lcom/android/server/nearby/presence/DataElementHeader;

    move-result-object v4

    .line 432
    array-length v3, v3

    add-int/2addr v2, v3

    .line 433
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v4}, Lcom/android/server/nearby/presence/DataElementHeader;->getDataType()I

    move-result v3

    .line 434
    invoke-static {v3}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->isSaltOrIdentity(I)Z

    move-result v5

    if-eqz v5, :cond_46

    .line 435
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Type "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is duplicated. There should be only one salt and one identity in the advertisement."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NearbyService"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 439
    :cond_46
    invoke-virtual {v4}, Lcom/android/server/nearby/presence/DataElementHeader;->getDataLength()I

    move-result v5

    new-array v5, v5, [B

    move v6, v1

    .line 440
    :goto_4d
    invoke-virtual {v4}, Lcom/android/server/nearby/presence/DataElementHeader;->getDataLength()I

    move-result v7

    if-ge v6, v7, :cond_5d

    add-int/lit8 v7, v2, 0x1

    .line 441
    aget-byte v2, p1, v2

    aput-byte v2, v5, v6

    add-int/lit8 v6, v6, 0x1

    move v2, v7

    goto :goto_4d

    .line 443
    :cond_5d
    new-instance v4, Landroid/nearby/DataElement;

    invoke-direct {v4, v3, v5}, Landroid/nearby/DataElement;-><init>(I[B)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :cond_66
    :goto_66
    return-object v0
.end method

.method private static getNonce(I[B)[B
    .registers 6

    const/4 v0, 0x2

    .line 451
    const-string v1, "NearbyService"

    const/4 v2, 0x0

    if-nez p0, :cond_16

    .line 452
    :try_start_6
    array-length p0, p1

    if-eq p0, v0, :cond_11

    .line 453
    const-string p0, "Salt DataElement needs to be 2 bytes."

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :catch_f
    move-exception p0

    goto :goto_3c

    .line 456
    :cond_11
    invoke-static {p1}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->generateAdvNonce([B)[B

    move-result-object p0
    :try_end_15
    .catch Ljava/security/GeneralSecurityException; {:try_start_6 .. :try_end_15} :catch_f

    return-object p0

    :cond_16
    const/16 v3, 0x10

    if-ne p0, v3, :cond_41

    .line 459
    :try_start_1a
    new-instance p0, Lcom/android/server/nearby/presence/EncryptionInfo;

    invoke-direct {p0, p1}, Lcom/android/server/nearby/presence/EncryptionInfo;-><init>([B)V

    .line 460
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/EncryptionInfo;->getEncodingScheme()I

    move-result p1

    if-eqz p1, :cond_2d

    .line 461
    const-string p0, "Not support Signature yet."

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :catch_2b
    move-exception p0

    goto :goto_36

    .line 464
    :cond_2d
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/EncryptionInfo;->getSalt()[B

    move-result-object p0

    invoke-static {p0, v0}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->generateAdvNonce([BI)[B

    move-result-object p0
    :try_end_35
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1a .. :try_end_35} :catch_2b
    .catch Ljava/security/GeneralSecurityException; {:try_start_1a .. :try_end_35} :catch_f

    return-object p0

    .line 466
    :goto_36
    :try_start_36
    const-string p1, "Salt DataElement needs to be 17 bytes."

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3b
    .catch Ljava/security/GeneralSecurityException; {:try_start_36 .. :try_end_3b} :catch_f

    return-object v2

    .line 471
    :goto_3c
    const-string p1, "Failed to decrypt metadata encryption key."

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_41
    return-object v2
.end method

.method private static isSaltOrIdentity(I)Z
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eqz p0, :cond_15

    const/16 v1, 0x10

    if-eq p0, v1, :cond_15

    if-eq p0, v0, :cond_15

    const/4 v1, 0x2

    if-eq p0, v1, :cond_15

    const/4 v1, 0x4

    if-eq p0, v1, :cond_15

    const/4 v1, 0x3

    if-ne p0, v1, :cond_13

    goto :goto_15

    :cond_13
    const/4 p0, 0x0

    return p0

    :cond_15
    :goto_15
    return v0
.end method

.method private static toDataType(I)I
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_b

    const/4 v1, 0x3

    if-eq p0, v1, :cond_a

    return v1

    :cond_a
    return v0

    :cond_b
    const/4 p0, 0x4

    return p0

    :cond_d
    return v0
.end method

.method private static toPresenceCredentialIdentityType(I)I
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v0, 0x2

    if-eq p0, v0, :cond_c

    const/4 v1, 0x4

    if-eq p0, v1, :cond_b

    const/4 p0, 0x0

    return p0

    :cond_b
    return v0

    :cond_c
    const/4 p0, 0x3

    return p0

    :cond_e
    return v0
.end method


# virtual methods
.method public getDataElements()Ljava/util/List;
    .registers 2

    .line 381
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->mDataElements:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public toBytes()[B
    .registers 1

    .line 295
    iget-object p0, p0, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->mData:[B

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public toBytesInternal()[B
    .registers 13

    .line 301
    const-string v0, "NearbyService"

    const/4 v1, 0x0

    .line 306
    :try_start_3
    iget-object v2, p0, Lcom/android/server/nearby/presence/Advertisement;->mSalt:[B

    array-length v2, v2

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/16 v5, 0x10

    if-eq v2, v4, :cond_29

    if-eq v2, v5, :cond_17

    .line 317
    const-string p0, "Invalid salt size."

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :catch_14
    move-exception p0

    goto/16 :goto_cc

    .line 312
    :cond_17
    new-instance v2, Landroid/nearby/DataElement;

    iget-object v6, p0, Lcom/android/server/nearby/presence/Advertisement;->mSalt:[B

    .line 313
    invoke-static {v3, v6}, Lcom/android/server/nearby/presence/EncryptionInfo;->toByte(I[B)[B

    move-result-object v3

    invoke-direct {v2, v5, v3}, Landroid/nearby/DataElement;-><init>(I[B)V

    .line 314
    iget-object v3, p0, Lcom/android/server/nearby/presence/Advertisement;->mSalt:[B

    invoke-static {v3, v4}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->generateAdvNonce([BI)[B

    move-result-object v3

    goto :goto_36

    .line 308
    :cond_29
    new-instance v2, Landroid/nearby/DataElement;

    iget-object v6, p0, Lcom/android/server/nearby/presence/Advertisement;->mSalt:[B

    invoke-direct {v2, v3, v6}, Landroid/nearby/DataElement;-><init>(I[B)V

    .line 309
    iget-object v3, p0, Lcom/android/server/nearby/presence/Advertisement;->mSalt:[B

    invoke-static {v3}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->generateAdvNonce([B)[B

    move-result-object v3
    :try_end_36
    .catch Ljava/security/GeneralSecurityException; {:try_start_3 .. :try_end_36} :catch_14

    .line 326
    :goto_36
    invoke-static {v2}, Lcom/android/server/nearby/presence/ExtendedAdvertisementUtils;->convertDataElementToBytes(Landroid/nearby/DataElement;)[B

    move-result-object v2

    .line 327
    array-length v6, v2

    .line 329
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getIdentityType()I

    move-result v7

    invoke-static {v7}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->toDataType(I)I

    move-result v7

    .line 330
    new-instance v8, Lcom/android/server/nearby/presence/DataElementHeader;

    iget-object v9, p0, Lcom/android/server/nearby/presence/Advertisement;->mIdentity:[B

    array-length v9, v9

    const/4 v10, 0x1

    invoke-direct {v8, v10, v7, v9}, Lcom/android/server/nearby/presence/DataElementHeader;-><init>(III)V

    .line 331
    invoke-virtual {v8}, Lcom/android/server/nearby/presence/DataElementHeader;->toBytes()[B

    move-result-object v7

    .line 332
    array-length v8, v7

    add-int/2addr v6, v8

    .line 333
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->getDataElements()Ljava/util/List;

    move-result-object v8

    .line 334
    invoke-direct {p0, v3, v8}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->getCiphertext([BLjava/util/List;)[B

    move-result-object v8

    if-nez v8, :cond_5d

    return-object v1

    .line 338
    :cond_5d
    array-length v9, v8

    add-int/2addr v6, v9

    add-int/2addr v6, v5

    .line 341
    iput v6, p0, Lcom/android/server/nearby/presence/Advertisement;->mLength:I

    .line 343
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getVersion()I

    move-result v9

    invoke-static {v9}, Lcom/android/server/nearby/presence/ExtendedAdvertisementUtils;->constructHeader(I)B

    move-result v9

    .line 344
    iget v10, p0, Lcom/android/server/nearby/presence/Advertisement;->mLength:I

    add-int/lit8 v11, v10, 0x1

    iput v11, p0, Lcom/android/server/nearby/presence/Advertisement;->mLength:I

    const/16 v11, 0xff

    if-le v6, v11, :cond_7a

    .line 347
    const-string p0, "A section should be shorter than 255 bytes."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_7a
    int-to-byte v0, v6

    add-int/2addr v10, v4

    .line 351
    iput v10, p0, Lcom/android/server/nearby/presence/Advertisement;->mLength:I

    .line 354
    sget-object v4, Lcom/android/server/nearby/presence/PresenceConstants;->PRESENCE_UUID_BYTES:[B

    array-length v6, v4

    add-int/2addr v10, v6

    array-length v6, v3

    add-int/2addr v10, v6

    sub-int/2addr v10, v5

    invoke-static {v10}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 356
    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 357
    invoke-virtual {v5, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 358
    invoke-virtual {v5, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 359
    invoke-virtual {v5, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 360
    invoke-virtual {v5, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 361
    invoke-virtual {v5, v7}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 362
    invoke-virtual {v5, v8}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 363
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    .line 364
    invoke-static {}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->getInstance()Lcom/android/server/nearby/util/encryption/CryptorMicImp;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->mKeySeed:[B

    invoke-virtual {v4, v3, v5}, Lcom/android/server/nearby/util/encryption/CryptorMicImp;->sign([B[B)[B

    move-result-object v3

    if-nez v3, :cond_af

    return-object v1

    .line 369
    :cond_af
    iget p0, p0, Lcom/android/server/nearby/presence/Advertisement;->mLength:I

    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 370
    invoke-virtual {p0, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 371
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 372
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 373
    invoke-virtual {p0, v7}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 374
    invoke-virtual {p0, v8}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 375
    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 376
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0

    .line 321
    :goto_cc
    const-string v2, "Failed to generate the IV for encryption."

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .registers 9

    .line 401
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getVersion()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 402
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getLength()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 403
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/ExtendedAdvertisement;->getDataElements()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 404
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getIdentityType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 405
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getIdentity()[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v5

    .line 406
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getSalt()[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v6

    .line 407
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getActions()Ljava/util/List;

    move-result-object v7

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object p0

    .line 397
    const-string v0, "ExtendedAdvertisement:<VERSION: %s, length: %s, dataElementCount: %s, identityType: %s, identity: %s, salt: %s, actions: %s>"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
