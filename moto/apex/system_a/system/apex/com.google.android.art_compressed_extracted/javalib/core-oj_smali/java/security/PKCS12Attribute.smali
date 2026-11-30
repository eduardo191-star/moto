.class public final Ljava/security/PKCS12Attribute;
.super Ljava/lang/Object;
.source "PKCS12Attribute.java"

# interfaces
.implements Ljava/security/KeyStore$Entry$Attribute;


# static fields
.field private static final greylist-max-o COLON_SEPARATED_HEX_PAIRS:Ljava/util/regex/Pattern;


# instance fields
.field private final greylist-max-o encoded:[B

.field private greylist-max-o hashValue:I

.field private greylist-max-o name:Ljava/lang/String;

.field private greylist-max-o value:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 43
    nop

    .line 44
    const-string v0, "^[0-9a-fA-F]{2}(:[0-9a-fA-F]{2})+$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ljava/security/PKCS12Attribute;->COLON_SEPARATED_HEX_PAIRS:Ljava/util/regex/Pattern;

    .line 43
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    const/4 v0, -0x1

    iput v0, p0, Ljava/security/PKCS12Attribute;->hashValue:I

    .line 73
    if-eqz p1, :cond_5a

    if-eqz p2, :cond_5a

    .line 81
    :try_start_a
    new-instance v0, Lsun/security/util/ObjectIdentifier;

    invoke-direct {v0, p1}, Lsun/security/util/ObjectIdentifier;-><init>(Ljava/lang/String;)V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_f} :catch_51

    .line 84
    .local v0, "type":Lsun/security/util/ObjectIdentifier;
    nop

    .line 85
    iput-object p1, p0, Ljava/security/PKCS12Attribute;->name:Ljava/lang/String;

    .line 88
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    .line 90
    .local v1, "length":I
    const/4 v2, 0x1

    nop

    if-le v1, v2, :cond_3a

    .line 91
    const/4 v3, 0x0

    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5b

    if-ne v3, v4, :cond_3a

    add-int/lit8 v3, v1, -0x1

    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5d

    if-ne v3, v4, :cond_3a

    .line 92
    add-int/lit8 v3, v1, -0x1

    invoke-virtual {p2, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .local v2, "values":[Ljava/lang/String;
    goto :goto_3e

    .line 94
    .end local v2    # "values":[Ljava/lang/String;
    :cond_3a
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v2

    .line 96
    .restart local v2    # "values":[Ljava/lang/String;
    :goto_3e
    iput-object p2, p0, Ljava/security/PKCS12Attribute;->value:Ljava/lang/String;

    .line 99
    :try_start_40
    invoke-direct {p0, v0, v2}, Ljava/security/PKCS12Attribute;->encode(Lsun/security/util/ObjectIdentifier;[Ljava/lang/String;)[B

    move-result-object v3

    iput-object v3, p0, Ljava/security/PKCS12Attribute;->encoded:[B
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_46} :catch_48

    .line 102
    nop

    .line 103
    return-void

    .line 100
    :catch_48
    move-exception v3

    .line 101
    .local v3, "e":Ljava/io/IOException;
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "Incorrect format: value"

    invoke-direct {v4, v5, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v4

    .line 82
    .end local v0    # "type":Lsun/security/util/ObjectIdentifier;
    .end local v1    # "length":I
    .end local v2    # "values":[Ljava/lang/String;
    .end local v3    # "e":Ljava/io/IOException;
    :catch_51
    move-exception v0

    .line 83
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Incorrect format: name"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 74
    .end local v0    # "e":Ljava/io/IOException;
    :cond_5a
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public constructor whitelist test-api <init>([B)V
    .registers 5
    .param p1, "encoded"    # [B

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    const/4 v0, -0x1

    iput v0, p0, Ljava/security/PKCS12Attribute;->hashValue:I

    .line 128
    if-eqz p1, :cond_1e

    .line 131
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Ljava/security/PKCS12Attribute;->encoded:[B

    .line 134
    :try_start_10
    invoke-direct {p0, p1}, Ljava/security/PKCS12Attribute;->parse([B)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_13} :catch_15

    .line 137
    nop

    .line 138
    return-void

    .line 135
    :catch_15
    move-exception v0

    .line 136
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Incorrect format: encoded"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 129
    .end local v0    # "e":Ljava/io/IOException;
    :cond_1e
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method private greylist-max-o encode(Lsun/security/util/ObjectIdentifier;[Ljava/lang/String;)[B
    .registers 12
    .param p1, "type"    # Lsun/security/util/ObjectIdentifier;
    .param p2, "values"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 234
    new-instance v0, Lsun/security/util/DerOutputStream;

    invoke-direct {v0}, Lsun/security/util/DerOutputStream;-><init>()V

    .line 235
    .local v0, "attribute":Lsun/security/util/DerOutputStream;
    invoke-virtual {v0, p1}, Lsun/security/util/DerOutputStream;->putOID(Lsun/security/util/ObjectIdentifier;)V

    .line 236
    new-instance v1, Lsun/security/util/DerOutputStream;

    invoke-direct {v1}, Lsun/security/util/DerOutputStream;-><init>()V

    .line 237
    .local v1, "attrContent":Lsun/security/util/DerOutputStream;
    array-length v2, p2

    const/4 v3, 0x0

    move v4, v3

    :goto_10
    if-ge v4, v2, :cond_47

    aget-object v5, p2, v4

    .line 238
    .local v5, "value":Ljava/lang/String;
    sget-object v6, Ljava/security/PKCS12Attribute;->COLON_SEPARATED_HEX_PAIRS:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_41

    .line 239
    new-instance v6, Ljava/math/BigInteger;

    .line 240
    const-string v7, ":"

    const-string v8, ""

    invoke-virtual {v5, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x10

    invoke-direct {v6, v7, v8}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v6}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object v6

    .line 241
    .local v6, "bytes":[B
    aget-byte v7, v6, v3

    if-nez v7, :cond_3d

    .line 242
    array-length v7, v6

    const/4 v8, 0x1

    invoke-static {v6, v8, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    .line 244
    :cond_3d
    invoke-virtual {v1, v6}, Lsun/security/util/DerOutputStream;->putOctetString([B)V

    .line 245
    .end local v6    # "bytes":[B
    goto :goto_44

    .line 246
    :cond_41
    invoke-virtual {v1, v5}, Lsun/security/util/DerOutputStream;->putUTF8String(Ljava/lang/String;)V

    .line 237
    .end local v5    # "value":Ljava/lang/String;
    :goto_44
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    .line 249
    :cond_47
    const/16 v2, 0x31

    invoke-virtual {v0, v2, v1}, Lsun/security/util/DerOutputStream;->write(BLsun/security/util/DerOutputStream;)V

    .line 250
    new-instance v2, Lsun/security/util/DerOutputStream;

    invoke-direct {v2}, Lsun/security/util/DerOutputStream;-><init>()V

    .line 251
    .local v2, "attributeValue":Lsun/security/util/DerOutputStream;
    const/16 v3, 0x30

    invoke-virtual {v2, v3, v0}, Lsun/security/util/DerOutputStream;->write(BLsun/security/util/DerOutputStream;)V

    .line 253
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    return-object v3
.end method

.method private greylist-max-o parse([B)V
    .registers 15
    .param p1, "encoded"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 257
    new-instance v0, Lsun/security/util/DerInputStream;

    invoke-direct {v0, p1}, Lsun/security/util/DerInputStream;-><init>([B)V

    .line 258
    .local v0, "attributeValue":Lsun/security/util/DerInputStream;
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lsun/security/util/DerInputStream;->getSequence(I)[Lsun/security/util/DerValue;

    move-result-object v2

    .line 259
    .local v2, "attrSeq":[Lsun/security/util/DerValue;
    array-length v3, v2

    if-ne v3, v1, :cond_d5

    .line 262
    const/4 v3, 0x0

    aget-object v4, v2, v3

    invoke-virtual {v4}, Lsun/security/util/DerValue;->getOID()Lsun/security/util/ObjectIdentifier;

    move-result-object v4

    .line 263
    .local v4, "type":Lsun/security/util/ObjectIdentifier;
    new-instance v5, Lsun/security/util/DerInputStream;

    const/4 v6, 0x1

    aget-object v7, v2, v6

    .line 264
    invoke-virtual {v7}, Lsun/security/util/DerValue;->toByteArray()[B

    move-result-object v7

    invoke-direct {v5, v7}, Lsun/security/util/DerInputStream;-><init>([B)V

    .line 265
    .local v5, "attrContent":Lsun/security/util/DerInputStream;
    invoke-virtual {v5, v6}, Lsun/security/util/DerInputStream;->getSet(I)[Lsun/security/util/DerValue;

    move-result-object v7

    .line 266
    .local v7, "attrValueSet":[Lsun/security/util/DerValue;
    array-length v8, v7

    new-array v8, v8, [Ljava/lang/String;

    .line 268
    .local v8, "values":[Ljava/lang/String;
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_28
    array-length v10, v7

    if-ge v9, v10, :cond_c1

    .line 269
    aget-object v10, v7, v9

    iget-byte v10, v10, Lsun/security/util/DerValue;->tag:B

    const/4 v11, 0x4

    if-ne v10, v11, :cond_40

    .line 270
    aget-object v10, v7, v9

    invoke-virtual {v10}, Lsun/security/util/DerValue;->getOctetString()[B

    move-result-object v10

    invoke-static {v10}, Lsun/security/util/Debug;->toString([B)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    goto/16 :goto_bd

    .line 271
    :cond_40
    aget-object v10, v7, v9

    invoke-virtual {v10}, Lsun/security/util/DerValue;->getAsString()Ljava/lang/String;

    move-result-object v10

    move-object v11, v10

    .local v11, "printableString":Ljava/lang/String;
    if-eqz v10, :cond_4d

    .line 273
    aput-object v11, v8, v9

    goto/16 :goto_bd

    .line 274
    :cond_4d
    aget-object v10, v7, v9

    iget-byte v10, v10, Lsun/security/util/DerValue;->tag:B

    const/4 v12, 0x6

    if-ne v10, v12, :cond_61

    .line 275
    aget-object v10, v7, v9

    invoke-virtual {v10}, Lsun/security/util/DerValue;->getOID()Lsun/security/util/ObjectIdentifier;

    move-result-object v10

    invoke-virtual {v10}, Lsun/security/util/ObjectIdentifier;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    goto :goto_bd

    .line 276
    :cond_61
    aget-object v10, v7, v9

    iget-byte v10, v10, Lsun/security/util/DerValue;->tag:B

    const/16 v12, 0x18

    if-ne v10, v12, :cond_76

    .line 277
    aget-object v10, v7, v9

    invoke-virtual {v10}, Lsun/security/util/DerValue;->getGeneralizedTime()Ljava/util/Date;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    goto :goto_bd

    .line 278
    :cond_76
    aget-object v10, v7, v9

    iget-byte v10, v10, Lsun/security/util/DerValue;->tag:B

    const/16 v12, 0x17

    if-ne v10, v12, :cond_8b

    .line 279
    aget-object v10, v7, v9

    invoke-virtual {v10}, Lsun/security/util/DerValue;->getUTCTime()Ljava/util/Date;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    goto :goto_bd

    .line 280
    :cond_8b
    aget-object v10, v7, v9

    iget-byte v10, v10, Lsun/security/util/DerValue;->tag:B

    if-ne v10, v1, :cond_9e

    .line 281
    aget-object v10, v7, v9

    invoke-virtual {v10}, Lsun/security/util/DerValue;->getBigInteger()Ljava/math/BigInteger;

    move-result-object v10

    invoke-virtual {v10}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    goto :goto_bd

    .line 282
    :cond_9e
    aget-object v10, v7, v9

    iget-byte v10, v10, Lsun/security/util/DerValue;->tag:B

    if-ne v10, v6, :cond_b1

    .line 283
    aget-object v10, v7, v9

    invoke-virtual {v10}, Lsun/security/util/DerValue;->getBoolean()Z

    move-result v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    goto :goto_bd

    .line 285
    :cond_b1
    aget-object v10, v7, v9

    invoke-virtual {v10}, Lsun/security/util/DerValue;->getDataBytes()[B

    move-result-object v10

    invoke-static {v10}, Lsun/security/util/Debug;->toString([B)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    .line 268
    .end local v11    # "printableString":Ljava/lang/String;
    :goto_bd
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_28

    :cond_c1
    nop

    .line 289
    .end local v9    # "i":I
    invoke-virtual {v4}, Lsun/security/util/ObjectIdentifier;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ljava/security/PKCS12Attribute;->name:Ljava/lang/String;

    .line 290
    array-length v1, v8

    if-ne v1, v6, :cond_ce

    aget-object v1, v8, v3

    goto :goto_d2

    :cond_ce
    invoke-static {v8}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_d2
    iput-object v1, p0, Ljava/security/PKCS12Attribute;->value:Ljava/lang/String;

    .line 291
    return-void

    .line 260
    .end local v4    # "type":Lsun/security/util/ObjectIdentifier;
    .end local v5    # "attrContent":Lsun/security/util/DerInputStream;
    .end local v7    # "attrValueSet":[Lsun/security/util/DerValue;
    .end local v8    # "values":[Ljava/lang/String;
    :cond_d5
    new-instance v1, Ljava/io/IOException;

    const-string v3, "Invalid length for PKCS12Attribute"

    invoke-direct {v1, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 4
    .param p1, "obj"    # Ljava/lang/Object;

    .line 198
    if-ne p0, p1, :cond_4

    .line 199
    const/4 v0, 0x1

    return v0

    .line 201
    :cond_4
    instance-of v0, p1, Ljava/security/PKCS12Attribute;

    if-nez v0, :cond_a

    .line 202
    const/4 v0, 0x0

    return v0

    .line 204
    :cond_a
    iget-object v0, p0, Ljava/security/PKCS12Attribute;->encoded:[B

    move-object v1, p1

    check-cast v1, Ljava/security/PKCS12Attribute;

    iget-object v1, v1, Ljava/security/PKCS12Attribute;->encoded:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api getEncoded()[B
    .registers 2

    .line 184
    iget-object v0, p0, Ljava/security/PKCS12Attribute;->encoded:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public whitelist test-api getName()Ljava/lang/String;
    .registers 2

    .line 148
    iget-object v0, p0, Ljava/security/PKCS12Attribute;->name:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api getValue()Ljava/lang/String;
    .registers 2

    .line 175
    iget-object v0, p0, Ljava/security/PKCS12Attribute;->value:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 215
    iget v0, p0, Ljava/security/PKCS12Attribute;->hashValue:I

    .line 216
    .local v0, "h":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_e

    .line 217
    iget-object v1, p0, Ljava/security/PKCS12Attribute;->encoded:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    move v0, v1

    iput v1, p0, Ljava/security/PKCS12Attribute;->hashValue:I

    .line 219
    :cond_e
    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 229
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ljava/security/PKCS12Attribute;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ljava/security/PKCS12Attribute;->value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
