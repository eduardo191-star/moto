.class Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;
.super Ljava/lang/Object;
.source "WifiDialogManager.java"


# instance fields
.field private mAlertDialog:Landroid/app/AlertDialog;

.field final mCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

.field final mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

.field final mMessage:Landroid/text/SpannableString;

.field final mNegativeButtonText:Ljava/lang/String;

.field final mNeutralButtonText:Ljava/lang/String;

.field final mPositiveButtonText:Ljava/lang/String;

.field final mTitle:Ljava/lang/String;

.field mWindowType:I

.field final synthetic this$0:Lcom/android/server/wifi/WifiDialogManager;


# direct methods
.method public static synthetic $r8$lambda$GLWu_QlRyXO6pC5M30qdsH-0WOU(Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->lambda$launchDialog$2(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$HvDSlef0II1kH3jq6EYxdW_jqPw(Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;Landroid/content/DialogInterface;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->lambda$launchDialog$3(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TdqgwPU3mKSYaZaO4KWuK7VO2kc(Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;Landroid/content/DialogInterface;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->lambda$launchDialog$5(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$k1S-MaJs2P8pzPqPNUaNErI6P8c(Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->lambda$launchDialog$1(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$qZYribXPg5Ca9X-hqU0bL0GTjnw(Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->lambda$launchDialog$0(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$sfzwGaBadwer0wF-lrxrHlhTMoI(Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->lambda$launchDialog$4()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiDialogManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)V
    .registers 14

    .line 633
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x7d9

    .line 621
    iput v0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mWindowType:I

    .line 634
    iput-object p2, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mTitle:Ljava/lang/String;

    if-eqz p3, :cond_5c

    .line 636
    new-instance p2, Landroid/text/SpannableString;

    invoke-direct {p2, p3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mMessage:Landroid/text/SpannableString;

    if-eqz p4, :cond_5f

    .line 638
    const-string v0, "WifiDialogManager"

    if-gez p5, :cond_20

    .line 639
    const-string p1, "Span start cannot be less than 0!"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5f

    .line 640
    :cond_20
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    if-le p6, v1, :cond_49

    .line 641
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Span end index "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " cannot be greater than message length "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 642
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "!"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 641
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5f

    :cond_49
    if-le p5, p6, :cond_51

    .line 644
    const-string p1, "Span start index cannot be greater than end index!"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5f

    .line 646
    :cond_51
    new-instance p3, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$1;

    invoke-direct {p3, p0, p4, p1, p4}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$1;-><init>(Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;Ljava/lang/String;Lcom/android/server/wifi/WifiDialogManager;Ljava/lang/String;)V

    const/16 p1, 0x21

    invoke-virtual {p2, p3, p5, p6, p1}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_5f

    :cond_5c
    const/4 p1, 0x0

    .line 660
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mMessage:Landroid/text/SpannableString;

    .line 662
    :cond_5f
    :goto_5f
    iput-object p7, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mPositiveButtonText:Ljava/lang/String;

    .line 663
    iput-object p8, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mNegativeButtonText:Ljava/lang/String;

    .line 664
    iput-object p9, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mNeutralButtonText:Ljava/lang/String;

    .line 665
    iput-object p10, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

    .line 666
    iput-object p11, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-void
.end method

.method private synthetic lambda$launchDialog$0(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 680
    iget-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiDialogManager;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 681
    const-string p1, "WifiDialogManager"

    const-string p2, "Positive button pressed for legacy simple dialog"

    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 683
    :cond_f
    iget-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    if-eqz p1, :cond_35

    iget-object p2, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

    if-eqz p2, :cond_35

    .line 684
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda9;

    invoke-direct {v0, p2}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mTitle:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "#onPositiveButtonClicked"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    :cond_35
    return-void
.end method

.method private synthetic lambda$launchDialog$1(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 689
    iget-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiDialogManager;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 690
    const-string p1, "WifiDialogManager"

    const-string p2, "Negative button pressed for legacy simple dialog"

    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    :cond_f
    iget-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    if-eqz p1, :cond_35

    iget-object p2, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

    if-eqz p2, :cond_35

    .line 693
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda6;

    invoke-direct {v0, p2}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mTitle:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "#onNegativeButtonClicked"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    :cond_35
    return-void
.end method

.method private synthetic lambda$launchDialog$2(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 698
    iget-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiDialogManager;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 699
    const-string p1, "WifiDialogManager"

    const-string p2, "Neutral button pressed for legacy simple dialog"

    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 701
    :cond_f
    iget-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    if-eqz p1, :cond_35

    iget-object p2, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

    if-eqz p2, :cond_35

    .line 702
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda8;

    invoke-direct {v0, p2}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mTitle:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "#onNeutralButtonClicked"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    :cond_35
    return-void
.end method

.method private synthetic lambda$launchDialog$3(Landroid/content/DialogInterface;)V
    .registers 4

    .line 707
    iget-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiDialogManager;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 708
    const-string p1, "WifiDialogManager"

    const-string v0, "Legacy simple dialog cancelled."

    invoke-static {p1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 710
    :cond_f
    iget-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    if-eqz p1, :cond_35

    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mCallback:Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;

    if-eqz v0, :cond_35

    .line 711
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda7;

    invoke-direct {v1, v0}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "#onCancelled"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    :cond_35
    return-void
.end method

.method private synthetic lambda$launchDialog$4()V
    .registers 2

    const/4 v0, 0x0

    .line 717
    iput-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mAlertDialog:Landroid/app/AlertDialog;

    .line 718
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmActiveLegacySimpleDialogs(Lcom/android/server/wifi/WifiDialogManager;)Landroid/util/ArraySet;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method private synthetic lambda$launchDialog$5(Landroid/content/DialogInterface;)V
    .registers 4

    .line 716
    iget-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiDialogManager;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mTitle:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "#onDismiss"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method


# virtual methods
.method cancelDialog()V
    .registers 1

    .line 753
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mAlertDialog:Landroid/app/AlertDialog;

    if-eqz p0, :cond_7

    .line 754
    invoke-virtual {p0}, Landroid/app/AlertDialog;->cancel()V

    :cond_7
    return-void
.end method

.method changeWindowType(I)V
    .registers 2

    .line 759
    iput p1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mWindowType:I

    .line 760
    iget-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmActiveLegacySimpleDialogs(Lcom/android/server/wifi/WifiDialogManager;)Landroid/util/ArraySet;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 761
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->launchDialog()V

    :cond_11
    return-void
.end method

.method dismissDialog()V
    .registers 1

    .line 747
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mAlertDialog:Landroid/app/AlertDialog;

    if-eqz p0, :cond_7

    .line 748
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_7
    return-void
.end method

.method launchDialog()V
    .registers 5

    .line 670
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mAlertDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 672
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mAlertDialog:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 673
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mAlertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 675
    :cond_15
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/WifiDialogManager;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    new-instance v1, Landroid/view/ContextThemeWrapper;

    iget-object v2, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v2}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiDialogManager;)Landroid/net/wifi/WifiContext;

    move-result-object v2

    const/high16 v3, 0x7f090000

    invoke-direct {v1, v2, v3}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/FrameworkFacade;->makeAlertDialogBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mTitle:Ljava/lang/String;

    .line 677
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mMessage:Landroid/text/SpannableString;

    .line 678
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mPositiveButtonText:Ljava/lang/String;

    new-instance v2, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;)V

    .line 679
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mNegativeButtonText:Ljava/lang/String;

    new-instance v2, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;)V

    .line 688
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mNeutralButtonText:Ljava/lang/String;

    new-instance v2, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;)V

    .line 697
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;)V

    .line 706
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;)V

    .line 715
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 721
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mAlertDialog:Landroid/app/AlertDialog;

    .line 722
    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiDialogManager;)Landroid/net/wifi/WifiContext;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f02001f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 724
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mAlertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 725
    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiDialogManager;)Landroid/net/wifi/WifiContext;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050029

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    if-eqz v1, :cond_a1

    .line 727
    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 729
    :cond_a1
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 730
    iget v2, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mWindowType:I

    invoke-virtual {v0, v2}, Landroid/view/Window;->setType(I)V

    .line 731
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v2

    .line 732
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v3

    or-int/2addr v2, v3

    .line 731
    invoke-virtual {v1, v2}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    .line 733
    invoke-static {}, Landroid/view/WindowInsets$Side;->all()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsSides(I)V

    const/4 v2, 0x1

    .line 734
    invoke-virtual {v1, v2}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsIgnoringVisibility(Z)V

    .line 735
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const/16 v1, 0x10

    .line 736
    invoke-virtual {v0, v1}, Landroid/view/Window;->addSystemFlags(I)V

    .line 738
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mAlertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 739
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->mAlertDialog:Landroid/app/AlertDialog;

    const v1, 0x102000b

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_e2

    .line 741
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 743
    :cond_e2
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmActiveLegacySimpleDialogs(Lcom/android/server/wifi/WifiDialogManager;)Landroid/util/ArraySet;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method
