.class public Lcom/mediatek/internal/telephony/cdma/MtkCdmaInboundSmsHandler;
.super Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;
.source "MtkCdmaInboundSmsHandler.java"


# static fields
.field private static final blacklist ENG:Z

.field private static final blacklist VDBG:Z = false


# instance fields
.field private blacklist mTag:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 61
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaInboundSmsHandler;->ENG:Z

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;Landroid/os/Looper;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "storageMonitor"    # Lcom/android/internal/telephony/SmsStorageMonitor;
    .param p3, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p4, "smsDispatcher"    # Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;
    .param p5, "looper"    # Landroid/os/Looper;

    .line 73
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;Landroid/os/Looper;)V

    .line 59
    const-string v0, "MtkCdmaInboundSmsHandler"

    iput-object v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaInboundSmsHandler;->mTag:Ljava/lang/String;

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MtkCdmaInboundSmsHandler-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p3}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaInboundSmsHandler;->mTag:Ljava/lang/String;

    .line 75
    return-void
.end method


# virtual methods
.method protected blacklist deleteFromRawTable(Ljava/lang/String;[Ljava/lang/String;I)V
    .registers 6
    .param p1, "deleteWhere"    # Ljava/lang/String;
    .param p2, "deleteWhereArgs"    # [Ljava/lang/String;
    .param p3, "deleteType"    # I

    .line 88
    const/4 v0, 0x1

    if-ne p3, v0, :cond_6

    sget-object v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaInboundSmsHandler;->sRawUriPermanentDelete:Landroid/net/Uri;

    goto :goto_8

    :cond_6
    sget-object v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaInboundSmsHandler;->sRawUri:Landroid/net/Uri;

    .line 89
    .local v0, "uri":Landroid/net/Uri;
    :goto_8
    if-nez p1, :cond_12

    if-nez p2, :cond_12

    .line 92
    const-string v1, "No rows need be deleted from raw table!"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaInboundSmsHandler;->loge(Ljava/lang/String;)V

    .line 93
    return-void

    .line 95
    :cond_12
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;->deleteFromRawTable(Ljava/lang/String;[Ljava/lang/String;I)V

    .line 96
    return-void
.end method

.method public blacklist dispatchIntent(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Lcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;Landroid/os/UserHandle;I)V
    .registers 11
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "permission"    # Ljava/lang/String;
    .param p3, "appOp"    # Ljava/lang/String;
    .param p4, "opts"    # Landroid/os/Bundle;
    .param p5, "resultReceiver"    # Lcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;
    .param p6, "user"    # Landroid/os/UserHandle;
    .param p7, "subId"    # I

    .line 81
    const-string v0, "rTime"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 82
    invoke-super/range {p0 .. p7}, Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;->dispatchIntent(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Lcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;Landroid/os/UserHandle;I)V

    .line 83
    return-void
.end method

.method protected blacklist dispatchMessageRadioSpecific(Lcom/android/internal/telephony/SmsMessageBase;II)I
    .registers 6
    .param p1, "smsb"    # Lcom/android/internal/telephony/SmsMessageBase;
    .param p2, "smsSource"    # I
    .param p3, "token"    # I

    .line 101
    move-object v0, p1

    check-cast v0, Lcom/android/internal/telephony/cdma/SmsMessage;

    .line 102
    .local v0, "sms":Lcom/android/internal/telephony/cdma/SmsMessage;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/cdma/MtkSmsMessage;->newMtkSmsMessage(Lcom/android/internal/telephony/cdma/SmsMessage;)Lcom/mediatek/internal/telephony/cdma/MtkSmsMessage;

    move-result-object v0

    .line 103
    invoke-super {p0, v0, p2, p3}, Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;->dispatchMessageRadioSpecific(Lcom/android/internal/telephony/SmsMessageBase;II)I

    move-result v1

    .line 104
    .local v1, "ret":I
    return v1
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 119
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaInboundSmsHandler;->mTag:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 128
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaInboundSmsHandler;->mTag:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "e"    # Ljava/lang/Throwable;

    .line 138
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaInboundSmsHandler;->mTag:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 139
    return-void
.end method

.method protected blacklist onModifyQueryWhereArgs([Ljava/lang/String;)[Ljava/lang/String;
    .registers 6
    .param p1, "whereArgs"    # [Ljava/lang/String;

    .line 109
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaInboundSmsHandler;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 110
    .local v0, "subId":Ljava/lang/String;
    const/4 v1, 0x0

    aget-object v1, p1, v1

    const/4 v2, 0x1

    aget-object v2, p1, v2

    const/4 v3, 0x2

    aget-object v3, p1, v3

    filled-new-array {v1, v2, v3, v0}, [Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
