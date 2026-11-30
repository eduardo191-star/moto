.class public Lcom/mediatek/internal/telephony/uicc/MtkUiccSlot;
.super Lcom/android/internal/telephony/uicc/UiccSlot;
.source "MtkUiccSlot.java"


# static fields
.field static final blacklist LOG_TAG:Ljava/lang/String; = "MtkUiccSlot"


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;Z)V
    .registers 5
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "isActive"    # Z

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/uicc/UiccSlot;-><init>(Landroid/content/Context;Z)V

    .line 53
    const-string v0, "MtkUiccSlot"

    const-string v1, "Creating"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    return-void
.end method


# virtual methods
.method public blacklist isEuicc()Z
    .registers 2

    .line 58
    invoke-super {p0}, Lcom/android/internal/telephony/uicc/UiccSlot;->isEuicc()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccSlot;->getEid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method public blacklist resetPortAndState()V
    .registers 8

    .line 62
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccSlot;->getPortList()[I

    move-result-object v0

    .line 63
    .local v0, "portList":[I
    const/4 v1, 0x0

    .line 64
    .local v1, "activePort":I
    if-nez v0, :cond_8

    .line 65
    return-void

    .line 68
    :cond_8
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_b
    if-ge v4, v2, :cond_1a

    aget v5, v0, v4

    .line 69
    .local v5, "i":I
    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/uicc/MtkUiccSlot;->isPortActive(I)Z

    move-result v6

    if-eqz v6, :cond_17

    .line 70
    add-int/lit8 v1, v1, 0x1

    .line 68
    .end local v5    # "i":I
    :cond_17
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    .line 74
    :cond_1a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "resetPortAndState, activePort = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "MtkUiccSlot"

    invoke-static {v4, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    const/4 v2, 0x1

    if-le v1, v2, :cond_4b

    .line 76
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccSlot;->mUiccCard:Lcom/android/internal/telephony/uicc/UiccCard;

    if-eqz v2, :cond_46

    .line 77
    array-length v2, v0

    :goto_3a
    if-ge v3, v2, :cond_46

    aget v4, v0, v3

    .line 78
    .local v4, "i":I
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccSlot;->mUiccCard:Lcom/android/internal/telephony/uicc/UiccCard;

    invoke-virtual {v5, v4}, Lcom/android/internal/telephony/uicc/UiccCard;->disposePort(I)V

    .line 77
    .end local v4    # "i":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_3a

    .line 81
    :cond_46
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccSlot;->mCardState:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    .line 83
    :cond_4b
    return-void
.end method
