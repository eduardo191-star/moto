.class Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;
.super Landroid/os/AsyncTask;
.source "SMSDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "AsyncPersistOrUpdateTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private final blacklist mContext:Landroid/content/Context;

.field private blacklist mError:I

.field private blacklist mErrorCode:I

.field private blacklist mFail:Z

.field private blacklist mMessageType:I

.field final synthetic blacklist this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;Landroid/content/Context;IIIZ)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 2972
    iput-object p1, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 2973
    iput-object p2, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->mContext:Landroid/content/Context;

    .line 2974
    iput p3, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->mMessageType:I

    .line 2975
    iput p4, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->mErrorCode:I

    .line 2976
    iput p5, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->mError:I

    .line 2977
    iput-boolean p6, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->mFail:Z

    return-void
.end method


# virtual methods
.method protected bridge synthetic whitelist doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 2964
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p0

    return-object p0
.end method

.method protected varargs blacklist doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .registers 4

    .line 2982
    iget-object p1, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    iget-object v0, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->mMessageType:I

    iget p0, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->mErrorCode:I

    invoke-static {p1, v0, v1, p0}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->-$$Nest$mpersistOrUpdateMessage(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;Landroid/content/Context;II)V

    const/4 p0, 0x0

    return-object p0
.end method

.method protected bridge synthetic whitelist onPostExecute(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 2964
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected blacklist onPostExecute(Ljava/lang/Void;)V
    .registers 9

    .line 2988
    const-string p1, "SMSDispatcher"

    const-string v0, "pdu"

    const-string v1, "smsc"

    iget-object v2, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    iget-object v2, v2, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mSentIntent:Landroid/app/PendingIntent;

    if-eqz v2, :cond_d2

    .line 2991
    :try_start_c
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 2992
    iget-object v3, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    iget-object v3, v3, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mMessageUri:Landroid/net/Uri;

    if-eqz v3, :cond_20

    .line 2994
    const-string v4, "uri"

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2996
    :cond_20
    iget-boolean v3, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->mFail:Z

    if-eqz v3, :cond_2d

    iget v3, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->mErrorCode:I

    if-eqz v3, :cond_2d

    .line 2997
    const-string v4, "errorCode"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2999
    :cond_2d
    iget-object v3, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    invoke-static {v3}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->-$$Nest$fgetmUnsentPartCount(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v3

    if-eqz v3, :cond_3b

    .line 3001
    const-string v3, "SendNextMsg"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 3003
    :cond_3b
    iget-object v3, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    iget-wide v3, v3, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mMessageId:J

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-eqz v5, :cond_4a

    .line 3006
    const-string v5, "MessageId"

    invoke-virtual {v2, v5, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 3008
    :cond_4a
    const-string v3, "format"

    iget-object v4, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    iget-object v4, v4, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mFormat:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3009
    const-string v3, "ims"

    iget-object v4, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    iget-boolean v4, v4, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mUsesImsServiceForIms:Z

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 3013
    iget-object v3, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    iget-object v3, v3, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mData:Ljava/util/HashMap;

    const/4 v4, 0x0

    if-eqz v3, :cond_8c

    .line 3014
    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_75

    .line 3015
    iget-object v3, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    iget-object v3, v3, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mData:Ljava/util/HashMap;

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    array-length v1, v1

    goto :goto_76

    :cond_75
    move v1, v4

    .line 3017
    :goto_76
    iget-object v3, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    iget-object v3, v3, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mData:Ljava/util/HashMap;

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_8b

    .line 3018
    iget-object v3, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    iget-object v3, v3, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mData:Ljava/util/HashMap;

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    array-length v4, v0

    :cond_8b
    add-int/2addr v4, v1

    .line 3022
    :cond_8c
    sget-object v0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->PDU_SIZE:Ljava/lang/String;

    invoke-virtual {v2, v0, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3023
    iget-boolean v0, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->mFail:Z

    if-nez v0, :cond_c1

    .line 3024
    sget-object v0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->MSG_REF_NUM:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    iget v1, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mMessageRef:I

    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3025
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "message reference number : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    iget v1, v1, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mMessageRef:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3026
    iget-object v0, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    iget-object v0, v0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mSentIntent:Landroid/app/PendingIntent;

    iget-object p0, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->mContext:Landroid/content/Context;

    const/4 v1, -0x1

    invoke-virtual {v0, p0, v1, v2}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V

    goto :goto_d2

    .line 3028
    :cond_c1
    iget-object v0, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->this$0:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    iget-object v0, v0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mSentIntent:Landroid/app/PendingIntent;

    iget-object v1, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->mContext:Landroid/content/Context;

    iget p0, p0, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker$AsyncPersistOrUpdateTask;->mError:I

    invoke-virtual {v0, v1, p0, v2}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V
    :try_end_cc
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_c .. :try_end_cc} :catch_cd

    goto :goto_d2

    .line 3031
    :catch_cd
    const-string p0, "Failed to send result"

    invoke-static {p1, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d2
    :goto_d2
    return-void
.end method
