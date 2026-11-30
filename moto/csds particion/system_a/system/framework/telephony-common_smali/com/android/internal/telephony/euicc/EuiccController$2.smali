.class Lcom/android/internal/telephony/euicc/EuiccController$2;
.super Ljava/lang/Object;
.source "EuiccController.java"

# interfaces
.implements Lcom/android/internal/telephony/euicc/EuiccConnector$DownloadCommandCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/internal/telephony/euicc/EuiccController;->downloadSubscriptionPrivileged(IIJLandroid/telephony/euicc/DownloadableSubscription;ZZLjava/lang/String;Landroid/os/Bundle;Landroid/app/PendingIntent;ZLjava/util/Set;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/euicc/EuiccController;

.field final synthetic blacklist val$callbackIntent:Landroid/app/PendingIntent;

.field final synthetic blacklist val$callingPackage:Ljava/lang/String;

.field final synthetic blacklist val$callingToken:J

.field final synthetic blacklist val$cardId:I

.field final synthetic blacklist val$existingSubscriptions:Ljava/util/Set;

.field final synthetic blacklist val$markAsOwnedByAdmin:Z

.field final synthetic blacklist val$portIndex:I

.field final synthetic blacklist val$subscription:Landroid/telephony/euicc/DownloadableSubscription;

.field final synthetic blacklist val$switchAfterDownload:Z


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/euicc/EuiccController;Landroid/telephony/euicc/DownloadableSubscription;ZLandroid/app/PendingIntent;ZLjava/lang/String;ILjava/util/Set;JI)V
    .registers 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 841
    iput-object p1, p0, Lcom/android/internal/telephony/euicc/EuiccController$2;->this$0:Lcom/android/internal/telephony/euicc/EuiccController;

    iput-object p2, p0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$subscription:Landroid/telephony/euicc/DownloadableSubscription;

    iput-boolean p3, p0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$switchAfterDownload:Z

    iput-object p4, p0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callbackIntent:Landroid/app/PendingIntent;

    iput-boolean p5, p0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$markAsOwnedByAdmin:Z

    iput-object p6, p0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callingPackage:Ljava/lang/String;

    iput p7, p0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$cardId:I

    iput-object p8, p0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$existingSubscriptions:Ljava/util/Set;

    iput-wide p9, p0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callingToken:J

    iput p11, p0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$portIndex:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onDownloadComplete(Landroid/service/euicc/DownloadSubscriptionResult;)V
    .registers 21

    move-object/from16 v0, p0

    .line 844
    new-instance v11, Landroid/content/Intent;

    invoke-direct {v11}, Landroid/content/Intent;-><init>()V

    .line 846
    invoke-virtual/range {p1 .. p1}, Landroid/service/euicc/DownloadSubscriptionResult;->getResult()I

    move-result v1

    const/4 v2, -0x2

    const/4 v12, 0x1

    if-eq v1, v2, :cond_7d

    const/4 v2, -0x1

    if-eq v1, v2, :cond_60

    if-eqz v1, :cond_20

    .line 925
    iget-object v1, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->this$0:Lcom/android/internal/telephony/euicc/EuiccController;

    invoke-virtual/range {p1 .. p1}, Landroid/service/euicc/DownloadSubscriptionResult;->getResult()I

    move-result v2

    invoke-static {v1, v11, v2}, Lcom/android/internal/telephony/euicc/EuiccController;->-$$Nest$maddExtrasToResultIntent(Lcom/android/internal/telephony/euicc/EuiccController;Landroid/content/Intent;I)V

    const/4 v12, 0x2

    goto/16 :goto_d3

    .line 851
    :cond_20
    iget-object v1, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->this$0:Lcom/android/internal/telephony/euicc/EuiccController;

    invoke-static {v1}, Lcom/android/internal/telephony/euicc/EuiccController;->-$$Nest$fgetmContext(Lcom/android/internal/telephony/euicc/EuiccController;)Landroid/content/Context;

    move-result-object v1

    .line 852
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "euicc_provisioned"

    .line 851
    invoke-static {v1, v2, v12}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 855
    const-string v1, "android.telephony.euicc.extra.EMBEDDED_SUBSCRIPTION_DOWNLOADABLE_SUBSCRIPTION"

    iget-object v2, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$subscription:Landroid/telephony/euicc/DownloadableSubscription;

    invoke-virtual {v11, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 858
    iget-boolean v1, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$switchAfterDownload:Z

    const/4 v2, 0x0

    if-nez v1, :cond_4e

    .line 861
    iget-object v1, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->this$0:Lcom/android/internal/telephony/euicc/EuiccController;

    iget-object v3, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callbackIntent:Landroid/app/PendingIntent;

    iget-boolean v4, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$markAsOwnedByAdmin:Z

    iget-object v5, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callingPackage:Ljava/lang/String;

    iget v6, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$cardId:I

    iget-object v7, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$existingSubscriptions:Ljava/util/Set;

    move-object v0, v1

    move-object v1, v3

    move-object v3, v11

    invoke-virtual/range {v0 .. v7}, Lcom/android/internal/telephony/euicc/EuiccController;->refreshSubscriptionsAndSendResult(Landroid/app/PendingIntent;ILandroid/content/Intent;ZLjava/lang/String;ILjava/util/Set;)V

    return-void

    .line 870
    :cond_4e
    iget-boolean v1, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$markAsOwnedByAdmin:Z

    if-eqz v1, :cond_5d

    .line 871
    iget-object v1, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->this$0:Lcom/android/internal/telephony/euicc/EuiccController;

    iget-object v3, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callingPackage:Ljava/lang/String;

    iget v4, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$cardId:I

    iget-object v5, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$existingSubscriptions:Ljava/util/Set;

    invoke-static {v1, v12, v3, v4, v5}, Lcom/android/internal/telephony/euicc/EuiccController;->-$$Nest$mrefreshSubscriptionsOwnership(Lcom/android/internal/telephony/euicc/EuiccController;ZLjava/lang/String;ILjava/util/Set;)V

    :cond_5d
    move v12, v2

    goto/16 :goto_d3

    .line 877
    :cond_60
    iget-object v1, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->this$0:Lcom/android/internal/telephony/euicc/EuiccController;

    iget-object v4, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callingPackage:Ljava/lang/String;

    iget-wide v2, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callingToken:J

    iget-object v5, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$subscription:Landroid/telephony/euicc/DownloadableSubscription;

    iget-boolean v6, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$switchAfterDownload:Z

    .line 882
    invoke-static {v2, v3, v5, v6, v4}, Lcom/android/internal/telephony/euicc/EuiccOperation;->forDownloadDeactivateSim(JLandroid/telephony/euicc/DownloadableSubscription;ZLjava/lang/String;)Lcom/android/internal/telephony/euicc/EuiccOperation;

    move-result-object v7

    iget v8, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$cardId:I

    iget v9, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$portIndex:I

    iget-boolean v10, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$switchAfterDownload:Z

    .line 877
    const-string v3, "android.service.euicc.action.RESOLVE_DEACTIVATE_SIM"

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v11

    invoke-virtual/range {v1 .. v10}, Lcom/android/internal/telephony/euicc/EuiccController;->addResolutionIntentWithPort(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;IZLcom/android/internal/telephony/euicc/EuiccOperation;IIZ)V

    goto :goto_d3

    .line 895
    :cond_7d
    iget-object v1, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$subscription:Landroid/telephony/euicc/DownloadableSubscription;

    invoke-virtual {v1}, Landroid/telephony/euicc/DownloadableSubscription;->getConfirmationCode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    xor-int/lit8 v6, v1, 0x1

    .line 898
    invoke-virtual/range {p1 .. p1}, Landroid/service/euicc/DownloadSubscriptionResult;->getResolvableErrors()I

    move-result v1

    if-eqz v1, :cond_b8

    .line 899
    iget-object v1, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->this$0:Lcom/android/internal/telephony/euicc/EuiccController;

    iget-object v4, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callingPackage:Ljava/lang/String;

    .line 902
    invoke-virtual/range {p1 .. p1}, Landroid/service/euicc/DownloadSubscriptionResult;->getResolvableErrors()I

    move-result v5

    iget-wide v13, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callingToken:J

    iget-object v15, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$subscription:Landroid/telephony/euicc/DownloadableSubscription;

    iget-boolean v2, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$switchAfterDownload:Z

    iget-object v3, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callingPackage:Ljava/lang/String;

    .line 906
    invoke-virtual/range {p1 .. p1}, Landroid/service/euicc/DownloadSubscriptionResult;->getResolvableErrors()I

    move-result v18

    move/from16 v16, v2

    move-object/from16 v17, v3

    .line 904
    invoke-static/range {v13 .. v18}, Lcom/android/internal/telephony/euicc/EuiccOperation;->forDownloadResolvableErrors(JLandroid/telephony/euicc/DownloadableSubscription;ZLjava/lang/String;I)Lcom/android/internal/telephony/euicc/EuiccOperation;

    move-result-object v7

    iget v8, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$cardId:I

    iget v9, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$portIndex:I

    iget-boolean v10, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$switchAfterDownload:Z

    .line 899
    const-string v3, "android.service.euicc.action.RESOLVE_RESOLVABLE_ERRORS"

    move-object v2, v11

    invoke-virtual/range {v1 .. v10}, Lcom/android/internal/telephony/euicc/EuiccController;->addResolutionIntentWithPort(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;IZLcom/android/internal/telephony/euicc/EuiccOperation;IIZ)V

    goto :goto_d3

    .line 910
    :cond_b8
    iget-object v1, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->this$0:Lcom/android/internal/telephony/euicc/EuiccController;

    iget-object v4, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callingPackage:Ljava/lang/String;

    iget-wide v2, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callingToken:J

    iget-object v5, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$subscription:Landroid/telephony/euicc/DownloadableSubscription;

    iget-boolean v7, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$switchAfterDownload:Z

    .line 915
    invoke-static {v2, v3, v5, v7, v4}, Lcom/android/internal/telephony/euicc/EuiccOperation;->forDownloadConfirmationCode(JLandroid/telephony/euicc/DownloadableSubscription;ZLjava/lang/String;)Lcom/android/internal/telephony/euicc/EuiccOperation;

    move-result-object v7

    iget v8, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$cardId:I

    iget v9, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$portIndex:I

    iget-boolean v10, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$switchAfterDownload:Z

    .line 910
    const-string v3, "android.service.euicc.action.RESOLVE_CONFIRMATION_CODE"

    const/4 v5, 0x0

    move-object v2, v11

    invoke-virtual/range {v1 .. v10}, Lcom/android/internal/telephony/euicc/EuiccController;->addResolutionIntentWithPort(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;IZLcom/android/internal/telephony/euicc/EuiccOperation;IIZ)V

    .line 929
    :goto_d3
    iget-object v1, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->this$0:Lcom/android/internal/telephony/euicc/EuiccController;

    iget-object v0, v0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callbackIntent:Landroid/app/PendingIntent;

    invoke-virtual {v1, v0, v12, v11}, Lcom/android/internal/telephony/euicc/EuiccController;->sendResult(Landroid/app/PendingIntent;ILandroid/content/Intent;)V

    return-void
.end method

.method public blacklist onEuiccServiceUnavailable()V
    .registers 4

    .line 934
    iget-object v0, p0, Lcom/android/internal/telephony/euicc/EuiccController$2;->this$0:Lcom/android/internal/telephony/euicc/EuiccController;

    iget-object p0, p0, Lcom/android/internal/telephony/euicc/EuiccController$2;->val$callbackIntent:Landroid/app/PendingIntent;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/internal/telephony/euicc/EuiccController;->sendResult(Landroid/app/PendingIntent;ILandroid/content/Intent;)V

    return-void
.end method
