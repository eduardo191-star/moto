.class Lcom/android/internal/telephony/uicc/UiccProfile$4;
.super Landroid/os/Handler;
.source "UiccProfile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/uicc/UiccProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/uicc/UiccProfile;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/uicc/UiccProfile;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 219
    iput-object p1, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 7

    .line 222
    iget v0, p1, Landroid/os/Message;->what:I

    invoke-static {v0}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$smeventToString(I)Ljava/lang/String;

    move-result-object v0

    .line 225
    iget-object v1, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    iget-boolean v2, v1, Lcom/android/internal/telephony/uicc/UiccProfile;->mDisposed:Z

    const-string v3, "handleMessage: Received "

    if-eqz v2, :cond_3c

    iget v2, p1, Landroid/os/Message;->what:I

    const/16 v4, 0x8

    if-eq v2, v4, :cond_3c

    const/16 v4, 0x9

    if-eq v2, v4, :cond_3c

    const/16 v4, 0xa

    if-eq v2, v4, :cond_3c

    const/16 v4, 0xb

    if-eq v2, v4, :cond_3c

    const/16 v4, 0xc

    if-eq v2, v4, :cond_3c

    .line 230
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " after dispose(); ignoring the message"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/android/internal/telephony/uicc/UiccProfile;->loge(Ljava/lang/String;)V

    return-void

    .line 234
    :cond_3c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " for phoneId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-static {v3}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$fgetmPhoneId(Lcom/android/internal/telephony/uicc/UiccProfile;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$mlogWithLocalLog(Lcom/android/internal/telephony/uicc/UiccProfile;Ljava/lang/String;)V

    .line 235
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v1, :pswitch_data_1ac

    .line 336
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: Unhandled message with number: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/UiccProfile;->loge(Ljava/lang/String;)V

    goto/16 :goto_1ab

    .line 314
    :pswitch_7e
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 315
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v0, :cond_a2

    .line 318
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    const-string v1, "An error occurred during internal PIN verification"

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/uicc/UiccProfile;->loge(Ljava/lang/String;)V

    .line 319
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-static {v0}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$fgetmPinStorage(Lcom/android/internal/telephony/uicc/UiccProfile;)Lcom/android/internal/telephony/uicc/PinStorage;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-static {v1}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$fgetmPhoneId(Lcom/android/internal/telephony/uicc/UiccProfile;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/uicc/PinStorage;->clearPin(I)V

    .line 320
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/UiccProfile;->updateExternalState()V

    goto :goto_a9

    .line 322
    :cond_a2
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    const-string v0, "Internal PIN verification was successful!"

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/uicc/UiccProfile;->log(Ljava/lang/String;)V

    .line 328
    :goto_a9
    iget-object p0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz p0, :cond_ae

    goto :goto_af

    :cond_ae
    move v2, v4

    :goto_af
    const/16 p0, 0x150

    .line 326
    invoke-static {p0, v2, v4}, Lcom/android/internal/telephony/TelephonyStatsLog;->write(III)V

    goto/16 :goto_1ab

    .line 304
    :pswitch_b6
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-nez p1, :cond_c0

    .line 305
    iget-object p1, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-static {p1, v3}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$fputmTestOverrideCarrierPrivilegeRules(Lcom/android/internal/telephony/uicc/UiccProfile;Lcom/android/internal/telephony/uicc/UiccCarrierPrivilegeRules;)V

    goto :goto_cc

    .line 307
    :cond_c0
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    new-instance v1, Lcom/android/internal/telephony/uicc/UiccCarrierPrivilegeRules;

    check-cast p1, Ljava/util/List;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/uicc/UiccCarrierPrivilegeRules;-><init>(Ljava/util/List;)V

    invoke-static {v0, v1}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$fputmTestOverrideCarrierPrivilegeRules(Lcom/android/internal/telephony/uicc/UiccProfile;Lcom/android/internal/telephony/uicc/UiccCarrierPrivilegeRules;)V

    .line 310
    :goto_cc
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/UiccProfile;->refresh()V

    goto/16 :goto_1ab

    .line 279
    :pswitch_d3
    iget-object p1, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-static {p1}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$mhandleCarrierNameOverride(Lcom/android/internal/telephony/uicc/UiccProfile;)V

    .line 280
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-static {p0}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$mhandleSimCountryIsoOverride(Lcom/android/internal/telephony/uicc/UiccProfile;)V

    goto/16 :goto_1ab

    .line 267
    :pswitch_df
    iget-object p1, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-static {p1}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$fgetmPhoneId(Lcom/android/internal/telephony/uicc/UiccProfile;)I

    move-result p1

    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    if-eqz p1, :cond_f4

    .line 269
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getCarrierPrivilegesTracker()Lcom/android/internal/telephony/CarrierPrivilegesTracker;

    move-result-object p1

    if-eqz p1, :cond_f4

    .line 271
    invoke-virtual {p1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->onUiccAccessRulesLoaded()V

    .line 274
    :cond_f4
    iget-object p1, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-static {p1}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$monCarrierPrivilegesLoadedMessage(Lcom/android/internal/telephony/uicc/UiccProfile;)V

    .line 275
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/UiccProfile;->updateExternalState()V

    goto/16 :goto_1ab

    .line 288
    :pswitch_100
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 289
    iget-object v1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_120

    .line 290
    iget-object v1, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleMessage: Error in SIM access with exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$mlogWithLocalLog(Lcom/android/internal/telephony/uicc/UiccProfile;Ljava/lang/String;)V

    .line 293
    :cond_120
    iget-object v1, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    if-eqz v1, :cond_136

    .line 294
    check-cast v1, Landroid/os/Message;

    iget-object p0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v1, p0, v0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 295
    iget-object p0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast p0, Landroid/os/Message;

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    goto/16 :goto_1ab

    .line 297
    :cond_136
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: ar.userObj is null in event:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", failed to post status back to caller"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/UiccProfile;->loge(Ljava/lang/String;)V

    goto :goto_1ab

    .line 255
    :pswitch_152
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    iget v1, v0, Lcom/android/internal/telephony/uicc/UiccProfile;->mCurrentAppType:I

    if-ne v1, v4, :cond_1ab

    iget-object v0, v0, Lcom/android/internal/telephony/uicc/UiccProfile;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    if-eqz v0, :cond_1ab

    .line 256
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 257
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v2, :cond_1ab

    .line 259
    iget-object p1, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    iget-object v0, p1, Lcom/android/internal/telephony/uicc/UiccProfile;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-static {p1}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$fgetmPhoneId(Lcom/android/internal/telephony/uicc/UiccProfile;)I

    move-result p1

    iget-object p0, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    iget-object p0, p0, Lcom/android/internal/telephony/uicc/UiccProfile;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    .line 260
    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/IccRecords;->getServiceProviderName()Ljava/lang/String;

    move-result-object p0

    .line 259
    invoke-virtual {v0, p1, p0}, Landroid/telephony/TelephonyManager;->setSimOperatorNameForPhone(ILjava/lang/String;)V

    goto :goto_1ab

    .line 237
    :pswitch_17e
    iget-object p1, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    iget-object v0, p1, Lcom/android/internal/telephony/uicc/UiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    if-eqz v0, :cond_1a1

    .line 238
    invoke-static {p1}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$fgetmNetworkLockedRegistrants(Lcom/android/internal/telephony/uicc/UiccProfile;)Lcom/android/internal/telephony/RegistrantList;

    move-result-object p1

    new-instance v0, Landroid/os/AsyncResult;

    iget-object v1, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    iget-object v1, v1, Lcom/android/internal/telephony/uicc/UiccProfile;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 239
    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPersoSubState()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, v3, v1, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 238
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    goto :goto_1a6

    .line 241
    :cond_1a1
    const-string v0, "EVENT_NETWORK_LOCKED: mUiccApplication is NULL, mNetworkLockedRegistrants not notified."

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/uicc/UiccProfile;->log(Ljava/lang/String;)V

    .line 251
    :goto_1a6
    :pswitch_1a6
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/UiccProfile$4;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/UiccProfile;->updateExternalState()V

    :cond_1ab
    :goto_1ab
    return-void

    :pswitch_data_1ac
    .packed-switch 0x1
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_17e
        :pswitch_1a6
        :pswitch_152
        :pswitch_100
        :pswitch_100
        :pswitch_100
        :pswitch_100
        :pswitch_100
        :pswitch_df
        :pswitch_d3
        :pswitch_b6
        :pswitch_7e
    .end packed-switch
.end method
