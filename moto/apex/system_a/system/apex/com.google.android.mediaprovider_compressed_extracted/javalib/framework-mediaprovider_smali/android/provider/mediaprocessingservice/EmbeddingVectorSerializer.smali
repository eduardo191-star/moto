.class public final Landroid/provider/mediaprocessingservice/EmbeddingVectorSerializer;
.super Ljava/lang/Object;
.source "EmbeddingVectorSerializer.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist deserializeList([B)Ljava/util/List;
    .registers 13
    .param p0, "bytes"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "Landroid/provider/mediaprocessingservice/EmbeddingVector;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    array-length v0, p0

    if-nez v0, :cond_9

    .line 111
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 113
    :cond_9
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 114
    .local v0, "inputStream":Ljava/io/ByteArrayInputStream;
    new-instance v1, Ljava/io/DataInputStream;

    invoke-direct {v1, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 115
    .local v1, "dis":Ljava/io/DataInputStream;
    :try_start_13
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    .line 116
    .local v2, "listSize":I
    if-ltz v2, :cond_8a

    .line 119
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 120
    .local v3, "embeddingVectorList":Ljava/util/List;, "Ljava/util/List<Landroid/provider/mediaprocessingservice/EmbeddingVector;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1f
    if-ge v4, v2, :cond_85

    .line 121
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    .line 122
    .local v5, "signatureLen":I
    if-ltz v5, :cond_6c

    .line 125
    new-array v6, v5, [B

    .line 126
    .local v6, "signatureBytes":[B
    invoke-virtual {v1, v6}, Ljava/io/DataInputStream;->readFully([B)V

    .line 127
    new-instance v7, Ljava/lang/String;

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v6, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 129
    .local v7, "modelSignature":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v8

    .line 130
    .local v8, "valuesCount":I
    if-ltz v8, :cond_53

    .line 133
    new-array v9, v8, [F

    .line 134
    .local v9, "values":[F
    const/4 v10, 0x0

    .local v10, "j":I
    :goto_3c
    if-ge v10, v8, :cond_47

    .line 135
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readFloat()F

    move-result v11

    aput v11, v9, v10

    .line 134
    add-int/lit8 v10, v10, 0x1

    goto :goto_3c

    .line 137
    .end local v10    # "j":I
    :cond_47
    new-instance v10, Landroid/provider/mediaprocessingservice/EmbeddingVector;

    invoke-direct {v10, v9, v7}, Landroid/provider/mediaprocessingservice/EmbeddingVector;-><init>([FLjava/lang/String;)V

    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    nop

    .end local v5    # "signatureLen":I
    .end local v6    # "signatureBytes":[B
    .end local v7    # "modelSignature":Ljava/lang/String;
    .end local v8    # "valuesCount":I
    .end local v9    # "values":[F
    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    .line 131
    .restart local v5    # "signatureLen":I
    .restart local v6    # "signatureBytes":[B
    .restart local v7    # "modelSignature":Ljava/lang/String;
    .restart local v8    # "valuesCount":I
    :cond_53
    new-instance v9, Ljava/io/IOException;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Invalid values count: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "inputStream":Ljava/io/ByteArrayInputStream;
    .end local v1    # "dis":Ljava/io/DataInputStream;
    .end local p0    # "bytes":[B
    throw v9

    .line 123
    .end local v6    # "signatureBytes":[B
    .end local v7    # "modelSignature":Ljava/lang/String;
    .end local v8    # "valuesCount":I
    .restart local v0    # "inputStream":Ljava/io/ByteArrayInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    .restart local p0    # "bytes":[B
    :cond_6c
    new-instance v6, Ljava/io/IOException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Invalid signature length: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "inputStream":Ljava/io/ByteArrayInputStream;
    .end local v1    # "dis":Ljava/io/DataInputStream;
    .end local p0    # "bytes":[B
    throw v6
    :try_end_85
    .catchall {:try_start_13 .. :try_end_85} :catchall_a3

    .line 140
    .end local v4    # "i":I
    .end local v5    # "signatureLen":I
    .restart local v0    # "inputStream":Ljava/io/ByteArrayInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    .restart local p0    # "bytes":[B
    :cond_85
    nop

    .line 141
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V

    .line 140
    return-object v3

    .line 117
    .end local v3    # "embeddingVectorList":Ljava/util/List;, "Ljava/util/List<Landroid/provider/mediaprocessingservice/EmbeddingVector;>;"
    :cond_8a
    :try_start_8a
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid list size: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "inputStream":Ljava/io/ByteArrayInputStream;
    .end local v1    # "dis":Ljava/io/DataInputStream;
    .end local p0    # "bytes":[B
    throw v3
    :try_end_a3
    .catchall {:try_start_8a .. :try_end_a3} :catchall_a3

    .line 114
    .end local v2    # "listSize":I
    .restart local v0    # "inputStream":Ljava/io/ByteArrayInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    .restart local p0    # "bytes":[B
    :catchall_a3
    move-exception v2

    :try_start_a4
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V
    :try_end_a7
    .catchall {:try_start_a4 .. :try_end_a7} :catchall_a8

    goto :goto_ac

    :catchall_a8
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_ac
    throw v2
.end method

.method public static blacklist serializeList(Ljava/util/List;)[B
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/provider/mediaprocessingservice/EmbeddingVector;",
            ">;)[B"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    .local p0, "embeddingVectorList":Ljava/util/List;, "Ljava/util/List<Landroid/provider/mediaprocessingservice/EmbeddingVector;>;"
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 75
    new-array v0, v1, [B

    return-object v0

    .line 77
    :cond_a
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 78
    .local v0, "outputStream":Ljava/io/ByteArrayOutputStream;
    new-instance v2, Ljava/io/DataOutputStream;

    invoke-direct {v2, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 79
    .local v2, "dos":Ljava/io/DataOutputStream;
    :try_start_14
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 80
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_54

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/provider/mediaprocessingservice/EmbeddingVector;

    .line 81
    .local v4, "vec":Landroid/provider/mediaprocessingservice/EmbeddingVector;
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    invoke-virtual {v4}, Landroid/provider/mediaprocessingservice/EmbeddingVector;->getModelSignature()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    .line 83
    .local v5, "signatureBytes":[B
    array-length v6, v5

    invoke-virtual {v2, v6}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 84
    invoke-virtual {v2, v5}, Ljava/io/DataOutputStream;->write([B)V

    .line 86
    invoke-virtual {v4}, Landroid/provider/mediaprocessingservice/EmbeddingVector;->getValues()[F

    move-result-object v6

    .line 87
    .local v6, "values":[F
    array-length v7, v6

    invoke-virtual {v2, v7}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 88
    array-length v7, v6

    move v8, v1

    :goto_49
    if-ge v8, v7, :cond_53

    aget v9, v6, v8

    .line 89
    .local v9, "f":F
    invoke-virtual {v2, v9}, Ljava/io/DataOutputStream;->writeFloat(F)V
    :try_end_50
    .catchall {:try_start_14 .. :try_end_50} :catchall_5c

    .line 88
    .end local v9    # "f":F
    add-int/lit8 v8, v8, 0x1

    goto :goto_49

    .line 91
    .end local v4    # "vec":Landroid/provider/mediaprocessingservice/EmbeddingVector;
    .end local v5    # "signatureBytes":[B
    .end local v6    # "values":[F
    :cond_53
    goto :goto_1f

    .line 92
    :cond_54
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V

    .line 94
    .end local v2    # "dos":Ljava/io/DataOutputStream;
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    return-object v1

    .line 78
    .restart local v2    # "dos":Ljava/io/DataOutputStream;
    :catchall_5c
    move-exception v1

    :try_start_5d
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_60
    .catchall {:try_start_5d .. :try_end_60} :catchall_61

    goto :goto_65

    :catchall_61
    move-exception v3

    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_65
    throw v1
.end method
