.class Landroid/net/connectivity/com/android/server/VcnManagementService$VcnBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "VcnManagementService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/VcnManagementService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VcnBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/VcnManagementService;)V
    .registers 2

    .line 526
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnBroadcastReceiver;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnBroadcastReceiver;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    .line 529
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    .line 534
    :cond_7
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    sparse-switch v0, :sswitch_data_e8

    goto :goto_4a

    :sswitch_14
    const-string v0, "android.intent.action.PACKAGE_FULLY_REMOVED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_4a

    :cond_1d
    const/4 v2, 0x4

    goto :goto_4a

    :sswitch_1f
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    goto :goto_4a

    :cond_28
    const/4 v2, 0x3

    goto :goto_4a

    :sswitch_2a
    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    goto :goto_4a

    :cond_33
    const/4 v2, 0x2

    goto :goto_4a

    :sswitch_35
    const-string v0, "android.intent.action.PACKAGE_DATA_CLEARED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e

    goto :goto_4a

    :cond_3e
    const/4 v2, 0x1

    goto :goto_4a

    :sswitch_40
    const-string v0, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_49

    goto :goto_4a

    :cond_49
    move v2, v1

    :goto_4a
    packed-switch v2, :pswitch_data_fe

    .line 571
    invoke-static {}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p2, "received unexpected intent: "

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 544
    :pswitch_5b
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_d1

    .line 546
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6c

    goto :goto_d1

    .line 552
    :cond_6c
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnBroadcastReceiver;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmLock(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 553
    :try_start_73
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 554
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnBroadcastReceiver;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmConfigs(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_86
    :goto_86
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_ae

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 555
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/vcn/VcnConfig;

    invoke-virtual {v4}, Landroid/net/vcn/VcnConfig;->getProvisioningPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_86

    .line 556
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/ParcelUuid;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_86

    :catchall_ac
    move-exception p0

    goto :goto_cf

    .line 560
    :cond_ae
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    :goto_b2
    if-ge v1, p2, :cond_c2

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Landroid/os/ParcelUuid;

    .line 561
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnBroadcastReceiver;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v3, v2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$mstopAndClearVcnConfigInternalLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;)V

    goto :goto_b2

    .line 564
    :cond_c2
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_cd

    .line 565
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnBroadcastReceiver;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$mwriteConfigsToDiskLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;)V

    .line 567
    :cond_cd
    monitor-exit v0

    return-void

    :goto_cf
    monitor-exit v0
    :try_end_d0
    .catchall {:try_start_73 .. :try_end_d0} :catchall_ac

    throw p0

    .line 547
    :cond_d1
    :goto_d1
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnBroadcastReceiver;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    const-string p2, "Package name was empty or null for intent with action"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/VcnManagementService;Ljava/lang/String;)V

    return-void

    .line 539
    :pswitch_dd
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnBroadcastReceiver;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmTelephonySubscriptionTracker(Landroid/net/connectivity/com/android/server/VcnManagementService;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker;->handleSubscriptionsChanged()V

    return-void

    nop

    :sswitch_data_e8
    .sparse-switch
        -0x304ed112 -> :sswitch_40
        0xff13fb5 -> :sswitch_35
        0x1f50b9c2 -> :sswitch_2a
        0x5c1076e2 -> :sswitch_1f
        0x5e33a4ad -> :sswitch_14
    .end sparse-switch

    :pswitch_data_fe
    .packed-switch 0x0
        :pswitch_dd
        :pswitch_5b
        :pswitch_dd
        :pswitch_dd
        :pswitch_5b
    .end packed-switch
.end method
