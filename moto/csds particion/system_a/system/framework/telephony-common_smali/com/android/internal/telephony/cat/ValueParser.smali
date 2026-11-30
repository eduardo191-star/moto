.class public abstract Lcom/android/internal/telephony/cat/ValueParser;
.super Ljava/lang/Object;
.source "ValueParser.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static greylist-max-r retrieveAlphaId(Lcom/android/internal/telephony/cat/ComprehensionTlv;Z)Ljava/lang/String;
    .registers 4
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_35

    .line 312
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object p1

    .line 313
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result v1

    .line 314
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getLength()I

    move-result p0

    if-eqz p0, :cond_1e

    .line 317
    :try_start_11
    invoke-static {p1, v1, p0}, Lcom/android/internal/telephony/uicc/IccUtils;->adnStringFieldToString([BII)Ljava/lang/String;

    move-result-object p0
    :try_end_15
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_11 .. :try_end_15} :catch_16

    return-object p0

    .line 320
    :catch_16
    new-instance p0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object p1, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw p0

    .line 323
    :cond_1e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Alpha Id length="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ValueParser"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/cat/CatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_35
    if-eqz p1, :cond_38

    goto :goto_3a

    .line 332
    :cond_38
    const-string v0, "Default Message"

    :goto_3a
    return-object v0
.end method

.method public static blacklist retrieveCommandDetails(Lcom/android/internal/telephony/cat/ComprehensionTlv;)Lcom/android/internal/telephony/cat/CommandDetails;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 52
    new-instance v0, Lcom/android/internal/telephony/cat/CommandDetails;

    invoke-direct {v0}, Lcom/android/internal/telephony/cat/CommandDetails;-><init>()V

    .line 53
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v1

    .line 54
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result v2

    .line 56
    :try_start_d
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->isComprehensionRequired()Z

    move-result p0

    iput-boolean p0, v0, Lcom/android/internal/telephony/cat/CommandDetails;->compRequired:Z

    .line 57
    aget-byte p0, v1, v2

    and-int/lit16 p0, p0, 0xff

    iput p0, v0, Lcom/android/internal/telephony/cat/CommandDetails;->commandNumber:I

    add-int/lit8 p0, v2, 0x1

    .line 58
    aget-byte p0, v1, p0

    and-int/lit16 p0, p0, 0xff

    iput p0, v0, Lcom/android/internal/telephony/cat/CommandDetails;->typeOfCommand:I

    add-int/lit8 v2, v2, 0x2

    .line 59
    aget-byte p0, v1, v2

    and-int/lit16 p0, p0, 0xff

    iput p0, v0, Lcom/android/internal/telephony/cat/CommandDetails;->commandQualifier:I
    :try_end_29
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_d .. :try_end_29} :catch_2a

    return-object v0

    .line 62
    :catch_2a
    new-instance p0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v0, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw p0
.end method

.method public static greylist-max-r retrieveDeviceIdentities(Lcom/android/internal/telephony/cat/ComprehensionTlv;)Lcom/android/internal/telephony/cat/DeviceIdentities;
    .registers 4
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 80
    new-instance v0, Lcom/android/internal/telephony/cat/DeviceIdentities;

    invoke-direct {v0}, Lcom/android/internal/telephony/cat/DeviceIdentities;-><init>()V

    .line 81
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v1

    .line 82
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result p0

    .line 84
    :try_start_d
    aget-byte v2, v1, p0

    and-int/lit16 v2, v2, 0xff

    iput v2, v0, Lcom/android/internal/telephony/cat/DeviceIdentities;->sourceId:I

    add-int/lit8 p0, p0, 0x1

    .line 85
    aget-byte p0, v1, p0

    and-int/lit16 p0, p0, 0xff

    iput p0, v0, Lcom/android/internal/telephony/cat/DeviceIdentities;->destinationId:I
    :try_end_1b
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_d .. :try_end_1b} :catch_1c

    return-object v0

    .line 88
    :catch_1c
    new-instance p0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v0, Lcom/android/internal/telephony/cat/ResultCode;->REQUIRED_VALUES_MISSING:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw p0
.end method

.method public static blacklist retrieveDuration(Lcom/android/internal/telephony/cat/ComprehensionTlv;)Lcom/android/internal/telephony/cat/Duration;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 104
    sget-object v0, Lcom/android/internal/telephony/cat/Duration$TimeUnit;->MINUTE:Lcom/android/internal/telephony/cat/Duration$TimeUnit;

    .line 106
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v0

    .line 107
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result p0

    .line 110
    :try_start_a
    invoke-static {}, Lcom/android/internal/telephony/cat/Duration$TimeUnit;->values()[Lcom/android/internal/telephony/cat/Duration$TimeUnit;

    move-result-object v1

    aget-byte v2, v0, p0

    and-int/lit16 v2, v2, 0xff

    aget-object v1, v1, v2

    add-int/lit8 p0, p0, 0x1

    .line 111
    aget-byte p0, v0, p0
    :try_end_18
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_a .. :try_end_18} :catch_20

    and-int/lit16 p0, p0, 0xff

    .line 115
    new-instance v0, Lcom/android/internal/telephony/cat/Duration;

    invoke-direct {v0, p0, v1}, Lcom/android/internal/telephony/cat/Duration;-><init>(ILcom/android/internal/telephony/cat/Duration$TimeUnit;)V

    return-object v0

    .line 113
    :catch_20
    new-instance p0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v0, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw p0
.end method

.method public static blacklist retrieveIconId(Lcom/android/internal/telephony/cat/ComprehensionTlv;)Lcom/android/internal/telephony/cat/IconId;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 182
    new-instance v0, Lcom/android/internal/telephony/cat/IconId;

    invoke-direct {v0}, Lcom/android/internal/telephony/cat/IconId;-><init>()V

    .line 184
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v1

    .line 185
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result p0

    add-int/lit8 v2, p0, 0x1

    .line 187
    :try_start_f
    aget-byte p0, v1, p0

    and-int/lit16 p0, p0, 0xff

    if-nez p0, :cond_17

    const/4 p0, 0x1

    goto :goto_18

    :cond_17
    const/4 p0, 0x0

    :goto_18
    iput-boolean p0, v0, Lcom/android/internal/telephony/cat/IconId;->selfExplanatory:Z

    .line 188
    aget-byte p0, v1, v2

    and-int/lit16 p0, p0, 0xff

    iput p0, v0, Lcom/android/internal/telephony/cat/IconId;->recordNumber:I
    :try_end_20
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_f .. :try_end_20} :catch_21

    return-object v0

    .line 190
    :catch_21
    new-instance p0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v0, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw p0
.end method

.method static blacklist retrieveItem(Lcom/android/internal/telephony/cat/ComprehensionTlv;)Lcom/android/internal/telephony/cat/Item;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v0

    .line 129
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result v1

    .line 130
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getLength()I

    move-result p0

    if-eqz p0, :cond_28

    add-int/lit8 p0, p0, -0x1

    .line 136
    :try_start_10
    aget-byte v2, v0, v1

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v1, v1, 0x1

    .line 137
    invoke-static {v0, v1, p0}, Lcom/android/internal/telephony/uicc/IccUtils;->adnStringFieldToString([BII)Ljava/lang/String;

    move-result-object p0

    .line 139
    new-instance v0, Lcom/android/internal/telephony/cat/Item;

    invoke-direct {v0, v2, p0}, Lcom/android/internal/telephony/cat/Item;-><init>(ILjava/lang/String;)V
    :try_end_1f
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_10 .. :try_end_1f} :catch_20

    goto :goto_29

    .line 141
    :catch_20
    new-instance p0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v0, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw p0

    :cond_28
    const/4 v0, 0x0

    :goto_29
    return-object v0
.end method

.method public static blacklist retrieveItemId(Lcom/android/internal/telephony/cat/ComprehensionTlv;)I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 160
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v0

    .line 161
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result p0

    .line 164
    :try_start_8
    aget-byte p0, v0, p0
    :try_end_a
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_8 .. :try_end_a} :catch_d

    and-int/lit16 p0, p0, 0xff

    return p0

    .line 166
    :catch_d
    new-instance p0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v0, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw p0
.end method

.method static blacklist retrieveItemsIconId(Lcom/android/internal/telephony/cat/ComprehensionTlv;)Lcom/android/internal/telephony/cat/ItemsIconId;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 206
    const-string v0, "retrieveItemsIconId:"

    const-string v1, "ValueParser"

    invoke-static {v1, v0}, Lcom/android/internal/telephony/cat/CatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    new-instance v0, Lcom/android/internal/telephony/cat/ItemsIconId;

    invoke-direct {v0}, Lcom/android/internal/telephony/cat/ItemsIconId;-><init>()V

    .line 209
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v2

    .line 210
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result v3

    .line 211
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getLength()I

    move-result p0

    const/4 v4, 0x1

    sub-int/2addr p0, v4

    .line 215
    :try_start_1a
    new-array v5, p0, [I

    iput-object v5, v0, Lcom/android/internal/telephony/cat/ItemsIconId;->recordNumbers:[I

    add-int/lit8 v5, v3, 0x1

    .line 218
    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    const/4 v6, 0x0

    if-nez v3, :cond_28

    goto :goto_29

    :cond_28
    move v4, v6

    :goto_29
    iput-boolean v4, v0, Lcom/android/internal/telephony/cat/ItemsIconId;->selfExplanatory:Z

    :goto_2b
    if-ge v6, p0, :cond_3a

    .line 221
    iget-object v3, v0, Lcom/android/internal/telephony/cat/ItemsIconId;->recordNumbers:[I

    add-int/lit8 v4, v6, 0x1

    add-int/lit8 v7, v5, 0x1

    aget-byte v5, v2, v5

    aput v5, v3, v6
    :try_end_37
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1a .. :try_end_37} :catch_48
    .catch Ljava/lang/NegativeArraySizeException; {:try_start_1a .. :try_end_37} :catch_3b

    move v6, v4

    move v5, v7

    goto :goto_2b

    :cond_3a
    return-object v0

    .line 227
    :catch_3b
    const-string p0, "retrieveItemsIconId: numOfItems = -1"

    invoke-static {v1, p0}, Lcom/android/internal/telephony/cat/CatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    new-instance p0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v0, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw p0

    .line 224
    :catch_48
    new-instance p0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v0, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw p0
.end method

.method public static greylist-max-r retrieveTextAttribute(Lcom/android/internal/telephony/cat/ComprehensionTlv;)Ljava/util/List;
    .registers 19
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/cat/ComprehensionTlv;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/cat/TextAttribute;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 247
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 249
    invoke-virtual/range {p0 .. p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v1

    .line 250
    invoke-virtual/range {p0 .. p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result v2

    .line 251
    invoke-virtual/range {p0 .. p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getLength()I

    move-result v3

    if-eqz v3, :cond_87

    .line 255
    div-int/lit8 v3, v3, 0x4

    const/4 v5, 0x0

    :goto_16
    if-ge v5, v3, :cond_86

    .line 259
    :try_start_18
    aget-byte v6, v1, v2

    and-int/lit16 v8, v6, 0xff

    add-int/lit8 v6, v2, 0x1

    .line 260
    aget-byte v6, v1, v6

    and-int/lit16 v9, v6, 0xff

    add-int/lit8 v6, v2, 0x2

    .line 261
    aget-byte v6, v1, v6

    and-int/lit16 v7, v6, 0xff

    add-int/lit8 v10, v2, 0x3

    .line 262
    aget-byte v10, v1, v10

    and-int/lit16 v10, v10, 0xff

    and-int/lit8 v11, v6, 0x3

    .line 265
    invoke-static {v11}, Lcom/android/internal/telephony/cat/TextAlignment;->fromInt(I)Lcom/android/internal/telephony/cat/TextAlignment;

    move-result-object v11

    shr-int/lit8 v7, v7, 0x2

    and-int/lit8 v7, v7, 0x3

    .line 268
    invoke-static {v7}, Lcom/android/internal/telephony/cat/FontSize;->fromInt(I)Lcom/android/internal/telephony/cat/FontSize;

    move-result-object v7

    if-nez v7, :cond_40

    .line 271
    sget-object v7, Lcom/android/internal/telephony/cat/FontSize;->NORMAL:Lcom/android/internal/telephony/cat/FontSize;

    :cond_40
    move-object v12, v7

    and-int/lit8 v7, v6, 0x10

    const/4 v13, 0x1

    if-eqz v7, :cond_48

    move v14, v13

    goto :goto_49

    :cond_48
    const/4 v14, 0x0

    :goto_49
    and-int/lit8 v7, v6, 0x20

    if-eqz v7, :cond_4f

    move v15, v13

    goto :goto_50

    :cond_4f
    const/4 v15, 0x0

    :goto_50
    and-int/lit8 v7, v6, 0x40

    if-eqz v7, :cond_57

    move/from16 v16, v13

    goto :goto_59

    :cond_57
    const/16 v16, 0x0

    :goto_59
    and-int/lit16 v6, v6, 0x80

    if-eqz v6, :cond_5f

    move v6, v13

    goto :goto_60

    :cond_5f
    const/4 v6, 0x0

    .line 279
    :goto_60
    invoke-static {v10}, Lcom/android/internal/telephony/cat/TextColor;->fromInt(I)Lcom/android/internal/telephony/cat/TextColor;

    move-result-object v17

    .line 281
    new-instance v13, Lcom/android/internal/telephony/cat/TextAttribute;

    move-object v7, v13

    move-object v10, v11

    move-object v11, v12

    move v12, v14

    move-object v14, v13

    move v13, v15

    move-object v15, v14

    move/from16 v14, v16

    move-object v4, v15

    move v15, v6

    move-object/from16 v16, v17

    invoke-direct/range {v7 .. v16}, Lcom/android/internal/telephony/cat/TextAttribute;-><init>(IILcom/android/internal/telephony/cat/TextAlignment;Lcom/android/internal/telephony/cat/FontSize;ZZZZLcom/android/internal/telephony/cat/TextColor;)V

    .line 284
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_79
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_18 .. :try_end_79} :catch_7e

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v2, v2, 0x4

    goto :goto_16

    .line 290
    :catch_7e
    new-instance v0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v1, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw v0

    :cond_86
    return-object v0

    :cond_87
    const/4 v0, 0x0

    return-object v0
.end method

.method public static greylist-max-r retrieveTextString(Lcom/android/internal/telephony/cat/ComprehensionTlv;)Ljava/lang/String;
    .registers 6
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 348
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v0

    .line 349
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result v1

    .line 352
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getLength()I

    move-result p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    return-object p0

    :cond_10
    add-int/lit8 p0, p0, -0x1

    .line 363
    :try_start_12
    aget-byte v2, v0, v1

    and-int/lit8 v2, v2, 0xc

    int-to-byte v2, v2

    const/16 v3, 0x8

    if-nez v2, :cond_25

    add-int/lit8 v1, v1, 0x1

    mul-int/2addr p0, v3

    .line 366
    div-int/lit8 p0, p0, 0x7

    invoke-static {v0, v1, p0}, Lcom/android/internal/telephony/GsmAlphabet;->gsm7BitPackedToString([BII)Ljava/lang/String;

    move-result-object p0

    goto :goto_3b

    :cond_25
    const/4 v4, 0x4

    if-ne v2, v4, :cond_2f

    add-int/lit8 v1, v1, 0x1

    .line 369
    invoke-static {v0, v1, p0}, Lcom/android/internal/telephony/GsmAlphabet;->gsm8BitUnpackedToString([BII)Ljava/lang/String;

    move-result-object p0

    goto :goto_3b

    :cond_2f
    if-ne v2, v3, :cond_3c

    .line 372
    new-instance v2, Ljava/lang/String;

    add-int/lit8 v1, v1, 0x1

    const-string v3, "UTF-16"

    invoke-direct {v2, v0, v1, p0, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    move-object p0, v2

    :goto_3b
    return-object p0

    .line 374
    :cond_3c
    new-instance p0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v0, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw p0
    :try_end_44
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_12 .. :try_end_44} :catch_4c
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_12 .. :try_end_44} :catch_44

    .line 382
    :catch_44
    new-instance p0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v0, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw p0

    .line 379
    :catch_4c
    new-instance p0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v0, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw p0
.end method

.method public static blacklist retrieveTpduAsSmsMessage(Lcom/android/internal/telephony/cat/ComprehensionTlv;)Landroid/telephony/SmsMessage;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    if-eqz p0, :cond_38

    .line 396
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v0

    .line 397
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result v1

    .line 398
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getLength()I

    move-result p0

    if-eqz p0, :cond_38

    add-int/2addr p0, v1

    .line 401
    :try_start_11
    invoke-static {v0, v1, p0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    .line 402
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    array-length v1, p0

    add-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/4 v1, 0x0

    .line 408
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 409
    array-length v2, p0

    invoke-virtual {v0, p0, v1, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 410
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 412
    const-string v0, "3gpp"

    invoke-static {p0, v0}, Landroid/telephony/SmsMessage;->createFromPdu([BLjava/lang/String;)Landroid/telephony/SmsMessage;

    move-result-object p0
    :try_end_2f
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_11 .. :try_end_2f} :catch_30

    return-object p0

    .line 416
    :catch_30
    new-instance p0, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v0, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw p0

    :cond_38
    const/4 p0, 0x0

    return-object p0
.end method
