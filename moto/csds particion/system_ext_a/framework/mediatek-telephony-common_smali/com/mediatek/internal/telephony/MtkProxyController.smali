.class public Lcom/mediatek/internal/telephony/MtkProxyController;
.super Lcom/android/internal/telephony/ProxyController;
.source "MtkProxyController.java"


# static fields
.field private static final blacklist EVENT_ON_REQUEST:I = 0x6


# instance fields
.field private blacklist mCi:[Lcom/android/internal/telephony/CommandsInterface;

.field blacklist mCurrRafs:[Landroid/telephony/RadioAccessFamily;

.field private blacklist mDeviceRegisterController:Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;

.field private blacklist mMtkHandler:Landroid/os/Handler;

.field private blacklist mMtkUiccPhoneBookController:Lcom/mediatek/internal/telephony/phb/MtkUiccPhoneBookController;

.field private blacklist mMtkUiccSmsController:Lcom/mediatek/internal/telephony/MtkUiccSmsController;

.field blacklist mNextRafs:[Landroid/telephony/RadioAccessFamily;


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "flags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 90
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/ProxyController;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 72
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mNextRafs:[Landroid/telephony/RadioAccessFamily;

    .line 73
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mCurrRafs:[Landroid/telephony/RadioAccessFamily;

    .line 141
    new-instance v0, Lcom/mediatek/internal/telephony/MtkProxyController$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/MtkProxyController$1;-><init>(Lcom/mediatek/internal/telephony/MtkProxyController;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mMtkHandler:Landroid/os/Handler;

    .line 91
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getCommandsInterfaces()[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    .line 93
    const-string v0, "Constructor - Enter"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 96
    new-instance v0, Lcom/mediatek/internal/telephony/phb/MtkUiccPhoneBookController;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/phb/MtkUiccPhoneBookController;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mMtkUiccPhoneBookController:Lcom/mediatek/internal/telephony/phb/MtkUiccPhoneBookController;

    .line 98
    new-instance v0, Lcom/mediatek/internal/telephony/MtkUiccSmsController;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mMtkUiccSmsController:Lcom/mediatek/internal/telephony/MtkUiccSmsController;

    .line 99
    const-string v0, "Constructor - Exit"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 102
    new-instance v0, Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mMtkUiccSmsController:Lcom/mediatek/internal/telephony/MtkUiccSmsController;

    invoke-direct {v0, v1, v2}, Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;-><init>(Landroid/content/Context;Lcom/mediatek/internal/telephony/MtkUiccSmsController;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mDeviceRegisterController:Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;

    .line 104
    return-void
.end method

.method private blacklist resetSimSwitchState()V
    .registers 3

    .line 352
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkProxyController;->isCapabilitySwitching()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 353
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 355
    :cond_c
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkProxyController;->clearTransaction()V

    .line 356
    return-void
.end method

.method private blacklist sendCapabilityFailBroadcast()V
    .registers 4

    .line 395
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_12

    .line 396
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.ACTION_SET_RADIO_CAPABILITY_FAILED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 397
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 399
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_12
    return-void
.end method


# virtual methods
.method protected blacklist completeRadioCapabilityTransaction()V
    .registers 6

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onFinishRadioCapabilityResponse: success="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mTransactionFailed:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 305
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mTransactionFailed:Z

    if-nez v0, :cond_74

    .line 306
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 307
    .local v0, "phoneRAFList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/telephony/RadioAccessFamily;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_24
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mPhones:[Lcom/android/internal/telephony/Phone;

    array-length v2, v2

    if-ge v1, v2, :cond_5c

    .line 308
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getRadioAccessFamily()I

    move-result v2

    .line 309
    .local v2, "raf":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "radioAccessFamily["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "]="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 310
    new-instance v3, Landroid/telephony/RadioAccessFamily;

    invoke-direct {v3, v1, v2}, Landroid/telephony/RadioAccessFamily;-><init>(II)V

    .line 311
    .local v3, "phoneRC":Landroid/telephony/RadioAccessFamily;
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 307
    .end local v2    # "raf":I
    .end local v3    # "phoneRC":Landroid/telephony/RadioAccessFamily;
    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    .line 313
    .end local v1    # "i":I
    :cond_5c
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.ACTION_SET_RADIO_CAPABILITY_DONE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 314
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "rafs"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 318
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mUniqueIdGenerator:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v2

    iput v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioCapabilitySessionId:I

    .line 321
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkProxyController;->resetSimSwitchState()V

    .line 322
    .end local v0    # "phoneRAFList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/telephony/RadioAccessFamily;>;"
    goto :goto_82

    .line 323
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_74
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.ACTION_SET_RADIO_CAPABILITY_FAILED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    .line 326
    .restart local v1    # "intent":Landroid/content/Intent;
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mTransactionFailed:Z

    .line 329
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkProxyController;->resetSimSwitchState()V

    .line 333
    :goto_82
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const-string v3, "android.permission.READ_PHONE_STATE"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 336
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mNextRafs:[Landroid/telephony/RadioAccessFamily;

    if-eqz v0, :cond_a8

    .line 337
    const-string v0, "has next request, trigger it"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 339
    :try_start_94
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mNextRafs:[Landroid/telephony/RadioAccessFamily;

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkProxyController;->setRadioCapability([Landroid/telephony/RadioAccessFamily;)Z

    move-result v0

    if-nez v0, :cond_a0

    .line 340
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkProxyController;->sendCapabilityFailBroadcast()V

    goto :goto_a3

    .line 342
    :cond_a0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mNextRafs:[Landroid/telephony/RadioAccessFamily;
    :try_end_a3
    .catch Ljava/lang/RuntimeException; {:try_start_94 .. :try_end_a3} :catch_a4

    .line 346
    :goto_a3
    goto :goto_a8

    .line 344
    :catch_a4
    move-exception v0

    .line 345
    .local v0, "e":Ljava/lang/RuntimeException;
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkProxyController;->sendCapabilityFailBroadcast()V

    .line 348
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :cond_a8
    :goto_a8
    return-void
.end method

.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 368
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/internal/telephony/data/PhoneSwitcher;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_5} :catch_6

    .line 371
    goto :goto_a

    .line 369
    :catch_6
    move-exception v0

    .line 370
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 372
    .end local v0    # "e":Ljava/lang/NullPointerException;
    :goto_a
    return-void
.end method

.method public blacklist getDeviceRegisterController()Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;
    .registers 2

    .line 108
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mDeviceRegisterController:Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;

    return-object v0
.end method

.method public blacklist isCapabilitySwitching()Z
    .registers 5

    .line 380
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mSetRadioAccessFamilyStatus:[I

    monitor-enter v0

    .line 381
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_4
    :try_start_4
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mPhones:[Lcom/android/internal/telephony/Phone;

    array-length v2, v2

    if-ge v1, v2, :cond_49

    .line 382
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mSetRadioAccessFamilyStatus:[I

    aget v2, v2, v1

    const/4 v3, 0x2

    if-eq v2, v3, :cond_22

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mSetRadioAccessFamilyStatus:[I

    aget v2, v2, v1

    const/4 v3, 0x3

    if-eq v2, v3, :cond_22

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mSetRadioAccessFamilyStatus:[I

    aget v2, v2, v1

    const/4 v3, 0x4

    if-ne v2, v3, :cond_1f

    goto :goto_22

    .line 381
    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 385
    :cond_22
    :goto_22
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isCapabilitySwitching: Phone["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] status is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mSetRadioAccessFamilyStatus:[I

    aget v3, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 387
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 390
    .end local v1    # "i":I
    :cond_49
    monitor-exit v0

    .line 391
    const/4 v0, 0x0

    return v0

    .line 390
    :catchall_4c
    move-exception v1

    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_4 .. :try_end_4e} :catchall_4c

    throw v1
.end method

.method protected blacklist mtkLogd(Ljava/lang/String;)V
    .registers 3
    .param p1, "string"    # Ljava/lang/String;

    .line 359
    const-string v0, "MtkProxyController"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    return-void
.end method

.method protected blacklist mtkLoge(Ljava/lang/String;)V
    .registers 3
    .param p1, "string"    # Ljava/lang/String;

    .line 363
    const-string v0, "MtkProxyController"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    return-void
.end method

.method protected blacklist onApplyRadioCapabilityErrorHandler(Landroid/os/Message;)V
    .registers 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 234
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mUniqueIdGenerator:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioCapabilitySessionId:I

    .line 235
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkProxyController;->sendCapabilityFailBroadcast()V

    .line 236
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkProxyController;->resetSimSwitchState()V

    .line 237
    return-void
.end method

.method protected blacklist onFinishRadioCapabilityResponse(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 270
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/RadioCapability;

    .line 271
    .local v0, "rc":Lcom/android/internal/telephony/RadioCapability;
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/android/internal/telephony/RadioCapability;->getSession()I

    move-result v1

    iget v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioCapabilitySessionId:I

    if-eq v1, v2, :cond_63

    .line 274
    :cond_12
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    iget-object v1, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_63

    .line 275
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mSetRadioAccessFamilyStatus:[I

    monitor-enter v1

    .line 276
    :try_start_1d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onFinishRadioCapabilityResponse C2K mRadioAccessFamilyStatusCounter="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioAccessFamilyStatusCounter:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 278
    iget v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioAccessFamilyStatusCounter:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioAccessFamilyStatusCounter:I

    .line 279
    iget v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioAccessFamilyStatusCounter:I

    if-nez v2, :cond_42

    .line 280
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkProxyController;->completeRadioCapabilityTransaction()V

    .line 282
    :cond_42
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onFinishRadioCapabilityResponse: exception="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/AsyncResult;

    iget-object v3, v3, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLoge(Ljava/lang/String;)V

    .line 284
    monitor-exit v1

    .line 285
    return-void

    .line 284
    :catchall_60
    move-exception v2

    monitor-exit v1
    :try_end_62
    .catchall {:try_start_1d .. :try_end_62} :catchall_60

    throw v2

    .line 289
    :cond_63
    invoke-super {p0, p1}, Lcom/android/internal/telephony/ProxyController;->onFinishRadioCapabilityResponse(Landroid/os/Message;)V

    .line 290
    return-void
.end method

.method protected blacklist onNotificationRadioCapabilityChanged(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 246
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    iget-object v0, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/RadioCapability;

    .line 247
    .local v0, "rc":Lcom/android/internal/telephony/RadioCapability;
    if-nez v0, :cond_10

    .line 248
    const-string v1, "onNotificationRadioCapabilityChanged: rc == null"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkProxyController;->logd(Ljava/lang/String;)V

    .line 249
    return-void

    .line 251
    :cond_10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onNotificationRadioCapabilityChanged: rc="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkProxyController;->logd(Ljava/lang/String;)V

    .line 253
    invoke-virtual {v0}, Lcom/android/internal/telephony/RadioCapability;->getPhoneId()I

    move-result v1

    .line 254
    .local v1, "id":I
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/AsyncResult;

    iget-object v2, v2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_4e

    .line 255
    invoke-virtual {v0}, Lcom/android/internal/telephony/RadioCapability;->getStatus()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_41

    .line 256
    invoke-virtual {v0}, Lcom/android/internal/telephony/RadioCapability;->getSession()I

    move-result v2

    iget v3, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioCapabilitySessionId:I

    if-eq v2, v3, :cond_4e

    .line 257
    :cond_41
    const-string v2, "onNotificationRadioCapabilityChanged: update phone capability"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkProxyController;->logd(Ljava/lang/String;)V

    .line 258
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v2, v2, v1

    const/4 v3, 0x1

    invoke-virtual {v2, v0, v3}, Lcom/android/internal/telephony/Phone;->radioCapabilityUpdated(Lcom/android/internal/telephony/RadioCapability;Z)V

    .line 261
    :cond_4e
    invoke-super {p0, p1}, Lcom/android/internal/telephony/ProxyController;->onNotificationRadioCapabilityChanged(Landroid/os/Message;)V

    .line 262
    return-void
.end method

.method public blacklist onSetRadioCapabilityRequest([Landroid/telephony/RadioAccessFamily;)Z
    .registers 3
    .param p1, "rafs"    # [Landroid/telephony/RadioAccessFamily;

    .line 134
    invoke-super {p0, p1}, Lcom/android/internal/telephony/ProxyController;->setRadioCapability([Landroid/telephony/RadioAccessFamily;)Z

    move-result v0

    .line 135
    .local v0, "ret":Z
    if-nez v0, :cond_8

    .line 136
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mNextRafs:[Landroid/telephony/RadioAccessFamily;

    .line 138
    :cond_8
    return v0
.end method

.method protected blacklist onStartRadioCapabilityResponse(Landroid/os/Message;)V
    .registers 15
    .param p1, "msg"    # Landroid/os/Message;

    .line 162
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mSetRadioAccessFamilyStatus:[I

    monitor-enter v0

    .line 163
    :try_start_3
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 164
    .local v1, "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_33

    .line 166
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onStartRadioCapabilityResponse got exception="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 167
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mUniqueIdGenerator:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v2

    iput v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioCapabilitySessionId:I

    .line 168
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkProxyController;->sendCapabilityFailBroadcast()V

    .line 169
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkProxyController;->resetSimSwitchState()V

    .line 170
    monitor-exit v0

    return-void

    .line 172
    :cond_33
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/AsyncResult;

    iget-object v2, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/android/internal/telephony/RadioCapability;

    .line 173
    .local v2, "rc":Lcom/android/internal/telephony/RadioCapability;
    if-eqz v2, :cond_123

    invoke-virtual {v2}, Lcom/android/internal/telephony/RadioCapability;->getSession()I

    move-result v3

    iget v4, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioCapabilitySessionId:I

    if-eq v3, v4, :cond_47

    goto/16 :goto_123

    .line 178
    :cond_47
    iget v3, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioAccessFamilyStatusCounter:I

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    iput v3, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioAccessFamilyStatusCounter:I

    .line 179
    invoke-virtual {v2}, Lcom/android/internal/telephony/RadioCapability;->getPhoneId()I

    move-result v3

    .line 180
    .local v3, "id":I
    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Landroid/os/AsyncResult;

    iget-object v5, v5, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v5, :cond_97

    .line 181
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onStartRadioCapabilityResponse: Error response session="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 182
    invoke-virtual {v2}, Lcom/android/internal/telephony/RadioCapability;->getSession()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 181
    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 183
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onStartRadioCapabilityResponse: phoneId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " status=FAIL"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 184
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mSetRadioAccessFamilyStatus:[I

    const/4 v6, 0x5

    aput v6, v5, v3

    .line 185
    iput-boolean v4, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mTransactionFailed:Z

    goto :goto_b8

    .line 187
    :cond_97
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onStartRadioCapabilityResponse: phoneId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " status=STARTED"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 188
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mSetRadioAccessFamilyStatus:[I

    const/4 v6, 0x2

    aput v6, v5, v3

    .line 191
    :goto_b8
    iget v5, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioAccessFamilyStatusCounter:I

    if-nez v5, :cond_121

    .line 204
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onStartRadioCapabilityResponse: success="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v6, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mTransactionFailed:Z

    if-nez v6, :cond_cc

    goto :goto_cd

    :cond_cc
    const/4 v4, 0x0

    :goto_cd
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 205
    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mTransactionFailed:Z

    if-eqz v4, :cond_e2

    .line 208
    iget v4, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioCapabilitySessionId:I

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkProxyController;->issueFinish(I)V

    goto :goto_121

    .line 211
    :cond_e2
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkProxyController;->resetRadioAccessFamilyStatusCounter()V

    .line 212
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_e6
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mPhones:[Lcom/android/internal/telephony/Phone;

    array-length v5, v5

    if-ge v4, v5, :cond_121

    .line 213
    iget v7, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioCapabilitySessionId:I

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mNewRadioAccessFamily:[I

    aget v9, v5, v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mNewLogicalModemIds:[Ljava/lang/String;

    aget-object v10, v5, v4

    const/4 v11, 0x0

    const/4 v12, 0x3

    const/4 v8, 0x2

    move-object v5, p0

    move v6, v4

    invoke-virtual/range {v5 .. v12}, Lcom/mediatek/internal/telephony/MtkProxyController;->sendRadioCapabilityRequest(IIIILjava/lang/String;II)V

    .line 222
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onStartRadioCapabilityResponse: phoneId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " status=APPLYING"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 224
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mSetRadioAccessFamilyStatus:[I

    const/4 v6, 0x3

    aput v6, v5, v4

    .line 212
    add-int/lit8 v4, v4, 0x1

    goto :goto_e6

    .line 228
    .end local v1    # "ar":Landroid/os/AsyncResult;
    .end local v2    # "rc":Lcom/android/internal/telephony/RadioCapability;
    .end local v3    # "id":I
    .end local v4    # "i":I
    :cond_121
    :goto_121
    monitor-exit v0

    .line 229
    return-void

    .line 174
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    .restart local v2    # "rc":Lcom/android/internal/telephony/RadioCapability;
    :cond_123
    :goto_123
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onStartRadioCapabilityResponse: Ignore session="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioCapabilitySessionId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " rc="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 176
    monitor-exit v0

    return-void

    .line 228
    .end local v1    # "ar":Landroid/os/AsyncResult;
    .end local v2    # "rc":Lcom/android/internal/telephony/RadioCapability;
    :catchall_147
    move-exception v1

    monitor-exit v0
    :try_end_149
    .catchall {:try_start_3 .. :try_end_149} :catchall_147

    throw v1
.end method

.method protected blacklist onTimeoutRadioCapability(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 295
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mHandler:Landroid/os/Handler;

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mRadioCapabilitySessionId:I

    const/4 v2, 0x0

    const/4 v3, 0x5

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 296
    .local v0, "tmsg":Landroid/os/Message;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mHandler:Landroid/os/Handler;

    const-wide/32 v2, 0xafc8

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 297
    return-void
.end method

.method public blacklist setRadioCapability([Landroid/telephony/RadioAccessFamily;)Z
    .registers 5
    .param p1, "rafs"    # [Landroid/telephony/RadioAccessFamily;

    .line 122
    const-string v0, "ro.vendor.mtk_disable_cap_switch"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_13

    .line 123
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkProxyController;->completeRadioCapabilityTransaction()V

    .line 124
    const-string v0, "skip switching because mtk_disable_cap_switch is true"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    goto :goto_21

    .line 126
    :cond_13
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mMtkHandler:Landroid/os/Handler;

    const/4 v2, 0x6

    invoke-virtual {v0, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 127
    .local v0, "tmsg":Landroid/os/Message;
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mCurrRafs:[Landroid/telephony/RadioAccessFamily;

    .line 128
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkProxyController;->mMtkHandler:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 130
    .end local v0    # "tmsg":Landroid/os/Message;
    :goto_21
    return v1
.end method
