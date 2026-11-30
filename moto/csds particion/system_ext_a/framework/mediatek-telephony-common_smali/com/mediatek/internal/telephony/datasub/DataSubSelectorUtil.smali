.class public Lcom/mediatek/internal/telephony/datasub/DataSubSelectorUtil;
.super Ljava/lang/Object;
.source "DataSubSelectorUtil.java"


# static fields
.field private static blacklist DBG:Z = false

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "DSSelectorUtil"

.field private static final blacklist NO_SIM_STRING_LENGTH:I = 0x3


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 15
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorUtil;->DBG:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist isActiveSub(Landroid/content/Context;I)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 43
    const/4 v0, -0x1

    .line 44
    .local v0, "subId":I
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v1

    .line 45
    .local v1, "subIds":[I
    if-eqz v1, :cond_d

    array-length v2, v1

    if-lez v2, :cond_d

    .line 46
    const/4 v2, 0x0

    aget v0, v1, v2

    .line 48
    :cond_d
    invoke-static {p0}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/telephony/SubscriptionManager;->isActiveSubId(I)Z

    move-result v2

    return v2
.end method

.method public static blacklist isAnySimNotReady(Landroid/content/Context;I)Z
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "subCount"    # I

    .line 20
    const/4 v0, 0x0

    .line 21
    .local v0, "simCount":I
    const-string v1, "phone"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 22
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v1

    .line 24
    .local v1, "phoneCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    const/4 v3, 0x1

    if-ge v2, v1, :cond_54

    .line 25
    const-string v4, ""

    .line 26
    .local v4, "iccid":Ljava/lang/String;
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v5

    check-cast v5, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 27
    .local v5, "ctrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    if-eqz v5, :cond_1f

    .line 28
    invoke-virtual {v5, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getIccid(I)Ljava/lang/String;

    move-result-object v4

    .line 31
    :cond_1f
    const-string v6, ""

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_48

    .line 32
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Not ready sim exist:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", max:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorUtil;->log(Ljava/lang/String;)V

    .line 33
    return v3

    .line 34
    :cond_48
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v6, 0x3

    if-le v3, v6, :cond_51

    .line 35
    add-int/lit8 v0, v0, 0x1

    .line 24
    .end local v4    # "iccid":Ljava/lang/String;
    .end local v5    # "ctrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    :cond_51
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 38
    .end local v2    # "i":I
    :cond_54
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "simCount:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorUtil;->log(Ljava/lang/String;)V

    .line 39
    if-eq p1, v0, :cond_6d

    goto :goto_6e

    :cond_6d
    const/4 v3, 0x0

    :goto_6e
    return v3
.end method

.method private static blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p0, "txt"    # Ljava/lang/String;

    .line 52
    sget-boolean v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorUtil;->DBG:Z

    if-eqz v0, :cond_9

    .line 53
    const-string v0, "DSSelectorUtil"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    :cond_9
    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p0, "txt"    # Ljava/lang/String;

    .line 58
    sget-boolean v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorUtil;->DBG:Z

    if-eqz v0, :cond_9

    .line 59
    const-string v0, "DSSelectorUtil"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    :cond_9
    return-void
.end method
