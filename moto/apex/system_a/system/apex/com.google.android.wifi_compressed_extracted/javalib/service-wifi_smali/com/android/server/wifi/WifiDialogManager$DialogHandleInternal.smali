.class abstract Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;
.super Ljava/lang/Object;
.source "WifiDialogManager.java"


# instance fields
.field private mDialogId:I

.field private mDisplayId:I

.field private mIntent:Landroid/content/Intent;

.field final synthetic this$0:Lcom/android/server/wifi/WifiDialogManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiDialogManager;)V
    .registers 2

    .line 278
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 279
    iput p1, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    const/4 p1, 0x0

    .line 281
    iput p1, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDisplayId:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDialogManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;-><init>(Lcom/android/server/wifi/WifiDialogManager;)V

    return-void
.end method


# virtual methods
.method dismissDialog()V
    .registers 5

    .line 331
    iget v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    return-void

    .line 335
    :cond_6
    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v1, v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$mgetDismissIntent(Lcom/android/server/wifi/WifiDialogManager;I)Landroid/content/Intent;

    move-result-object v0

    .line 336
    const-string v1, "WifiDialogManager"

    if-nez v0, :cond_24

    .line 337
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Could not create intent for dismissing dialog with id: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 341
    :cond_24
    iget-object v2, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v2}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiDialogManager;)Landroid/net/wifi/WifiContext;

    move-result-object v2

    sget-object v3, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v2, v0, v3}, Landroid/net/wifi/WifiContext;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 342
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiDialogManager;)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 343
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Dismissing dialog with id="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    :cond_4a
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->unregisterDialog()V

    return-void
.end method

.method launchDialog()V
    .registers 6

    .line 295
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mIntent:Landroid/content/Intent;

    const-string v1, "WifiDialogManager"

    if-nez v0, :cond_c

    .line 296
    const-string p0, "Cannot launch dialog with null Intent!"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 299
    :cond_c
    iget v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_13

    goto/16 :goto_96

    .line 303
    :cond_13
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->registerDialog()V

    .line 304
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mIntent:Landroid/content/Intent;

    const-string v2, "android.net.wifi.extra.DIALOG_ID"

    iget v3, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 307
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiDialogManager;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.net.wifi.extra.CLOSE_SYSTEM_DIALOGS_EXCEPT_WIFI"

    const/4 v4, 0x1

    .line 308
    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v2

    .line 307
    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiContext;->sendBroadcast(Landroid/content/Intent;)V

    .line 309
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_6e

    iget v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDisplayId:I

    if-eqz v0, :cond_6e

    .line 311
    :try_start_40
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiDialogManager;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mIntent:Landroid/content/Intent;

    .line 312
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v3

    iget v4, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDisplayId:I

    invoke-virtual {v3, v4}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v3

    sget-object v4, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    .line 311
    invoke-virtual {v0, v2, v3, v4}, Landroid/net/wifi/WifiContext;->startActivityAsUser(Landroid/content/Intent;Landroid/os/Bundle;Landroid/os/UserHandle;)V
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_5b} :catch_5c

    goto :goto_7b

    :catch_5c
    move-exception v0

    .line 316
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error startActivityAsUser - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    :cond_6e
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiDialogManager;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mIntent:Landroid/content/Intent;

    sget-object v3, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v0, v2, v3}, Landroid/net/wifi/WifiContext;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 322
    :goto_7b
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiDialogManager;)Z

    move-result v0

    if-eqz v0, :cond_96

    .line 323
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Launching dialog with id="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_96
    :goto_96
    return-void
.end method

.method registerDialog()V
    .registers 3

    .line 352
    iget v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_6

    goto :goto_53

    .line 356
    :cond_6
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$mgetNextDialogId(Lcom/android/server/wifi/WifiDialogManager;)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    .line 357
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmActiveDialogIds(Lcom/android/server/wifi/WifiDialogManager;)Ljava/util/Set;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 358
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmActiveDialogHandles(Lcom/android/server/wifi/WifiDialogManager;)Landroid/util/SparseArray;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    invoke-virtual {v0, v1, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 359
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiDialogManager;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 360
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Registered dialog with id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ". Active dialogs ids: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmActiveDialogIds(Lcom/android/server/wifi/WifiDialogManager;)Ljava/util/Set;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiDialogManager"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_53
    :goto_53
    return-void
.end method

.method setDisplayId(I)V
    .registers 2

    .line 288
    iput p1, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDisplayId:I

    return-void
.end method

.method setIntent(Landroid/content/Intent;)V
    .registers 2

    .line 284
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mIntent:Landroid/content/Intent;

    return-void
.end method

.method unregisterDialog()V
    .registers 5

    .line 370
    iget v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_7

    goto/16 :goto_8a

    .line 374
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmActiveDialogIds(Lcom/android/server/wifi/WifiDialogManager;)Ljava/util/Set;

    move-result-object v0

    iget v2, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 375
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmActiveDialogHandles(Lcom/android/server/wifi/WifiDialogManager;)Landroid/util/SparseArray;

    move-result-object v0

    iget v2, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->remove(I)V

    .line 376
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiDialogManager;)Z

    move-result v0

    const-string v2, "WifiDialogManager"

    if-eqz v0, :cond_4c

    .line 377
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Unregistered dialog with id="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ". Active dialogs ids: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v3}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmActiveDialogIds(Lcom/android/server/wifi/WifiDialogManager;)Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    :cond_4c
    iput v1, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->mDialogId:I

    .line 381
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmActiveDialogIds(Lcom/android/server/wifi/WifiDialogManager;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8a

    .line 382
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiDialogManager;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getWifiDialogApkPkgName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_6c

    .line 384
    const-string p0, "Could not get WifiDialog APK package name to force stop!"

    invoke-static {v2, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 387
    :cond_6c
    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiDialogManager;)Z

    move-result v1

    if-eqz v1, :cond_79

    .line 388
    const-string v1, "Force stopping WifiDialog app"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    :cond_79
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiDialogManager;)Landroid/net/wifi/WifiContext;

    move-result-object p0

    const-class v1, Landroid/app/ActivityManager;

    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 391
    invoke-virtual {p0, v0}, Landroid/app/ActivityManager;->forceStopPackage(Ljava/lang/String;)V

    :cond_8a
    :goto_8a
    return-void
.end method
