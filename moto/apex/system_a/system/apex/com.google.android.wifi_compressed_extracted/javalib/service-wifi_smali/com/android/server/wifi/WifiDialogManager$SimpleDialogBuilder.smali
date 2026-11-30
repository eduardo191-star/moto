.class public Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;
.super Ljava/lang/Object;
.source "WifiDialogManager.java"


# instance fields
.field private mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

.field private mListItems:Ljava/util/List;

.field private mMessage:Ljava/lang/String;

.field private mMessageUrl:Ljava/lang/String;

.field private mMessageUrlEnd:I

.field private mMessageUrlStart:I

.field private mNegativeButtonText:Ljava/lang/String;

.field private mNeutralButtonText:Ljava/lang/String;

.field private mPositiveButtonText:Ljava/lang/String;

.field private mSimpleDialogCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

.field private mTitle:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/server/wifi/WifiDialogManager;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiDialogManager;)V
    .registers 2

    .line 399
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/wifi/WifiDialogManager$DialogHandle;
    .registers 13

    .line 500
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    .line 508
    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    if-nez v0, :cond_21

    .line 503
    iget-object v2, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mTitle:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mMessage:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mMessageUrl:Ljava/lang/String;

    iget v5, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mMessageUrlStart:I

    iget v6, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mMessageUrlEnd:I

    iget-object v7, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mPositiveButtonText:Ljava/lang/String;

    iget-object v8, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mNegativeButtonText:Ljava/lang/String;

    iget-object v9, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mNeutralButtonText:Ljava/lang/String;

    iget-object v10, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mSimpleDialogCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

    iget-object v11, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    invoke-virtual/range {v1 .. v11}, Lcom/android/server/wifi/WifiDialogManager;->createLegacySimpleDialogWithUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object p0

    return-object p0

    :cond_21
    const/4 v0, 0x1

    .line 508
    invoke-static {v1, v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$mgetBaseLaunchIntent(Lcom/android/server/wifi/WifiDialogManager;I)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_a5

    .line 510
    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mTitle:Ljava/lang/String;

    if-eqz v1, :cond_31

    const-string v2, "android.net.wifi.extra.DIALOG_TITLE"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 511
    :cond_31
    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mMessage:Ljava/lang/String;

    if-eqz v1, :cond_3a

    const-string v2, "android.net.wifi.extra.DIALOG_MESSAGE"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 512
    :cond_3a
    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mMessageUrl:Ljava/lang/String;

    if-eqz v1, :cond_51

    .line 513
    const-string v2, "android.net.wifi.extra.DIALOG_MESSAGE_URL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 514
    const-string v1, "android.net.wifi.extra.DIALOG_MESSAGE_URL_START"

    iget v2, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mMessageUrlStart:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 515
    const-string v1, "android.net.wifi.extra.DIALOG_MESSAGE_URL_END"

    iget v2, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mMessageUrlEnd:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 517
    :cond_51
    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mListItems:Ljava/util/List;

    if-eqz v1, :cond_8a

    .line 518
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 519
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 520
    iget-object v3, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mListItems:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_65
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_80

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    .line 521
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 522
    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_65

    .line 524
    :cond_80
    const-string v3, "android.net.wifi.extra.EXTRA_DIALOG_LIST_LABELS"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 525
    const-string v1, "android.net.wifi.extra.EXTRA_DIALOG_LIST_CONTENTS"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 528
    :cond_8a
    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mPositiveButtonText:Ljava/lang/String;

    if-eqz v1, :cond_93

    .line 529
    const-string v2, "android.net.wifi.extra.DIALOG_POSITIVE_BUTTON_TEXT"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 532
    :cond_93
    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mNegativeButtonText:Ljava/lang/String;

    if-eqz v1, :cond_9c

    .line 533
    const-string v2, "android.net.wifi.extra.DIALOG_NEGATIVE_BUTTON_TEXT"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 536
    :cond_9c
    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mNeutralButtonText:Ljava/lang/String;

    if-eqz v1, :cond_a5

    .line 537
    const-string v2, "android.net.wifi.extra.DIALOG_NEUTRAL_BUTTON_TEXT"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 541
    :cond_a5
    new-instance v1, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    iget-object v2, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    new-instance v3, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;

    iget-object v4, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mSimpleDialogCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    invoke-direct {v3, v2, v0, v4, p0}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogHandle;-><init>(Lcom/android/server/wifi/WifiDialogManager;Landroid/content/Intent;Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)V

    const/4 p0, 0x0

    invoke-direct {v1, v2, v3, p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;-><init>(Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;Lcom/android/server/wifi/WifiDialogManager-IA;)V

    return-object v1
.end method

.method public setCallback(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;
    .registers 3

    .line 491
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mSimpleDialogCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

    .line 492
    iput-object p2, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-object p0
.end method

.method public setListItems(Ljava/util/List;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;
    .registers 2

    .line 457
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mListItems:Ljava/util/List;

    return-object p0
.end method

.method public setMessage(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;
    .registers 2

    .line 433
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mMessage:Ljava/lang/String;

    return-object p0
.end method

.method public setMessageUrl(Ljava/lang/String;II)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;
    .registers 4

    .line 445
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mMessageUrl:Ljava/lang/String;

    .line 446
    iput p2, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mMessageUrlStart:I

    .line 447
    iput p3, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mMessageUrlEnd:I

    return-object p0
.end method

.method public setNegativeButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;
    .registers 2

    .line 473
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mNegativeButtonText:Ljava/lang/String;

    return-object p0
.end method

.method public setNeutralButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;
    .registers 2

    .line 481
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mNeutralButtonText:Ljava/lang/String;

    return-object p0
.end method

.method public setPositiveButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;
    .registers 2

    .line 465
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mPositiveButtonText:Ljava/lang/String;

    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;
    .registers 2

    .line 425
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->mTitle:Ljava/lang/String;

    return-object p0
.end method
