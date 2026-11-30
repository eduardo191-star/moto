.class final Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;
.super Landroid/os/Handler;
.source "PhoneConfigurationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/PhoneConfigurationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ConfigManagerHandler"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;


# direct methods
.method private constructor blacklist <init>(Lcom/android/internal/telephony/PhoneConfigurationManager;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 306
    iput-object p1, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/android/internal/telephony/PhoneConfigurationManager;Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;-><init>(Lcom/android/internal/telephony/PhoneConfigurationManager;)V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 5

    .line 311
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_221

    const/4 v2, 0x5

    if-eq v0, v2, :cond_221

    const/16 v2, 0x64

    if-eq v0, v2, :cond_1f3

    packed-switch v0, :pswitch_data_256

    .line 411
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unknown event: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$smlog(Ljava/lang/String;)V

    goto/16 :goto_255

    .line 373
    :pswitch_27
    const-string v0, "Received EVENT_SLOTS_SUPPORTING_SIMULTANEOUS_CALL_CHANGED/DONE"

    invoke-static {v0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 374
    iget-object v0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->getPhoneCount()I

    move-result v0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_4c

    .line 375
    iget-object p1, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {p1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$fgetmSlotsSupportingSimultaneousCellularCalls(Lcom/android/internal/telephony/PhoneConfigurationManager;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_255

    .line 376
    iget-object p0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {p0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$fgetmSlotsSupportingSimultaneousCellularCalls(Lcom/android/internal/telephony/PhoneConfigurationManager;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    goto/16 :goto_255

    .line 380
    :cond_4c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    if-eqz v0, :cond_dc

    .line 381
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_dc

    .line 382
    iget-object p1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    .line 383
    iget-object v0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {v0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$fgetmSlotsSupportingSimultaneousCellularCalls(Lcom/android/internal/telephony/PhoneConfigurationManager;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6f

    .line 384
    iget-object v0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {v0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$fgetmSlotsSupportingSimultaneousCellularCalls(Lcom/android/internal/telephony/PhoneConfigurationManager;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 386
    :cond_6f
    iget-object v0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->getPhoneCount()I

    move-result v0

    sub-int/2addr v0, v1

    .line 387
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_7a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_bb

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ltz v2, :cond_99

    if-le v2, v0, :cond_8f

    goto :goto_99

    .line 393
    :cond_8f
    iget-object v2, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {v2}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$fgetmSlotsSupportingSimultaneousCellularCalls(Lcom/android/internal/telephony/PhoneConfigurationManager;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_7a

    .line 389
    :cond_99
    :goto_99
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid slot supporting DSDA ="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ". Disabling DSDA."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 390
    iget-object p1, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {p1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$fgetmSlotsSupportingSimultaneousCellularCalls(Lcom/android/internal/telephony/PhoneConfigurationManager;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 396
    :cond_bb
    iget-object p1, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {p1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$fgetmSlotsSupportingSimultaneousCellularCalls(Lcom/android/internal/telephony/PhoneConfigurationManager;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    iget-object v0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->getPhoneCount()I

    move-result v0

    if-le p1, v0, :cond_100

    .line 397
    const-string p1, "Invalid size of DSDA slots. Disabling cellular DSDA."

    invoke-static {p1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 398
    iget-object p1, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {p1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$fgetmSlotsSupportingSimultaneousCellularCalls(Lcom/android/internal/telephony/PhoneConfigurationManager;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    goto :goto_100

    .line 401
    :cond_dc
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " failure. Not getting logical slots that support simultaneous calling."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 403
    iget-object p1, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {p1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$fgetmSlotsSupportingSimultaneousCellularCalls(Lcom/android/internal/telephony/PhoneConfigurationManager;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 405
    :cond_100
    :goto_100
    iget-object p1, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {p1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$fgetmFeatureFlags(Lcom/android/internal/telephony/PhoneConfigurationManager;)Lcom/android/internal/telephony/flags/FeatureFlags;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->simultaneousCallingIndications()Z

    move-result p1

    if-eqz p1, :cond_255

    .line 406
    iget-object p1, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {p1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$mupdateSimultaneousSubIdsFromPhoneIdMappingAndNotify(Lcom/android/internal/telephony/PhoneConfigurationManager;)V

    .line 407
    iget-object p0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {p0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$mnotifySimultaneousCellularCallingSlotsChanged(Lcom/android/internal/telephony/PhoneConfigurationManager;)V

    goto/16 :goto_255

    .line 360
    :pswitch_118
    const-string p1, "enable_virtual_dsda"

    const/4 v0, 0x0

    const-string v1, "telephony"

    invoke-static {v1, p1, v0}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    .line 362
    iget-object v0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {v0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$fgetmVirtualDsdaEnabled(Lcom/android/internal/telephony/PhoneConfigurationManager;)Z

    move-result v0

    if-eq p1, v0, :cond_255

    .line 363
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EVENT_DEVICE_CONFIG_CHANGED: from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {v1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$fgetmVirtualDsdaEnabled(Lcom/android/internal/telephony/PhoneConfigurationManager;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 365
    iget-object v0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {v0, p1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$fputmVirtualDsdaEnabled(Lcom/android/internal/telephony/PhoneConfigurationManager;Z)V

    .line 366
    iget-object p0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    iget-object p0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager;->mListeners:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_158
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_255

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/internal/telephony/PhoneConfigurationManager$Listener;

    .line 367
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneConfigurationManager$Listener;->onDeviceConfigChanged()V

    goto :goto_158

    .line 347
    :pswitch_168
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    if-eqz v0, :cond_19f

    .line 348
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_19f

    .line 349
    iget-object p1, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Landroid/telephony/PhoneCapability;

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->setStaticPhoneCapability(Landroid/telephony/PhoneCapability;)V

    .line 350
    iget-object p1, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {p1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$mnotifyCapabilityChanged(Lcom/android/internal/telephony/PhoneConfigurationManager;)V

    .line 351
    iget-object p1, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    iget-object p1, p1, Lcom/android/internal/telephony/PhoneConfigurationManager;->mListeners:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_188
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_198

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/PhoneConfigurationManager$Listener;

    .line 352
    invoke-interface {v0}, Lcom/android/internal/telephony/PhoneConfigurationManager$Listener;->onPhoneCapabilityChanged()V

    goto :goto_188

    .line 354
    :cond_198
    iget-object p0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {p0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$mmaybeEnableCellularDSDASupport(Lcom/android/internal/telephony/PhoneConfigurationManager;)V

    goto/16 :goto_255

    .line 356
    :cond_19f
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " failure. Not getting phone capability."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$smlog(Ljava/lang/String;)V

    goto/16 :goto_255

    .line 336
    :pswitch_1bc
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    if-eqz v0, :cond_1d7

    .line 337
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_1d7

    .line 338
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 339
    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 341
    iget-object p0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->addToPhoneStatusCache(IZ)V

    goto/16 :goto_255

    .line 343
    :cond_1d7
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " failure. Not updating modem status."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$smlog(Ljava/lang/String;)V

    goto :goto_255

    .line 327
    :cond_1f3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    if-eqz v0, :cond_205

    .line 328
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_205

    .line 329
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 330
    iget-object p0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$monMultiSimConfigChanged(Lcom/android/internal/telephony/PhoneConfigurationManager;I)V

    goto :goto_255

    .line 332
    :cond_205
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " failure. Not switching multi-sim config."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$smlog(Ljava/lang/String;)V

    goto :goto_255

    .line 314
    :cond_221
    const-string v0, "Received EVENT_RADIO_AVAILABLE/EVENT_RADIO_ON"

    invoke-static {v0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 315
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 316
    iget-object v0, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    if-eqz v0, :cond_23a

    instance-of v1, v0, Lcom/android/internal/telephony/Phone;

    if-eqz v1, :cond_23a

    .line 317
    check-cast v0, Lcom/android/internal/telephony/Phone;

    .line 318
    iget-object p1, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-static {p1, v0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$mupdatePhoneStatus(Lcom/android/internal/telephony/PhoneConfigurationManager;Lcom/android/internal/telephony/Phone;)V

    goto :goto_250

    .line 321
    :cond_23a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unable to add phoneStatus to cache. No phone object provided for event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 324
    :goto_250
    iget-object p0, p0, Lcom/android/internal/telephony/PhoneConfigurationManager$ConfigManagerHandler;->this$0:Lcom/android/internal/telephony/PhoneConfigurationManager;

    invoke-virtual {p0}, Lcom/android/internal/telephony/PhoneConfigurationManager;->updateRadioCapability()V

    :cond_255
    :goto_255
    return-void

    :pswitch_data_256
    .packed-switch 0x66
        :pswitch_1bc
        :pswitch_168
        :pswitch_118
        :pswitch_27
        :pswitch_27
    .end packed-switch
.end method
