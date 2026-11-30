.class abstract Lcom/mediatek/internal/telephony/cat/MtkValueParser;
.super Ljava/lang/Object;
.source "MtkValueParser.java"


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist retrieveAlphaId(Lcom/android/internal/telephony/cat/ComprehensionTlv;Z)Ljava/lang/String;
    .registers 8
    .param p0, "ctlv"    # Lcom/android/internal/telephony/cat/ComprehensionTlv;
    .param p1, "noAlphaUsrCnf"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 98
    if-eqz p0, :cond_39

    .line 99
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v0

    .line 100
    .local v0, "rawValue":[B
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result v1

    .line 101
    .local v1, "valueIndex":I
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getLength()I

    move-result v2

    .line 102
    .local v2, "length":I
    if-eqz v2, :cond_1e

    .line 104
    :try_start_10
    invoke-static {v0, v1, v2}, Lcom/android/internal/telephony/uicc/IccUtils;->adnStringFieldToString([BII)Ljava/lang/String;

    move-result-object v3
    :try_end_14
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_10 .. :try_end_14} :catch_15

    return-object v3

    .line 105
    :catch_15
    move-exception v3

    .line 106
    .local v3, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v4, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v5, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {v4, v5}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw v4

    .line 109
    .end local v3    # "e":Ljava/lang/IndexOutOfBoundsException;
    :cond_1e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Alpha Id length="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ValueParser"

    invoke-static {v4, v3}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    const-string v3, ""

    return-object v3

    .line 119
    .end local v0    # "rawValue":[B
    .end local v1    # "valueIndex":I
    .end local v2    # "length":I
    :cond_39
    if-eqz p1, :cond_3d

    const/4 v0, 0x0

    goto :goto_3f

    :cond_3d
    const-string v0, "Default Message"

    :goto_3f
    return-object v0
.end method

.method static blacklist retrieveItem(Lcom/android/internal/telephony/cat/ComprehensionTlv;)Lcom/android/internal/telephony/cat/Item;
    .registers 9
    .param p0, "ctlv"    # Lcom/android/internal/telephony/cat/ComprehensionTlv;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 64
    const/4 v0, 0x0

    .line 66
    .local v0, "item":Lcom/android/internal/telephony/cat/Item;
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v1

    .line 67
    .local v1, "rawValue":[B
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result v2

    .line 68
    .local v2, "valueIndex":I
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getLength()I

    move-result v3

    .line 70
    .local v3, "length":I
    if-eqz v3, :cond_2a

    .line 71
    add-int/lit8 v4, v3, -0x1

    .line 74
    .local v4, "textLen":I
    :try_start_11
    aget-byte v5, v1, v2

    and-int/lit16 v5, v5, 0xff

    .line 75
    .local v5, "id":I
    add-int/lit8 v6, v2, 0x1

    invoke-static {v1, v6, v4}, Lcom/android/internal/telephony/uicc/IccUtils;->adnStringFieldToString([BII)Ljava/lang/String;

    move-result-object v6

    .line 76
    .local v6, "text":Ljava/lang/String;
    new-instance v7, Lcom/android/internal/telephony/cat/Item;

    invoke-direct {v7, v5, v6}, Lcom/android/internal/telephony/cat/Item;-><init>(ILjava/lang/String;)V
    :try_end_20
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_11 .. :try_end_20} :catch_22

    move-object v0, v7

    .line 81
    .end local v5    # "id":I
    .end local v6    # "text":Ljava/lang/String;
    goto :goto_2a

    .line 77
    :catch_22
    move-exception v5

    .line 80
    .local v5, "e":Ljava/lang/IndexOutOfBoundsException;
    const-string v6, "ValueParser"

    const-string v7, "retrieveItem fail"

    invoke-static {v6, v7}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    .end local v4    # "textLen":I
    .end local v5    # "e":Ljava/lang/IndexOutOfBoundsException;
    :cond_2a
    :goto_2a
    return-object v0
.end method

.method static blacklist retrieveNextActionIndicator(Lcom/android/internal/telephony/cat/ComprehensionTlv;)[B
    .registers 8
    .param p0, "ctlv"    # Lcom/android/internal/telephony/cat/ComprehensionTlv;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 125
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v0

    .line 126
    .local v0, "rawValue":[B
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result v1

    .line 127
    .local v1, "valueIndex":I
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getLength()I

    move-result v2

    .line 129
    .local v2, "length":I
    new-array v3, v2, [B

    .line 131
    .local v3, "nai":[B
    const/4 v4, 0x0

    .local v4, "index":I
    :goto_f
    if-ge v4, v2, :cond_25

    .line 132
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "index":I
    .local v5, "index":I
    add-int/lit8 v6, v1, 0x1

    .end local v1    # "valueIndex":I
    .local v6, "valueIndex":I
    :try_start_15
    aget-byte v1, v0, v1

    aput-byte v1, v3, v4
    :try_end_19
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_15 .. :try_end_19} :catch_1c

    move v4, v5

    move v1, v6

    goto :goto_f

    .line 134
    .end local v5    # "index":I
    :catch_1c
    move-exception v1

    .line 135
    .local v1, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v4, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v5, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {v4, v5}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw v4

    .line 136
    .end local v6    # "valueIndex":I
    .local v1, "valueIndex":I
    :cond_25
    nop

    .line 137
    return-object v3
.end method

.method static blacklist retrieveTarget(Lcom/android/internal/telephony/cat/ComprehensionTlv;)I
    .registers 7
    .param p0, "ctlv"    # Lcom/android/internal/telephony/cat/ComprehensionTlv;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 141
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getRawValue()[B

    move-result-object v0

    .line 142
    .local v0, "rawValue":[B
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/ComprehensionTlv;->getValueIndex()I

    move-result v1

    .line 143
    .local v1, "valueIndex":I
    const/4 v2, 0x0

    .line 146
    .local v2, "target":I
    :try_start_9
    aget-byte v3, v0, v1
    :try_end_b
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_9 .. :try_end_b} :catch_f

    and-int/lit16 v2, v3, 0xff

    .line 149
    nop

    .line 150
    return v2

    .line 147
    :catch_f
    move-exception v3

    .line 148
    .local v3, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v4, Lcom/android/internal/telephony/cat/ResultException;

    sget-object v5, Lcom/android/internal/telephony/cat/ResultCode;->CMD_DATA_NOT_UNDERSTOOD:Lcom/android/internal/telephony/cat/ResultCode;

    invoke-direct {v4, v5}, Lcom/android/internal/telephony/cat/ResultException;-><init>(Lcom/android/internal/telephony/cat/ResultCode;)V

    throw v4
.end method
