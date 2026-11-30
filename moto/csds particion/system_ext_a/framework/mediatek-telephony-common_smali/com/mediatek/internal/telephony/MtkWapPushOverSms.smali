.class public Lcom/mediatek/internal/telephony/MtkWapPushOverSms;
.super Lcom/android/internal/telephony/WapPushOverSms;
.source "MtkWapPushOverSms.java"


# static fields
.field private static final blacklist ENG:Z

.field private static final blacklist TAG:Ljava/lang/String; = "Mtk_WAP_PUSH"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 74
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->ENG:Z

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 77
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/WapPushOverSms;-><init>(Landroid/content/Context;)V

    .line 78
    return-void
.end method


# virtual methods
.method public blacklist dispatchWapPdu([BLcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;Lcom/android/internal/telephony/InboundSmsHandler;Ljava/lang/String;Ljava/lang/String;IJ)I
    .registers 32
    .param p1, "pdu"    # [B
    .param p2, "receiver"    # Lcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;
    .param p3, "handler"    # Lcom/android/internal/telephony/InboundSmsHandler;
    .param p4, "address"    # Ljava/lang/String;
    .param p5, "scAddr"    # Ljava/lang/String;
    .param p6, "subId"    # I
    .param p7, "messageId"    # J

    .line 92
    move-object/from16 v1, p0

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-wide/from16 v4, p7

    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->ENG:Z

    if-eqz v0, :cond_13

    const-string v0, "Mtk_WAP_PUSH"

    const-string v6, "dispathchWapPdu!"

    invoke-static {v0, v6}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    :cond_13
    move-object/from16 v6, p1

    move-object/from16 v15, p3

    invoke-virtual {v1, v6, v15}, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->decodeWapPdu([BLcom/android/internal/telephony/InboundSmsHandler;)Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;

    move-result-object v14

    .line 94
    .local v14, "result":Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;
    iget v0, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->statusCode:I

    const/4 v13, -0x1

    if-eq v0, v13, :cond_23

    .line 95
    iget v0, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->statusCode:I

    return v0

    .line 103
    :cond_23
    iget-object v0, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->wapAppId:Ljava/lang/String;

    const/16 v7, 0x13b

    const/4 v8, 0x1

    const/4 v9, 0x2

    if-eqz v0, :cond_eb

    .line 105
    const/4 v10, 0x1

    .line 106
    .local v10, "processFurther":Z
    :try_start_2c
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->mWapPushManager:Lcom/android/internal/telephony/IWapPushManager;

    move-object v11, v0

    .line 108
    .local v11, "wapPushMan":Lcom/android/internal/telephony/IWapPushManager;
    if-nez v11, :cond_3e

    .line 109
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->ENG:Z

    if-eqz v0, :cond_d8

    const-string v0, "Mtk_WAP_PUSH"

    const-string v12, "wap push manager not found!"

    invoke-static {v0, v12}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_d8

    .line 111
    :cond_3e
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->ENG:Z

    if-eqz v0, :cond_49

    const-string v0, "Mtk_WAP_PUSH"

    const-string v12, "addPowerSaveTempWhitelistAppForMms - start"

    invoke-static {v0, v12}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    :cond_49
    monitor-enter p0
    :try_end_4a
    .catch Landroid/os/RemoteException; {:try_start_2c .. :try_end_4a} :catch_df

    .line 113
    :try_start_4a
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->mPowerWhitelistManager:Landroid/os/PowerWhitelistManager;

    iget-object v12, v1, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->mWapPushManagerPackage:Ljava/lang/String;

    const-string v13, "mms-mgr"

    invoke-virtual {v0, v12, v9, v7, v13}, Landroid/os/PowerWhitelistManager;->whitelistAppTemporarilyForEvent(Ljava/lang/String;IILjava/lang/String;)J

    .line 116
    monitor-exit p0
    :try_end_54
    .catchall {:try_start_4a .. :try_end_54} :catchall_dc

    .line 117
    :try_start_54
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->ENG:Z

    if-eqz v0, :cond_5f

    const-string v0, "Mtk_WAP_PUSH"

    const-string v12, "addPowerSaveTempWhitelistAppForMms - end"

    invoke-static {v0, v12}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    :cond_5f
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 120
    .local v0, "intent":Landroid/content/Intent;
    const-string v12, "transactionId"

    iget v13, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->transactionId:I

    invoke-virtual {v0, v12, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 121
    const-string v12, "pduType"

    iget v13, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->pduType:I

    invoke-virtual {v0, v12, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 122
    const-string v12, "header"

    iget-object v13, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->header:[B

    invoke-virtual {v0, v12, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 123
    const-string v12, "data"

    iget-object v13, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->intentData:[B

    invoke-virtual {v0, v12, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 124
    const-string v12, "contentTypeParameters"

    iget-object v13, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->contentTypeParameters:Ljava/util/HashMap;

    invoke-virtual {v0, v12, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 125
    iget v12, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->phoneId:I

    invoke-static {v0, v12}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 126
    invoke-static/range {p4 .. p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_97

    .line 127
    const-string v12, "address"

    invoke-virtual {v0, v12, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 130
    :cond_97
    invoke-static/range {p5 .. p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_a9

    .line 131
    const-string v12, "Mtk_WAP_PUSH"

    const-string v13, "put sc addr info into intent 1"

    invoke-static {v12, v13}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    const-string v12, "service_center"

    invoke-virtual {v0, v12, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 136
    :cond_a9
    iget-object v12, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->wapAppId:Ljava/lang/String;

    iget-object v13, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->contentType:Ljava/lang/String;

    invoke-interface {v11, v12, v13, v0}, Lcom/android/internal/telephony/IWapPushManager;->processMessage(Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)I

    move-result v12

    .line 138
    .local v12, "procRet":I
    sget-boolean v13, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->ENG:Z

    if-eqz v13, :cond_cd

    const-string v13, "Mtk_WAP_PUSH"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "procRet:"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v13, v7}, Landroid/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_cd
    .catch Landroid/os/RemoteException; {:try_start_54 .. :try_end_cd} :catch_df

    .line 139
    :cond_cd
    and-int/lit8 v7, v12, 0x1

    if-lez v7, :cond_d8

    const v7, 0x8000

    and-int/2addr v7, v12

    if-nez v7, :cond_d8

    .line 141
    const/4 v10, 0x0

    .line 144
    .end local v0    # "intent":Landroid/content/Intent;
    .end local v12    # "procRet":I
    :cond_d8
    :goto_d8
    if-nez v10, :cond_db

    .line 145
    return v8

    .line 149
    .end local v10    # "processFurther":Z
    .end local v11    # "wapPushMan":Lcom/android/internal/telephony/IWapPushManager;
    :cond_db
    goto :goto_eb

    .line 116
    .restart local v10    # "processFurther":Z
    .restart local v11    # "wapPushMan":Lcom/android/internal/telephony/IWapPushManager;
    :catchall_dc
    move-exception v0

    :try_start_dd
    monitor-exit p0
    :try_end_de
    .catchall {:try_start_dd .. :try_end_de} :catchall_dc

    .end local v14    # "result":Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;
    .end local p0    # "this":Lcom/mediatek/internal/telephony/MtkWapPushOverSms;
    .end local p1    # "pdu":[B
    .end local p2    # "receiver":Lcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;
    .end local p3    # "handler":Lcom/android/internal/telephony/InboundSmsHandler;
    .end local p4    # "address":Ljava/lang/String;
    .end local p5    # "scAddr":Ljava/lang/String;
    .end local p6    # "subId":I
    .end local p7    # "messageId":J
    :try_start_de
    throw v0
    :try_end_df
    .catch Landroid/os/RemoteException; {:try_start_de .. :try_end_df} :catch_df

    .line 147
    .end local v10    # "processFurther":Z
    .end local v11    # "wapPushMan":Lcom/android/internal/telephony/IWapPushManager;
    .restart local v14    # "result":Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/MtkWapPushOverSms;
    .restart local p1    # "pdu":[B
    .restart local p2    # "receiver":Lcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;
    .restart local p3    # "handler":Lcom/android/internal/telephony/InboundSmsHandler;
    .restart local p4    # "address":Ljava/lang/String;
    .restart local p5    # "scAddr":Ljava/lang/String;
    .restart local p6    # "subId":I
    .restart local p7    # "messageId":J
    :catch_df
    move-exception v0

    .line 148
    .local v0, "e":Landroid/os/RemoteException;
    sget-boolean v7, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->ENG:Z

    if-eqz v7, :cond_eb

    const-string v7, "Mtk_WAP_PUSH"

    const-string v9, "remote func failed..."

    invoke-static {v7, v9}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_eb
    :goto_eb
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->ENG:Z

    if-eqz v0, :cond_f6

    const-string v0, "Mtk_WAP_PUSH"

    const-string v7, "fall back to existing handler"

    invoke-static {v0, v7}, Landroid/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    :cond_f6
    iget-object v0, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->mimeType:Ljava/lang/String;

    if-nez v0, :cond_107

    .line 154
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->ENG:Z

    if-eqz v0, :cond_105

    const-string v0, "Mtk_WAP_PUSH"

    const-string v7, "Header Content-Type error."

    invoke-static {v0, v7}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    :cond_105
    const/4 v7, 0x2

    return v7

    .line 158
    :cond_107
    new-instance v0, Landroid/content/Intent;

    const-string v7, "android.provider.Telephony.WAP_PUSH_DELIVER"

    invoke-direct {v0, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 159
    .local v0, "intent":Landroid/content/Intent;
    iget-object v7, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->mimeType:Ljava/lang/String;

    invoke-virtual {v0, v7}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 160
    const-string v7, "transactionId"

    iget v9, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->transactionId:I

    invoke-virtual {v0, v7, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 161
    const-string v7, "pduType"

    iget v9, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->pduType:I

    invoke-virtual {v0, v7, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 162
    const-string v7, "header"

    iget-object v9, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->header:[B

    invoke-virtual {v0, v7, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 163
    const-string v7, "data"

    iget-object v9, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->intentData:[B

    invoke-virtual {v0, v7, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 164
    const-string v7, "contentTypeParameters"

    iget-object v9, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->contentTypeParameters:Ljava/util/HashMap;

    invoke-virtual {v0, v7, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 165
    iget v7, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->phoneId:I

    invoke-static {v0, v7}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 166
    invoke-static/range {p4 .. p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_146

    .line 167
    const-string v7, "address"

    invoke-virtual {v0, v7, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 170
    :cond_146
    invoke-static/range {p5 .. p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_158

    .line 171
    const-string v7, "Mtk_WAP_PUSH"

    const-string v9, "put sc addr info into intent 2"

    invoke-static {v7, v9}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    const-string v7, "service_center"

    invoke-virtual {v0, v7, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 176
    :cond_158
    const-wide/16 v9, 0x0

    cmp-long v7, v4, v9

    if-eqz v7, :cond_163

    .line 177
    const-string v7, "messageId"

    invoke-virtual {v0, v7, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 182
    :cond_163
    iget-object v7, v1, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->mContext:Landroid/content/Context;

    move/from16 v13, p6

    invoke-static {v7, v13}, Lcom/android/internal/telephony/util/TelephonyUtils;->getSubscriptionUserHandle(Landroid/content/Context;I)Landroid/os/UserHandle;

    move-result-object v12

    .line 183
    .local v12, "userHandle":Landroid/os/UserHandle;
    iget-object v7, v1, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->mContext:Landroid/content/Context;

    invoke-static {v7, v8, v12}, Lcom/android/internal/telephony/SmsApplication;->getDefaultMmsApplicationAsUser(Landroid/content/Context;ZLandroid/os/UserHandle;)Landroid/content/ComponentName;

    move-result-object v11

    .line 185
    .local v11, "componentName":Landroid/content/ComponentName;
    const/4 v7, 0x0

    .line 186
    .local v7, "options":Landroid/os/Bundle;
    if-eqz v11, :cond_1cb

    .line 188
    invoke-virtual {v0, v11}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 189
    sget-boolean v8, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->ENG:Z

    if-eqz v8, :cond_1a5

    const-string v8, "Mtk_WAP_PUSH"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Delivering MMS to: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v11}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 190
    invoke-virtual {v11}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 189
    invoke-static {v8, v9}, Landroid/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    :cond_1a5
    iget-object v8, v1, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->mPowerWhitelistManager:Landroid/os/PowerWhitelistManager;

    .line 192
    invoke-virtual {v11}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "mms-app"

    .line 191
    const/16 v2, 0x13b

    const/4 v3, 0x2

    invoke-virtual {v8, v9, v3, v2, v10}, Landroid/os/PowerWhitelistManager;->whitelistAppTemporarilyForEvent(Ljava/lang/String;IILjava/lang/String;)J

    move-result-wide v2

    .line 194
    .local v2, "duration":J
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v8

    .line 195
    .local v8, "bopts":Landroid/app/BroadcastOptions;
    const/16 v21, 0x13b

    const-string v22, ""

    const/16 v20, 0x0

    move-object/from16 v17, v8

    move-wide/from16 v18, v2

    invoke-virtual/range {v17 .. v22}, Landroid/app/BroadcastOptions;->setTemporaryAppAllowlist(JIILjava/lang/String;)V

    .line 199
    invoke-virtual {v8}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v7

    move-object v2, v7

    goto :goto_1cc

    .line 186
    .end local v2    # "duration":J
    .end local v8    # "bopts":Landroid/app/BroadcastOptions;
    :cond_1cb
    move-object v2, v7

    .line 202
    .end local v7    # "options":Landroid/os/Bundle;
    .local v2, "options":Landroid/os/Bundle;
    :goto_1cc
    iget-object v3, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->mimeType:Ljava/lang/String;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->getPermissionForType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-object v3, v14, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->mimeType:Ljava/lang/String;

    .line 203
    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;->getAppOpsStringPermissionForIntent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    sget-object v3, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    .line 202
    move-object/from16 v7, p3

    move-object v8, v0

    move-object/from16 v17, v11

    .end local v11    # "componentName":Landroid/content/ComponentName;
    .local v17, "componentName":Landroid/content/ComponentName;
    move-object v11, v2

    move-object/from16 v18, v12

    .end local v12    # "userHandle":Landroid/os/UserHandle;
    .local v18, "userHandle":Landroid/os/UserHandle;
    move-object/from16 v12, p2

    const/16 v16, -0x1

    move-object v13, v3

    move-object v3, v14

    .end local v14    # "result":Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;
    .local v3, "result":Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;
    move/from16 v14, p6

    invoke-virtual/range {v7 .. v14}, Lcom/android/internal/telephony/InboundSmsHandler;->dispatchIntent(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Lcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;Landroid/os/UserHandle;I)V

    .line 205
    return v16
.end method
