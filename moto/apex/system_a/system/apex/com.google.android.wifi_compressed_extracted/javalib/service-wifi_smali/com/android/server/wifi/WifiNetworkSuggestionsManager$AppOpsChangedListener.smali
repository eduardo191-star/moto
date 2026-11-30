.class final Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;
.super Ljava/lang/Object;
.source "WifiNetworkSuggestionsManager.java"

# interfaces
.implements Landroid/app/AppOpsManager$OnOpChangedListener;


# instance fields
.field private final mPackageName:Ljava/lang/String;

.field private final mUid:I

.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;


# direct methods
.method public static synthetic $r8$lambda$eqRADhX4jVPAGR4NOef7VIK4NcY(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->lambda$onOpChanged$0(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Ljava/lang/String;I)V
    .registers 4

    .line 496
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 497
    iput-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->mPackageName:Ljava/lang/String;

    .line 498
    iput p3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->mUid:I

    return-void
.end method

.method private synthetic lambda$onOpChanged$0(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 504
    const-string v0, "WifiNetworkSuggestionsManager"

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->mPackageName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    goto :goto_53

    .line 505
    :cond_b
    const-string v1, "android:change_wifi_state"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_14

    goto :goto_53

    .line 509
    :cond_14
    :try_start_14
    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmAppOps(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Landroid/app/AppOpsManager;

    move-result-object p2

    iget v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->mUid:I

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->mPackageName:Ljava/lang/String;

    invoke-virtual {p2, v2, v3}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V
    :try_end_21
    .catch Ljava/lang/SecurityException; {:try_start_14 .. :try_end_21} :catch_54

    .line 515
    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmAppOps(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Landroid/app/AppOpsManager;

    move-result-object p2

    iget v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->mUid:I

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->mPackageName:Ljava/lang/String;

    invoke-virtual {p2, v1, v2, v3}, Landroid/app/AppOpsManager;->unsafeCheckOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result p2

    const/4 v1, 0x1

    if-ne p2, v1, :cond_53

    .line 517
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "User disallowed change wifi state for "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->mPackageName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->removeApp(Ljava/lang/String;)V

    .line 521
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkSuggestionUserRevokePermission()V

    :cond_53
    :goto_53
    return-void

    .line 511
    :catch_54
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Invalid uid/package"

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public onOpChanged(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 503
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Lcom/android/server/wifi/RunnerHandler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager$AppOpsChangedListener;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
