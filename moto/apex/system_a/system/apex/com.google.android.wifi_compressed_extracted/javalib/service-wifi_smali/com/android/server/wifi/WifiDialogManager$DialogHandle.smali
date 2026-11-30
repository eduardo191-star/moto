.class public Lcom/android/server/wifi/WifiDialogManager$DialogHandle;
.super Ljava/lang/Object;
.source "WifiDialogManager.java"


# instance fields
.field mInternalHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;

.field mLegacyHandle:Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;

.field final synthetic this$0:Lcom/android/server/wifi/WifiDialogManager;


# direct methods
.method public static synthetic $r8$lambda$0JKAcZfUnjKtsKgAgeujNyyn0es(Lcom/android/server/wifi/WifiDialogManager$DialogHandle;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->lambda$launchDialog$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$F8_dOyipNfmNb0O07P5wgtUdfz8(Lcom/android/server/wifi/WifiDialogManager$DialogHandle;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->lambda$launchDialog$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$TuLFH6jL1cvCuAkFRgzTa_Ie5I8(Lcom/android/server/wifi/WifiDialogManager$DialogHandle;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->lambda$dismissDialog$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$iIA07TiQKlhYBdPhfLAIFqsXMyk(Lcom/android/server/wifi/WifiDialogManager$DialogHandle;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->lambda$dismissDialog$2()V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;)V
    .registers 3

    .line 235
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 236
    iput-object p2, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->mInternalHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;Lcom/android/server/wifi/WifiDialogManager-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;-><init>(Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;)V
    .registers 3

    .line 239
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 240
    iput-object p2, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->mLegacyHandle:Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;Lcom/android/server/wifi/WifiDialogManager-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;-><init>(Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;)V

    return-void
.end method

.method private synthetic lambda$dismissDialog$2()V
    .registers 1

    .line 264
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->mInternalHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->dismissDialog()V

    return-void
.end method

.method private synthetic lambda$dismissDialog$3()V
    .registers 1

    .line 267
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->mLegacyHandle:Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->dismissDialog()V

    return-void
.end method

.method private synthetic lambda$launchDialog$0()V
    .registers 1

    .line 249
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->mInternalHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->launchDialog()V

    return-void
.end method

.method private synthetic lambda$launchDialog$1()V
    .registers 1

    .line 252
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->mLegacyHandle:Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;->launchDialog()V

    return-void
.end method


# virtual methods
.method public dismissDialog()V
    .registers 4

    .line 263
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->mInternalHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;

    const-string v1, "WifiDialogManager#dismissDialog"

    if-eqz v0, :cond_15

    .line 264
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiDialogManager;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v2, Lcom/android/server/wifi/WifiDialogManager$DialogHandle$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiDialogManager$DialogHandle;)V

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    .line 266
    :cond_15
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->mLegacyHandle:Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;

    if-eqz v0, :cond_27

    .line 267
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiDialogManager;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v2, Lcom/android/server/wifi/WifiDialogManager$DialogHandle$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiDialogManager$DialogHandle;)V

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    :cond_27
    return-void
.end method

.method public launchDialog()V
    .registers 4

    .line 248
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->mInternalHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;

    const-string v1, "WifiDialogManager#launchDialog"

    if-eqz v0, :cond_15

    .line 249
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiDialogManager;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v2, Lcom/android/server/wifi/WifiDialogManager$DialogHandle$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/WifiDialogManager$DialogHandle;)V

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    .line 251
    :cond_15
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->mLegacyHandle:Lcom/android/server/wifi/WifiDialogManager$LegacySimpleDialogHandle;

    if-eqz v0, :cond_27

    .line 252
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiDialogManager;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v2, Lcom/android/server/wifi/WifiDialogManager$DialogHandle$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/WifiDialogManager$DialogHandle;)V

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    :cond_27
    return-void
.end method
