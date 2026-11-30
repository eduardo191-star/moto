.class Lcom/android/server/app/GameManagerService$4;
.super Landroid/content/BroadcastReceiver;
.source "GameManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/app/GameManagerService;->registerPackageReceiver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/app/GameManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/app/GameManagerService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/app/GameManagerService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2041
    iput-object p1, p0, Lcom/android/server/app/GameManagerService$4;->this$0:Lcom/android/server/app/GameManagerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "intent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2044
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 2046
    .local v0, "data":Landroid/net/Uri;
    :try_start_4
    invoke-virtual {p0}, Landroid/content/BroadcastReceiver;->getSendingUserId()I

    move-result v1

    .line 2047
    .local v1, "userId":I
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v2

    if-eq v1, v2, :cond_f

    .line 2048
    return-void

    .line 2050
    :cond_f
    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v2
    :try_end_13
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_13} :catch_26

    .line 2052
    .local v2, "packageName":Ljava/lang/String;
    :try_start_13
    iget-object v3, p0, Lcom/android/server/app/GameManagerService$4;->this$0:Lcom/android/server/app/GameManagerService;

    invoke-static {v3}, Lcom/android/server/app/GameManagerService;->-$$Nest$fgetmPackageManager(Lcom/android/server/app/GameManagerService;)Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 2053
    const/high16 v4, 0x20000

    invoke-virtual {v3, v2, v4, v1}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;II)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    .line 2055
    .local v3, "applicationInfo":Landroid/content/pm/ApplicationInfo;
    iget v4, v3, Landroid/content/pm/ApplicationInfo;->category:I
    :try_end_21
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_13 .. :try_end_21} :catch_29
    .catch Ljava/lang/NullPointerException; {:try_start_13 .. :try_end_21} :catch_26

    if-eqz v4, :cond_24

    .line 2056
    return-void

    .line 2055
    :cond_24
    nop

    .line 2060
    .end local v3    # "applicationInfo":Landroid/content/pm/ApplicationInfo;
    goto :goto_2a

    .line 2086
    .end local v1    # "userId":I
    .end local v2    # "packageName":Ljava/lang/String;
    :catch_26
    move-exception v1

    goto/16 :goto_ba

    .line 2058
    .restart local v1    # "userId":I
    .restart local v2    # "packageName":Ljava/lang/String;
    :catch_29
    move-exception v3

    .line 2061
    :goto_2a
    :try_start_2a
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    sparse-switch v4, :sswitch_data_c4

    :cond_37
    goto :goto_4c

    :sswitch_38
    const-string v4, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    move v3, v5

    goto :goto_4d

    :sswitch_42
    const-string v4, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    move v3, v6

    goto :goto_4d

    :goto_4c
    const/4 v3, -0x1

    :goto_4d
    packed-switch v3, :pswitch_data_ce

    goto :goto_b9

    .line 2066
    :pswitch_51
    const-string v3, "android.intent.extra.REPLACING"

    invoke-virtual {p2, v3, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_b9

    .line 2067
    iget-object v3, p0, Lcom/android/server/app/GameManagerService$4;->this$0:Lcom/android/server/app/GameManagerService;

    invoke-static {v3}, Lcom/android/server/app/GameManagerService;->-$$Nest$fgetmDeviceConfigLock(Lcom/android/server/app/GameManagerService;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_60
    .catch Ljava/lang/NullPointerException; {:try_start_2a .. :try_end_60} :catch_26

    .line 2068
    :try_start_60
    iget-object v4, p0, Lcom/android/server/app/GameManagerService$4;->this$0:Lcom/android/server/app/GameManagerService;

    invoke-static {v4}, Lcom/android/server/app/GameManagerService;->-$$Nest$fgetmConfigs(Lcom/android/server/app/GameManagerService;)Landroid/util/ArrayMap;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2069
    monitor-exit v3
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_ac

    .line 2070
    :try_start_6a
    iget-object v3, p0, Lcom/android/server/app/GameManagerService$4;->this$0:Lcom/android/server/app/GameManagerService;

    invoke-static {v3}, Lcom/android/server/app/GameManagerService;->-$$Nest$fgetmLock(Lcom/android/server/app/GameManagerService;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_71
    .catch Ljava/lang/NullPointerException; {:try_start_6a .. :try_end_71} :catch_26

    .line 2071
    :try_start_71
    iget-object v4, p0, Lcom/android/server/app/GameManagerService$4;->this$0:Lcom/android/server/app/GameManagerService;

    invoke-static {v4}, Lcom/android/server/app/GameManagerService;->-$$Nest$fgetmSettings(Lcom/android/server/app/GameManagerService;)Landroid/util/ArrayMap;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_97

    .line 2072
    iget-object v4, p0, Lcom/android/server/app/GameManagerService$4;->this$0:Lcom/android/server/app/GameManagerService;

    invoke-static {v4}, Lcom/android/server/app/GameManagerService;->-$$Nest$fgetmSettings(Lcom/android/server/app/GameManagerService;)Landroid/util/ArrayMap;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/app/GameManagerSettings;

    invoke-virtual {v4, v2}, Lcom/android/server/app/GameManagerSettings;->removeGame(Ljava/lang/String;)V

    goto :goto_97

    .line 2079
    :catchall_95
    move-exception v4

    goto :goto_aa

    .line 2074
    :cond_97
    :goto_97
    iget-object v4, p0, Lcom/android/server/app/GameManagerService$4;->this$0:Lcom/android/server/app/GameManagerService;

    const-string v5, "android.intent.action.PACKAGE_REMOVED"

    const/16 v7, 0x2710

    invoke-static {v4, v1, v6, v5, v7}, Lcom/android/server/app/GameManagerService;->-$$Nest$msendUserMessage(Lcom/android/server/app/GameManagerService;IILjava/lang/String;I)V

    .line 2076
    iget-object v4, p0, Lcom/android/server/app/GameManagerService$4;->this$0:Lcom/android/server/app/GameManagerService;

    const-string v5, "android.intent.action.PACKAGE_REMOVED"

    const/4 v6, 0x6

    invoke-static {v4, v1, v6, v5, v7}, Lcom/android/server/app/GameManagerService;->-$$Nest$msendUserMessage(Lcom/android/server/app/GameManagerService;IILjava/lang/String;I)V

    .line 2079
    monitor-exit v3

    goto :goto_b9

    :goto_aa
    monitor-exit v3
    :try_end_ab
    .catchall {:try_start_71 .. :try_end_ab} :catchall_95

    .end local v0    # "data":Landroid/net/Uri;
    .end local p0    # "this":Lcom/android/server/app/GameManagerService$4;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "intent":Landroid/content/Intent;
    :try_start_ab
    throw v4
    :try_end_ac
    .catch Ljava/lang/NullPointerException; {:try_start_ab .. :try_end_ac} :catch_26

    .line 2069
    .restart local v0    # "data":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/android/server/app/GameManagerService$4;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "intent":Landroid/content/Intent;
    :catchall_ac
    move-exception v4

    :try_start_ad
    monitor-exit v3
    :try_end_ae
    .catchall {:try_start_ad .. :try_end_ae} :catchall_ac

    .end local v0    # "data":Landroid/net/Uri;
    .end local p0    # "this":Lcom/android/server/app/GameManagerService$4;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "intent":Landroid/content/Intent;
    :try_start_ae
    throw v4

    .line 2063
    .restart local v0    # "data":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/android/server/app/GameManagerService$4;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "intent":Landroid/content/Intent;
    :pswitch_af
    iget-object v3, p0, Lcom/android/server/app/GameManagerService$4;->this$0:Lcom/android/server/app/GameManagerService;

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v1, v6, v4}, Lcom/android/server/app/GameManagerService;->updateConfigsForUser(IZ[Ljava/lang/String;)V
    :try_end_b8
    .catch Ljava/lang/NullPointerException; {:try_start_ae .. :try_end_b8} :catch_26

    .line 2064
    nop

    .line 2088
    .end local v1    # "userId":I
    .end local v2    # "packageName":Ljava/lang/String;
    :cond_b9
    :goto_b9
    goto :goto_c2

    .line 2086
    :goto_ba
    nop

    .line 2087
    .local v1, "e":Ljava/lang/NullPointerException;
    const-string v2, "GameManagerService"

    const-string v3, "Failed to get package name for new package"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2089
    .end local v1    # "e":Ljava/lang/NullPointerException;
    :goto_c2
    return-void

    nop

    :sswitch_data_c4
    .sparse-switch
        0x1f50b9c2 -> :sswitch_42
        0x5c1076e2 -> :sswitch_38
    .end sparse-switch

    :pswitch_data_ce
    .packed-switch 0x0
        :pswitch_af
        :pswitch_51
    .end packed-switch
.end method
