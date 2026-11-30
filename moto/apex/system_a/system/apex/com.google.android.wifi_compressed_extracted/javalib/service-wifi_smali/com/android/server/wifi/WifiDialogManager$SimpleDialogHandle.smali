.class Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;
.super Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;
.source "WifiDialogManager.java"


# instance fields
.field private final mCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

.field private final mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

.field private final mTitle:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiDialogManager;Landroid/content/Intent;Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)V
    .registers 6

    const/4 v0, 0x0

    .line 564
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;-><init>(Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDialogManager-IA;)V

    if-eqz p2, :cond_12

    .line 566
    const-string p1, "android.net.wifi.extra.DIALOG_TITLE"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mTitle:Ljava/lang/String;

    .line 567
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->setIntent(Landroid/content/Intent;)V

    goto :goto_16

    .line 569
    :cond_12
    const-string p1, "<null_intent>"

    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mTitle:Ljava/lang/String;

    :goto_16
    const/4 p1, 0x0

    .line 571
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->setDisplayId(I)V

    .line 572
    iput-object p3, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

    .line 573
    iput-object p4, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-void
.end method


# virtual methods
.method notifyOnCancelled()V
    .registers 5

    .line 601
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    if-eqz v0, :cond_26

    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

    if-eqz v1, :cond_26

    .line 602
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda7;

    invoke-direct {v2, v1}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mTitle:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "#onCancelled"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    .line 605
    :cond_26
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->unregisterDialog()V

    return-void
.end method

.method notifyOnNegativeButtonClicked()V
    .registers 5

    .line 585
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    if-eqz v0, :cond_26

    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

    if-eqz v1, :cond_26

    .line 586
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda6;

    invoke-direct {v2, v1}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mTitle:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "#onNegativeButtonClicked"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    .line 589
    :cond_26
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->unregisterDialog()V

    return-void
.end method

.method notifyOnNeutralButtonClicked()V
    .registers 5

    .line 593
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    if-eqz v0, :cond_26

    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

    if-eqz v1, :cond_26

    .line 594
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda8;

    invoke-direct {v2, v1}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mTitle:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "#onNeutralButtonClicked"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    .line 597
    :cond_26
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->unregisterDialog()V

    return-void
.end method

.method notifyOnPositiveButtonClicked()V
    .registers 5

    .line 577
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    if-eqz v0, :cond_26

    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

    if-eqz v1, :cond_26

    .line 578
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda9;

    invoke-direct {v2, v1}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;->mTitle:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "#onPositiveButtonClicked"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    .line 581
    :cond_26
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->unregisterDialog()V

    return-void
.end method
