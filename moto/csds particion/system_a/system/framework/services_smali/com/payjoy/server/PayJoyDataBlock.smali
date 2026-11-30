.class public Lcom/payjoy/server/PayJoyDataBlock;
.super Ljava/lang/Object;
.source "PayJoyDataBlock.java"


# static fields
.field public static final CONTROL_FLAG_LEN:I = 0x1

.field public static final CONTROL_FLAG_OFFSET:I = 0x0

.field public static final IDENTIFIER_LEN:I = 0xf

.field public static final IDENTIFIER_SEGMENT_OFFSET:I = 0x3

.field public static final LOCATION_FRP:I = 0x0

.field public static final LOCATION_RPMB:I = 0x1

.field public static final MAGIC_NUMBER:Ljava/lang/String; = "payjoy"

.field public static final MAGIC_NUMBER_LEN:I = 0x6

.field public static final MAX_IDENTIFIER_NUM_SUPPORTED:I = 0x4

.field private static final TAG:Ljava/lang/String; = "PayJoyDataBlock"

.field public static final VERSION_CODE_LEN:I = 0x2

.field public static final VERSION_CODE_OFFSET:I = 0x1


# instance fields
.field public mContext:Landroid/content/Context;

.field protected mLocation:I

.field protected mMagicNumberOffset:I

.field protected mPayJoyBlockLen:I

.field protected mVersionCode:B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private readAllDeviceIdentifiers()[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 244
    iget v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/16 v1, 0x3c

    const/4 v2, 0x3

    if-nez v0, :cond_17

    .line 246
    :try_start_7
    iget-object v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v2, v1, v0}, Lcom/payjoy/server/PayJoyDataBlockHelper;->readFromFrp(IILandroid/content/Context;)[B

    move-result-object v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_d} :catch_e

    return-object v0

    .line 248
    :catch_e
    move-exception v0

    .line 249
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lcom/payjoy/server/AccessException;

    const-string v2, "FRP reading exception"

    invoke-direct {v1, v2, v0}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 251
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_17
    iget v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v3, 0x1

    if-ne v0, v3, :cond_2c

    .line 253
    :try_start_1c
    iget-object v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v2, v1, v0}, Lcom/payjoy/server/PayJoyDataBlockHelper;->readFromRPMB(IILandroid/content/Context;)[B

    move-result-object v0
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_22} :catch_23

    return-object v0

    .line 254
    :catch_23
    move-exception v0

    .line 255
    .restart local v0    # "e":Ljava/lang/Exception;
    new-instance v1, Lcom/payjoy/server/AccessException;

    const-string v2, "RPMB reading exception"

    invoke-direct {v1, v2, v0}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 258
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_2c
    const-string v0, "PayJoyDataBlock"

    const-string v1, "invalid location"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    const/4 v0, 0x0

    return-object v0
.end method

.method private readMagicNumber()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 119
    const/4 v0, 0x0

    .line 120
    .local v0, "data":[B
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v2, 0x6

    if-nez v1, :cond_19

    .line 122
    :try_start_6
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mMagicNumberOffset:I

    iget-object v3, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v1, v2, v3}, Lcom/payjoy/server/PayJoyDataBlockHelper;->readFromFrp(IILandroid/content/Context;)[B

    move-result-object v1
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_e} :catch_10

    move-object v0, v1

    .line 125
    goto :goto_31

    .line 123
    :catch_10
    move-exception v1

    .line 124
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "FRP reading exception"

    invoke-direct {v2, v3, v1}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 126
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_19
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_31

    .line 128
    :try_start_1e
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mMagicNumberOffset:I

    iget-object v3, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v1, v2, v3}, Lcom/payjoy/server/PayJoyDataBlockHelper;->readFromRPMB(IILandroid/content/Context;)[B

    move-result-object v1
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_26} :catch_28

    move-object v0, v1

    .line 131
    goto :goto_31

    .line 129
    :catch_28
    move-exception v1

    .line 130
    .restart local v1    # "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "RPMB reading exception"

    invoke-direct {v2, v3, v1}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 133
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_31
    :goto_31
    if-nez v0, :cond_35

    .line 134
    const/4 v1, 0x0

    return-object v1

    .line 136
    :cond_35
    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v1
.end method

.method private writeAllDeviceIdentifiers([B)I
    .registers 6
    .param p1, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 264
    const/4 v0, -0x1

    if-eqz p1, :cond_8

    array-length v1, p1

    const/16 v2, 0x3c

    if-eq v1, v2, :cond_9

    :cond_8
    goto :goto_3b

    .line 267
    :cond_9
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v2, 0x3

    if-nez v1, :cond_1e

    .line 269
    :try_start_e
    iget-object v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v2, p1, v0}, Lcom/payjoy/server/PayJoyDataBlockHelper;->writeToFrp(I[BLandroid/content/Context;)I

    move-result v0
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_14} :catch_15

    return v0

    .line 270
    :catch_15
    move-exception v0

    .line 271
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lcom/payjoy/server/AccessException;

    const-string v2, "FRP writing exception"

    invoke-direct {v1, v2, v0}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 273
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_1e
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_33

    .line 275
    :try_start_23
    iget-object v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v2, p1, v0}, Lcom/payjoy/server/PayJoyDataBlockHelper;->writeToRPMB(I[BLandroid/content/Context;)I

    move-result v0
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_29} :catch_2a

    return v0

    .line 276
    :catch_2a
    move-exception v0

    .line 277
    .restart local v0    # "e":Ljava/lang/Exception;
    new-instance v1, Lcom/payjoy/server/AccessException;

    const-string v2, "RPMB writing exception"

    invoke-direct {v1, v2, v0}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 280
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_33
    const-string v1, "PayJoyDataBlock"

    const-string v2, "invalid location"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    return v0

    .line 265
    :goto_3b
    return v0
.end method


# virtual methods
.method public clearPayJoyDataBlock()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 217
    iget v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mPayJoyBlockLen:I

    new-array v0, v0, [B

    .line 218
    .local v0, "data":[B
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v2, 0x0

    if-nez v1, :cond_19

    .line 220
    :try_start_9
    iget-object v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v2, v0, v1}, Lcom/payjoy/server/PayJoyDataBlockHelper;->writeToFrp(I[BLandroid/content/Context;)I

    move-result v1
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_f} :catch_10

    return v1

    .line 221
    :catch_10
    move-exception v1

    .line 222
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "FRP writing exception"

    invoke-direct {v2, v3, v1}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 224
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_19
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2e

    .line 226
    :try_start_1e
    iget-object v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v2, v0, v1}, Lcom/payjoy/server/PayJoyDataBlockHelper;->writeToRPMB(I[BLandroid/content/Context;)I

    move-result v1
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_24} :catch_25

    return v1

    .line 227
    :catch_25
    move-exception v1

    .line 228
    .restart local v1    # "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "RPMB writing exception"

    invoke-direct {v2, v3, v1}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 231
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_2e
    const-string v1, "PayJoyDataBlock"

    const-string v2, "invalid location"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    const/4 v1, -0x1

    return v1
.end method

.method public dumpPayJoyDataBlock()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Control flag: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/payjoy/server/PayJoyDataBlock;->readPayJoyControlFlag()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PayJoyDataBlock"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Version number:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/payjoy/server/PayJoyDataBlock;->readVersionCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Identifiers: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/payjoy/server/PayJoyDataBlock;->readAllDeviceIdentifiers()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Magic number: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/payjoy/server/PayJoyDataBlock;->readMagicNumber()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    return-void
.end method

.method public initialize()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 338
    iget v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mPayJoyBlockLen:I

    new-array v0, v0, [B

    .line 340
    .local v0, "array":[B
    invoke-virtual {p0, v0}, Lcom/payjoy/server/PayJoyDataBlock;->writeAllData([B)I

    .line 342
    iget-byte v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mVersionCode:B

    invoke-virtual {p0, v1}, Lcom/payjoy/server/PayJoyDataBlock;->writeVersionCode(B)I

    .line 344
    invoke-virtual {p0}, Lcom/payjoy/server/PayJoyDataBlock;->writeMagicNumber()I

    .line 345
    return-void
.end method

.method public isInitialized()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 323
    invoke-direct {p0}, Lcom/payjoy/server/PayJoyDataBlock;->readMagicNumber()Ljava/lang/String;

    move-result-object v0

    .line 324
    .local v0, "magicNum":Ljava/lang/String;
    const-string v1, "payjoy"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 325
    const-string v1, "PayJoyDataBlock"

    const-string v2, "PDB has been initialized,  no action needed"

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    const/4 v1, 0x1

    return v1

    .line 328
    :cond_15
    const/4 v1, 0x0

    return v1
.end method

.method public readAllData()[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 286
    iget v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v1, 0x0

    if-nez v0, :cond_17

    .line 288
    :try_start_5
    iget v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mPayJoyBlockLen:I

    iget-object v2, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v1, v0, v2}, Lcom/payjoy/server/PayJoyDataBlockHelper;->readFromFrp(IILandroid/content/Context;)[B

    move-result-object v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_d} :catch_e

    return-object v0

    .line 289
    :catch_e
    move-exception v0

    .line 290
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lcom/payjoy/server/AccessException;

    const-string v2, "FRP reading exception"

    invoke-direct {v1, v2, v0}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 292
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_17
    iget v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2e

    .line 294
    :try_start_1c
    iget v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mPayJoyBlockLen:I

    iget-object v2, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v1, v0, v2}, Lcom/payjoy/server/PayJoyDataBlockHelper;->readFromRPMB(IILandroid/content/Context;)[B

    move-result-object v0
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_24} :catch_25

    return-object v0

    .line 295
    :catch_25
    move-exception v0

    .line 296
    .restart local v0    # "e":Ljava/lang/Exception;
    new-instance v1, Lcom/payjoy/server/AccessException;

    const-string v2, "RPMB reading exception"

    invoke-direct {v1, v2, v0}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 299
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_2e
    const/4 v0, 0x0

    return-object v0
.end method

.method public readDeviceIdentifier(I)Ljava/lang/String;
    .registers 7
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 163
    const/4 v0, 0x0

    if-ltz p1, :cond_6

    const/4 v1, 0x4

    if-lt p1, v1, :cond_7

    :cond_6
    goto :goto_48

    .line 167
    :cond_7
    const/4 v1, 0x0

    .line 168
    .local v1, "data":[B
    iget v2, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/16 v3, 0xf

    if-nez v2, :cond_23

    .line 170
    mul-int/lit8 v2, p1, 0xf

    add-int/lit8 v2, v2, 0x3

    :try_start_12
    iget-object v4, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v2, v3, v4}, Lcom/payjoy/server/PayJoyDataBlockHelper;->readFromFrp(IILandroid/content/Context;)[B

    move-result-object v2
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_18} :catch_1a

    move-object v1, v2

    .line 174
    goto :goto_3d

    .line 172
    :catch_1a
    move-exception v0

    .line 173
    .local v0, "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "FRP reading exception"

    invoke-direct {v2, v3, v0}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 175
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_23
    iget v2, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v4, 0x1

    if-ne v2, v4, :cond_3d

    .line 177
    mul-int/lit8 v2, p1, 0xf

    add-int/lit8 v2, v2, 0x3

    :try_start_2c
    iget-object v4, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v2, v3, v4}, Lcom/payjoy/server/PayJoyDataBlockHelper;->readFromRPMB(IILandroid/content/Context;)[B

    move-result-object v2
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_32} :catch_34

    move-object v1, v2

    .line 180
    goto :goto_3d

    .line 178
    :catch_34
    move-exception v0

    .line 179
    .restart local v0    # "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "RPMB reading exception"

    invoke-direct {v2, v3, v0}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 182
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_3d
    :goto_3d
    if-nez v1, :cond_40

    .line 183
    return-object v0

    .line 185
    :cond_40
    new-instance v0, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    .line 164
    .end local v1    # "data":[B
    :goto_48
    const-string v1, "PayJoyDataBlock"

    const-string v2, "Maximum supported identifier number exceed!"

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    return-object v0
.end method

.method public readPayJoyControlFlag()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 33
    const/4 v0, 0x0

    .line 34
    .local v0, "data":[B
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_18

    .line 36
    :try_start_7
    iget-object v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v3, v2, v1}, Lcom/payjoy/server/PayJoyDataBlockHelper;->readFromFrp(IILandroid/content/Context;)[B

    move-result-object v1
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_d} :catch_f

    move-object v0, v1

    .line 39
    goto :goto_2d

    .line 37
    :catch_f
    move-exception v1

    .line 38
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "FRP reading exception"

    invoke-direct {v2, v3, v1}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 40
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_18
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    if-ne v1, v2, :cond_2d

    .line 42
    :try_start_1c
    iget-object v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v3, v2, v1}, Lcom/payjoy/server/PayJoyDataBlockHelper;->readFromRPMB(IILandroid/content/Context;)[B

    move-result-object v1
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_22} :catch_24

    move-object v0, v1

    .line 45
    goto :goto_2d

    .line 43
    :catch_24
    move-exception v1

    .line 44
    .restart local v1    # "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "RPMB reading exception"

    invoke-direct {v2, v3, v1}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 47
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_2d
    :goto_2d
    if-nez v0, :cond_32

    .line 50
    const/16 v1, -0x81

    return v1

    .line 52
    :cond_32
    aget-byte v1, v0, v3

    return v1
.end method

.method public readVersionCode()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 77
    const/4 v0, 0x0

    .line 78
    .local v0, "data":[B
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez v1, :cond_18

    .line 80
    :try_start_7
    iget-object v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v3, v2, v1}, Lcom/payjoy/server/PayJoyDataBlockHelper;->readFromFrp(IILandroid/content/Context;)[B

    move-result-object v1
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_d} :catch_f

    move-object v0, v1

    .line 83
    goto :goto_2d

    .line 81
    :catch_f
    move-exception v1

    .line 82
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "FRP reading exception"

    invoke-direct {v2, v3, v1}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 84
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_18
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    if-ne v1, v3, :cond_2d

    .line 86
    :try_start_1c
    iget-object v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v3, v2, v1}, Lcom/payjoy/server/PayJoyDataBlockHelper;->readFromRPMB(IILandroid/content/Context;)[B

    move-result-object v1
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_22} :catch_24

    move-object v0, v1

    .line 89
    goto :goto_2d

    .line 87
    :catch_24
    move-exception v1

    .line 88
    .restart local v1    # "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "RPMB reading exception"

    invoke-direct {v2, v3, v1}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 91
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_2d
    :goto_2d
    if-nez v0, :cond_31

    .line 92
    const/4 v1, -0x1

    return v1

    .line 94
    :cond_31
    const/4 v1, 0x0

    aget-byte v1, v0, v1

    return v1
.end method

.method public writeAllData([B)I
    .registers 5
    .param p1, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 304
    iget v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v1, 0x0

    if-nez v0, :cond_15

    .line 306
    :try_start_5
    iget-object v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v1, p1, v0}, Lcom/payjoy/server/PayJoyDataBlockHelper;->writeToFrp(I[BLandroid/content/Context;)I

    move-result v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_b} :catch_c

    return v0

    .line 307
    :catch_c
    move-exception v0

    .line 308
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lcom/payjoy/server/AccessException;

    const-string v2, "FRP writing exception"

    invoke-direct {v1, v2, v0}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 310
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_15
    iget v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2a

    .line 312
    :try_start_1a
    iget-object v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v1, p1, v0}, Lcom/payjoy/server/PayJoyDataBlockHelper;->writeToRPMB(I[BLandroid/content/Context;)I

    move-result v0
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_20} :catch_21

    return v0

    .line 313
    :catch_21
    move-exception v0

    .line 314
    .restart local v0    # "e":Ljava/lang/Exception;
    new-instance v1, Lcom/payjoy/server/AccessException;

    const-string v2, "RPMB writing exception"

    invoke-direct {v1, v2, v0}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 317
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_2a
    const-string v0, "PayJoyDataBlock"

    const-string v1, "invalid location"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    const/4 v0, -0x1

    return v0
.end method

.method public writeDeviceIdentifier(Ljava/lang/String;I)I
    .registers 8
    .param p1, "identifier"    # Ljava/lang/String;
    .param p2, "index"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 189
    const/4 v0, -0x1

    const-string v1, "PayJoyDataBlock"

    if-ltz p2, :cond_8

    const/4 v2, 0x4

    if-lt p2, v2, :cond_9

    :cond_8
    goto :goto_57

    .line 193
    :cond_9
    if-eqz p1, :cond_13

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xf

    if-eq v2, v3, :cond_14

    :cond_13
    goto :goto_51

    .line 197
    :cond_14
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    .line 198
    .local v2, "data":[B
    iget v3, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    if-nez v3, :cond_32

    .line 200
    mul-int/lit8 v0, p2, 0xf

    add-int/lit8 v0, v0, 0x3

    :try_start_22
    iget-object v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v0, v2, v1}, Lcom/payjoy/server/PayJoyDataBlockHelper;->writeToFrp(I[BLandroid/content/Context;)I

    move-result v0
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_28} :catch_29

    return v0

    .line 201
    :catch_29
    move-exception v0

    .line 202
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lcom/payjoy/server/AccessException;

    const-string v3, "FRP writing exception"

    invoke-direct {v1, v3, v0}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 204
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_32
    iget v3, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_4b

    .line 206
    mul-int/lit8 v0, p2, 0xf

    add-int/lit8 v0, v0, 0x3

    :try_start_3b
    iget-object v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v0, v2, v1}, Lcom/payjoy/server/PayJoyDataBlockHelper;->writeToRPMB(I[BLandroid/content/Context;)I

    move-result v0
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_41} :catch_42

    return v0

    .line 207
    :catch_42
    move-exception v0

    .line 208
    .restart local v0    # "e":Ljava/lang/Exception;
    new-instance v1, Lcom/payjoy/server/AccessException;

    const-string v3, "RPMB writing exception"

    invoke-direct {v1, v3, v0}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 211
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_4b
    const-string v3, "invalid location"

    invoke-static {v1, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    return v0

    .line 194
    .end local v2    # "data":[B
    :goto_51
    const-string v2, "it\'s not a valid identifier"

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    return v0

    .line 190
    :goto_57
    const-string v2, "Maximum supported identifier number exceed!"

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    return v0
.end method

.method public writeMagicNumber()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 140
    const-string v0, "payjoy"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x6

    const/4 v3, -0x1

    if-eq v1, v2, :cond_b

    .line 141
    return v3

    .line 143
    :cond_b
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 144
    .local v0, "magicNumberBytes":[B
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    if-nez v1, :cond_27

    .line 146
    :try_start_15
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mMagicNumberOffset:I

    iget-object v2, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v1, v0, v2}, Lcom/payjoy/server/PayJoyDataBlockHelper;->writeToFrp(I[BLandroid/content/Context;)I

    move-result v1
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_1d} :catch_1e

    return v1

    .line 147
    :catch_1e
    move-exception v1

    .line 148
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "FRP writing exception"

    invoke-direct {v2, v3, v1}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 150
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_27
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3e

    .line 152
    :try_start_2c
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mMagicNumberOffset:I

    iget-object v2, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v1, v0, v2}, Lcom/payjoy/server/PayJoyDataBlockHelper;->writeToRPMB(I[BLandroid/content/Context;)I

    move-result v1
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_34} :catch_35

    return v1

    .line 153
    :catch_35
    move-exception v1

    .line 154
    .restart local v1    # "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "RPMB writing exception"

    invoke-direct {v2, v3, v1}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 157
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_3e
    const-string v1, "PayJoyDataBlock"

    const-string v2, "invalid location"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    return v3
.end method

.method public writePayJoyControlFlag(I)I
    .registers 6
    .param p1, "flag"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 56
    const/4 v0, 0x1

    new-array v1, v0, [B

    .line 57
    .local v1, "data":[B
    int-to-byte v2, p1

    const/4 v3, 0x0

    aput-byte v2, v1, v3

    .line 58
    iget v2, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    if-nez v2, :cond_1b

    .line 60
    :try_start_b
    iget-object v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v3, v1, v0}, Lcom/payjoy/server/PayJoyDataBlockHelper;->writeToFrp(I[BLandroid/content/Context;)I

    move-result v0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_11} :catch_12

    return v0

    .line 61
    :catch_12
    move-exception v0

    .line 62
    .local v0, "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "FRP writing exception"

    invoke-direct {v2, v3, v0}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 64
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_1b
    iget v2, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    if-ne v2, v0, :cond_2f

    .line 66
    :try_start_1f
    iget-object v0, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v3, v1, v0}, Lcom/payjoy/server/PayJoyDataBlockHelper;->writeToRPMB(I[BLandroid/content/Context;)I

    move-result v0
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_25} :catch_26

    return v0

    .line 67
    :catch_26
    move-exception v0

    .line 68
    .restart local v0    # "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "PRMB writing exception"

    invoke-direct {v2, v3, v0}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 71
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_2f
    const-string v0, "PayJoyDataBlock"

    const-string v2, "invalid location"

    invoke-static {v0, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    const/4 v0, -0x1

    return v0
.end method

.method public writeVersionCode(B)I
    .registers 6
    .param p1, "code"    # B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/payjoy/server/AccessException;
        }
    .end annotation

    .line 98
    const/4 v0, 0x2

    new-array v0, v0, [B

    .line 99
    .local v0, "data":[B
    const/4 v1, 0x0

    aput-byte p1, v0, v1

    .line 100
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    const/4 v2, 0x1

    if-nez v1, :cond_1b

    .line 102
    :try_start_b
    iget-object v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v2, v0, v1}, Lcom/payjoy/server/PayJoyDataBlockHelper;->writeToFrp(I[BLandroid/content/Context;)I

    move-result v1
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_11} :catch_12

    return v1

    .line 103
    :catch_12
    move-exception v1

    .line 104
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "FRP writing exception"

    invoke-direct {v2, v3, v1}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 106
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_1b
    iget v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    if-ne v1, v2, :cond_2f

    .line 108
    :try_start_1f
    iget-object v1, p0, Lcom/payjoy/server/PayJoyDataBlock;->mContext:Landroid/content/Context;

    invoke-static {v2, v0, v1}, Lcom/payjoy/server/PayJoyDataBlockHelper;->writeToRPMB(I[BLandroid/content/Context;)I

    move-result v1
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_25} :catch_26

    return v1

    .line 109
    :catch_26
    move-exception v1

    .line 110
    .restart local v1    # "e":Ljava/lang/Exception;
    new-instance v2, Lcom/payjoy/server/AccessException;

    const-string v3, "RPMB writing exception"

    invoke-direct {v2, v3, v1}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 113
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_2f
    const-string v1, "PayJoyDataBlock"

    const-string v2, "invalid location"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    const/4 v1, -0x1

    return v1
.end method
