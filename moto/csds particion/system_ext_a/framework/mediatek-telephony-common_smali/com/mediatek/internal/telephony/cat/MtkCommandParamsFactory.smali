.class public Lcom/mediatek/internal/telephony/cat/MtkCommandParamsFactory;
.super Lcom/android/internal/telephony/cat/CommandParamsFactory;
.source "MtkCommandParamsFactory.java"


# static fields
.field public static final blacklist BATTERY_STATE:I = 0xa


# instance fields
.field private blacklist mContext:Landroid/content/Context;

.field blacklist tlvIndex:I


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/cat/RilMessageDecoder;Lcom/android/internal/telephony/uicc/IccFileHandler;Landroid/content/Context;)V
    .registers 5
    .param p1, "caller"    # Lcom/android/internal/telephony/cat/RilMessageDecoder;
    .param p2, "fh"    # Lcom/android/internal/telephony/uicc/IccFileHandler;
    .param p3, "context"    # Landroid/content/Context;

    .line 101
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/cat/CommandParamsFactory;-><init>(Lcom/android/internal/telephony/cat/RilMessageDecoder;Lcom/android/internal/telephony/uicc/IccFileHandler;Landroid/content/Context;)V

    .line 97
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCommandParamsFactory;->tlvIndex:I

    .line 102
    iput-object p3, p0, Lcom/mediatek/internal/telephony/cat/MtkCommandParamsFactory;->mContext:Landroid/content/Context;

    .line 103
    return-void
.end method


# virtual methods
.method protected blacklist handleBatteryStateInfo(Lcom/android/internal/telephony/cat/CommandDetails;)Z
    .registers 4
    .param p1, "cmdDet"    # Lcom/android/internal/telephony/cat/CommandDetails;

    .line 149
    iget v0, p1, Lcom/android/internal/telephony/cat/CommandDetails;->commandQualifier:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_f

    .line 150
    new-instance v0, Lcom/android/internal/telephony/cat/CommandParams;

    invoke-direct {v0, p1}, Lcom/android/internal/telephony/cat/CommandParams;-><init>(Lcom/android/internal/telephony/cat/CommandDetails;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkCommandParamsFactory;->mCmdParams:Lcom/android/internal/telephony/cat/CommandParams;

    .line 151
    const/4 v0, 0x1

    return v0

    .line 153
    :cond_f
    const/4 v0, 0x0

    return v0
.end method

.method protected blacklist onCreatMenu()Lcom/android/internal/telephony/cat/Menu;
    .registers 2

    .line 107
    new-instance v0, Lcom/mediatek/internal/telephony/cat/MtkMenu;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/cat/MtkMenu;-><init>()V

    return-object v0
.end method

.method protected blacklist onGetAlphaId(Lcom/android/internal/telephony/cat/ComprehensionTlv;)Ljava/lang/String;
    .registers 6
    .param p1, "ctlv"    # Lcom/android/internal/telephony/cat/ComprehensionTlv;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/cat/ResultException;
        }
    .end annotation

    .line 112
    const/4 v0, 0x0

    .line 114
    .local v0, "text":Ljava/lang/String;
    :try_start_1
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/cat/MtkCommandParamsFactory;->mNoAlphaUsrCnf:Z

    invoke-static {p1, v1}, Lcom/mediatek/internal/telephony/cat/MtkValueParser;->retrieveAlphaId(Lcom/android/internal/telephony/cat/ComprehensionTlv;Z)Ljava/lang/String;

    move-result-object v1
    :try_end_7
    .catch Lcom/android/internal/telephony/cat/ResultException; {:try_start_1 .. :try_end_7} :catch_9

    move-object v0, v1

    .line 117
    goto :goto_24

    .line 115
    :catch_9
    move-exception v1

    .line 116
    .local v1, "e":Lcom/android/internal/telephony/cat/ResultException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "retrieveAlphaId ResultException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Lcom/android/internal/telephony/cat/ResultException;->result()Lcom/android/internal/telephony/cat/ResultCode;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 118
    .end local v1    # "e":Lcom/android/internal/telephony/cat/ResultException;
    :goto_24
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "add AlphaId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 119
    return-object v0
.end method

.method protected blacklist onGetEventList([BII[I)V
    .registers 8
    .param p1, "rawValue"    # [B
    .param p2, "valueIndex"    # I
    .param p3, "valueLen"    # I
    .param p4, "eventList"    # [I

    .line 159
    const/4 v0, 0x0

    .local v0, "index":I
    :goto_1
    if-ge v0, p3, :cond_2e

    .line 160
    aget-byte v1, p1, p2

    aput v1, p4, v0

    .line 161
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CPF-processSetUpEventList: eventList["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v2, p4, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->v(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    add-int/lit8 v0, v0, 0x1

    .line 164
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 166
    .end local v0    # "index":I
    :cond_2e
    return-void
.end method

.method protected blacklist onSetNextActionIndicator(Ljava/util/List;Lcom/android/internal/telephony/cat/Menu;)V
    .registers 8
    .param p2, "menu"    # Lcom/android/internal/telephony/cat/Menu;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/cat/ComprehensionTlv;",
            ">;",
            "Lcom/android/internal/telephony/cat/Menu;",
            ")V"
        }
    .end annotation

    .line 126
    .local p1, "ctlvs":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/telephony/cat/ComprehensionTlv;>;"
    instance-of v0, p2, Lcom/mediatek/internal/telephony/cat/MtkMenu;

    if-eqz v0, :cond_4b

    .line 127
    move-object v0, p2

    check-cast v0, Lcom/mediatek/internal/telephony/cat/MtkMenu;

    .line 128
    .local v0, "mtkMenu":Lcom/mediatek/internal/telephony/cat/MtkMenu;
    sget-object v1, Lcom/android/internal/telephony/cat/ComprehensionTlvTag;->NEXT_ACTION_INDICATOR:Lcom/android/internal/telephony/cat/ComprehensionTlvTag;

    invoke-virtual {p0, v1, p1}, Lcom/mediatek/internal/telephony/cat/MtkCommandParamsFactory;->searchForTag(Lcom/android/internal/telephony/cat/ComprehensionTlvTag;Ljava/util/List;)Lcom/android/internal/telephony/cat/ComprehensionTlv;

    move-result-object v1

    .line 129
    .local v1, "ctlv":Lcom/android/internal/telephony/cat/ComprehensionTlv;
    if-eqz v1, :cond_4b

    .line 131
    :try_start_f
    invoke-static {v1}, Lcom/mediatek/internal/telephony/cat/MtkValueParser;->retrieveNextActionIndicator(Lcom/android/internal/telephony/cat/ComprehensionTlv;)[B

    move-result-object v2

    iput-object v2, v0, Lcom/mediatek/internal/telephony/cat/MtkMenu;->nextActionIndicator:[B
    :try_end_15
    .catch Lcom/android/internal/telephony/cat/ResultException; {:try_start_f .. :try_end_15} :catch_16

    .line 134
    goto :goto_31

    .line 132
    :catch_16
    move-exception v2

    .line 133
    .local v2, "e":Lcom/android/internal/telephony/cat/ResultException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "retrieveNextActionIndicator ResultException: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/android/internal/telephony/cat/ResultException;->result()Lcom/android/internal/telephony/cat/ResultCode;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 136
    .end local v2    # "e":Lcom/android/internal/telephony/cat/ResultException;
    :goto_31
    :try_start_31
    iget-object v2, v0, Lcom/mediatek/internal/telephony/cat/MtkMenu;->nextActionIndicator:[B

    array-length v2, v2

    iget-object v3, v0, Lcom/mediatek/internal/telephony/cat/MtkMenu;->items:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-eq v2, v3, :cond_44

    .line 137
    const-string v2, "nextActionIndicator.length != number of menu items"

    invoke-static {p0, v2}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    const/4 v2, 0x0

    iput-object v2, v0, Lcom/mediatek/internal/telephony/cat/MtkMenu;->nextActionIndicator:[B
    :try_end_44
    .catch Ljava/lang/NullPointerException; {:try_start_31 .. :try_end_44} :catch_45

    .line 142
    :cond_44
    goto :goto_4b

    .line 140
    :catch_45
    move-exception v2

    .line 141
    .local v2, "ne":Ljava/lang/NullPointerException;
    const-string v3, "nextActionIndicator is null."

    invoke-static {p0, v3}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 145
    .end local v0    # "mtkMenu":Lcom/mediatek/internal/telephony/cat/MtkMenu;
    .end local v1    # "ctlv":Lcom/android/internal/telephony/cat/ComprehensionTlv;
    .end local v2    # "ne":Ljava/lang/NullPointerException;
    :cond_4b
    :goto_4b
    return-void
.end method
