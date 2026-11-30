.class Lcom/android/server/DeviceIdleController$1;
.super Landroid/content/BroadcastReceiver;
.source "DeviceIdleController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/DeviceIdleController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/DeviceIdleController;


# direct methods
.method constructor <init>(Lcom/android/server/DeviceIdleController;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/DeviceIdleController;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 692
    iput-object p1, p0, Lcom/android/server/DeviceIdleController$1;->this$0:Lcom/android/server/DeviceIdleController;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 16
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 694
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    sparse-switch v1, :sswitch_data_2ec

    :cond_10
    goto :goto_39

    :sswitch_11
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    move v0, v3

    goto :goto_3a

    :sswitch_1b
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    move v0, v2

    goto :goto_3a

    :sswitch_25
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    move v0, v5

    goto :goto_3a

    :sswitch_2f
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    move v0, v4

    goto :goto_3a

    :goto_39
    move v0, v6

    :goto_3a
    packed-switch v0, :pswitch_data_2fe

    goto/16 :goto_2eb

    .line 716
    :pswitch_3f
    const-string v0, "DeviceIdleController"

    const-string v1, "Intent.ACTION_PACKAGE_ADDED received"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 717
    invoke-static {}, Lcom/android/server/DeviceIdleController;->-$$Nest$sfgetFEATURE_DEVICEIDLE_WHITELIST_SUPPORT()Z

    move-result v0

    if-eqz v0, :cond_92

    const-string v0, "android.intent.extra.REPLACING"

    invoke-virtual {p2, v0, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_92

    .line 718
    iget-object v0, p0, Lcom/android/server/DeviceIdleController$1;->this$0:Lcom/android/server/DeviceIdleController;

    invoke-virtual {v0}, Lcom/android/server/DeviceIdleController;->readConfigFileLocked()V

    .line 719
    new-instance v0, Landroid/util/AtomicFile;

    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/android/server/DeviceIdleController;->-$$Nest$smgetSystemETCDir()Ljava/io/File;

    move-result-object v7

    const-string v8, "deviceidle_customer.xml"

    invoke-direct {v1, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 720
    .local v0, "mConfigFileForCustomer":Landroid/util/AtomicFile;
    new-instance v1, Landroid/util/AtomicFile;

    new-instance v7, Ljava/io/File;

    invoke-static {}, Lcom/android/server/DeviceIdleController;->-$$Nest$smgetSystemETCDir()Ljava/io/File;

    move-result-object v8

    const-string v9, "deviceidle.xml"

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v7}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 721
    .local v1, "mConfigFileForJourney":Landroid/util/AtomicFile;
    iget-object v7, p0, Lcom/android/server/DeviceIdleController$1;->this$0:Lcom/android/server/DeviceIdleController;

    invoke-virtual {v7, v0}, Lcom/android/server/DeviceIdleController;->readDefaultConfigFileLocked(Landroid/util/AtomicFile;)V

    .line 722
    iget-object v7, p0, Lcom/android/server/DeviceIdleController$1;->this$0:Lcom/android/server/DeviceIdleController;

    invoke-virtual {v7, v1}, Lcom/android/server/DeviceIdleController;->readDefaultConfigFileLocked(Landroid/util/AtomicFile;)V

    .line 723
    iget-object v7, p0, Lcom/android/server/DeviceIdleController$1;->this$0:Lcom/android/server/DeviceIdleController;

    invoke-static {v7}, Lcom/android/server/DeviceIdleController;->-$$Nest$mupdateWhitelistAppIdsLocked(Lcom/android/server/DeviceIdleController;)V

    .line 724
    iget-object v7, p0, Lcom/android/server/DeviceIdleController$1;->this$0:Lcom/android/server/DeviceIdleController;

    invoke-static {v7}, Lcom/android/server/DeviceIdleController;->-$$Nest$mreportPowerSaveWhitelistChangedLocked(Lcom/android/server/DeviceIdleController;)V

    .line 725
    iget-object v7, p0, Lcom/android/server/DeviceIdleController$1;->this$0:Lcom/android/server/DeviceIdleController;

    invoke-static {v7}, Lcom/android/server/DeviceIdleController;->-$$Nest$mreportTempWhitelistChangedLocked(Lcom/android/server/DeviceIdleController;)V

    .line 729
    .end local v0    # "mConfigFileForCustomer":Landroid/util/AtomicFile;
    .end local v1    # "mConfigFileForJourney":Landroid/util/AtomicFile;
    :cond_92
    const-string v0, "android.intent.extra.REPLACING"

    invoke-virtual {p2, v0, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_9c

    .line 730
    goto/16 :goto_2eb

    .line 733
    :cond_9c
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 734
    .local v0, "data":Landroid/net/Uri;
    if-nez v0, :cond_a4

    .line 735
    goto/16 :goto_2eb

    .line 737
    :cond_a4
    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v1

    .line 738
    .local v1, "packageName":Ljava/lang/String;
    if-nez v1, :cond_ac

    .line 739
    goto/16 :goto_2eb

    .line 741
    :cond_ac
    const-string v7, "DeviceIdleController"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "ACTION_PACKAGE_ADDED, packageName = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    const/4 v7, 0x0

    .line 744
    .local v7, "isPowerSaveWhitelistApp":Z
    const/4 v8, 0x0

    .line 745
    .local v8, "isNetworkBackgroundAllowedApp":Z
    const/4 v9, 0x0

    .line 746
    .local v9, "isNotificationAllowedApp":Z
    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->hashCode()I

    move-result v11

    const/4 v12, 0x4

    sparse-switch v11, :sswitch_data_30a

    :cond_d1
    goto/16 :goto_19b

    :sswitch_d3
    const-string/jumbo v2, "timbr"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    move v2, v12

    goto/16 :goto_19c

    :sswitch_df
    const-string/jumbo v2, "tigco"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    const/16 v2, 0xf

    goto/16 :goto_19c

    :sswitch_ec
    const-string/jumbo v2, "tigca"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    const/16 v2, 0xa

    goto/16 :goto_19c

    :sswitch_f9
    const-string/jumbo v2, "tefla"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    const/16 v2, 0x8

    goto/16 :goto_19c

    :sswitch_106
    const-string/jumbo v2, "tefec"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    const/16 v2, 0xd

    goto/16 :goto_19c

    :sswitch_113
    const-string/jumbo v2, "tefco"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    const/16 v2, 0xb

    goto/16 :goto_19c

    :sswitch_120
    const-string/jumbo v2, "tefbr"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    const/4 v2, 0x5

    goto/16 :goto_19c

    :sswitch_12c
    const-string/jumbo v3, "tefar"

    invoke-virtual {v10, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d1

    goto/16 :goto_19c

    :sswitch_137
    const-string/jumbo v2, "perar"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    move v2, v4

    goto :goto_19c

    :sswitch_142
    const-string v2, "antel"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    const/4 v2, 0x7

    goto :goto_19c

    :sswitch_14c
    const-string v2, "amxbr"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    const/16 v2, 0x10

    goto :goto_19c

    :sswitch_157
    const-string v2, "amxar"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    move v2, v5

    goto :goto_19c

    :sswitch_161
    const-string/jumbo v2, "teflatest"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    const/16 v2, 0x9

    goto :goto_19c

    :sswitch_16d
    const-string/jumbo v2, "tefectest"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    const/16 v2, 0xe

    goto :goto_19c

    :sswitch_179
    const-string/jumbo v2, "tefcotest"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    const/16 v2, 0xc

    goto :goto_19c

    :sswitch_185
    const-string/jumbo v2, "tefbrtest"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    const/4 v2, 0x6

    goto :goto_19c

    :sswitch_190
    const-string/jumbo v2, "tefartest"

    invoke-virtual {v10, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d1

    move v2, v3

    goto :goto_19c

    :goto_19b
    move v2, v6

    :goto_19c
    packed-switch v2, :pswitch_data_350

    goto :goto_1bd

    .line 780
    :pswitch_1a0
    iget-object v2, p0, Lcom/android/server/DeviceIdleController$1;->this$0:Lcom/android/server/DeviceIdleController;

    invoke-static {v2}, Lcom/android/server/DeviceIdleController;->-$$Nest$fgetmPackageManagerInternal(Lcom/android/server/DeviceIdleController;)Landroid/content/pm/PackageManagerInternal;

    move-result-object v2

    .line 781
    invoke-virtual {v2}, Landroid/content/pm/PackageManagerInternal;->getTnService()Lcom/android/server/pm/ITnPackageManagerServiceEx;

    move-result-object v2

    .line 782
    .local v2, "tnPMS":Lcom/android/server/pm/ITnPackageManagerServiceEx;
    if-nez v2, :cond_1ad

    .line 783
    goto :goto_1bd

    .line 786
    :cond_1ad
    invoke-interface {v2}, Lcom/android/server/pm/ITnPackageManagerServiceEx;->getPowerSaveWhitelist()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    .line 788
    invoke-interface {v2}, Lcom/android/server/pm/ITnPackageManagerServiceEx;->getNotificationAllowedList()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    .line 792
    .end local v2    # "tnPMS":Lcom/android/server/pm/ITnPackageManagerServiceEx;
    :goto_1bd
    const-string/jumbo v2, "oraeu"

    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d0

    .line 793
    const-string v2, "com.orange.aura.oobe"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    .line 795
    :cond_1d0
    const-string/jumbo v2, "retar;retbr;openpub;avaco"

    const-string/jumbo v3, "ro.carrier"

    const-string/jumbo v5, "none"

    invoke-static {v3, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_213

    const-string/jumbo v2, "unknown"

    const-string/jumbo v3, "persist.sys.sub_channel_id_unknown"

    const-string v5, ""

    invoke-static {v3, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_213

    .line 796
    iget-object v2, p0, Lcom/android/server/DeviceIdleController$1;->this$0:Lcom/android/server/DeviceIdleController;

    invoke-static {v2}, Lcom/android/server/DeviceIdleController;->-$$Nest$fgetmPackageManagerInternal(Lcom/android/server/DeviceIdleController;)Landroid/content/pm/PackageManagerInternal;

    move-result-object v2

    .line 797
    invoke-virtual {v2}, Landroid/content/pm/PackageManagerInternal;->getTnService()Lcom/android/server/pm/ITnPackageManagerServiceEx;

    move-result-object v2

    .line 798
    .restart local v2    # "tnPMS":Lcom/android/server/pm/ITnPackageManagerServiceEx;
    if-nez v2, :cond_203

    .line 799
    goto/16 :goto_2eb

    .line 802
    :cond_203
    invoke-interface {v2}, Lcom/android/server/pm/ITnPackageManagerServiceEx;->getPowerSaveWhitelist()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    .line 804
    invoke-interface {v2}, Lcom/android/server/pm/ITnPackageManagerServiceEx;->getNotificationAllowedList()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    .line 807
    .end local v2    # "tnPMS":Lcom/android/server/pm/ITnPackageManagerServiceEx;
    :cond_213
    move v2, v7

    .line 809
    .end local v8    # "isNetworkBackgroundAllowedApp":Z
    .local v2, "isNetworkBackgroundAllowedApp":Z
    if-eqz v7, :cond_240

    .line 810
    const-string v3, "DeviceIdleController"

    const-string v5, "Add to power save whitelist"

    invoke-static {v3, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 811
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v10

    .line 813
    .local v10, "ident":J
    :try_start_221
    iget-object v3, p0, Lcom/android/server/DeviceIdleController$1;->this$0:Lcom/android/server/DeviceIdleController;

    .line 814
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 813
    invoke-static {v3, v5}, Lcom/android/server/DeviceIdleController;->-$$Nest$maddPowerSaveWhitelistAppsInternal(Lcom/android/server/DeviceIdleController;Ljava/util/List;)I
    :try_end_22a
    .catch Ljava/lang/Exception; {:try_start_221 .. :try_end_22a} :catch_231
    .catchall {:try_start_221 .. :try_end_22a} :catchall_22f

    .line 818
    nop

    :goto_22b
    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 819
    goto :goto_240

    .line 818
    :catchall_22f
    move-exception v3

    goto :goto_23c

    .line 815
    :catch_231
    move-exception v3

    nop

    .line 816
    .local v3, "e":Ljava/lang/Exception;
    :try_start_233
    const-string v5, "DeviceIdleController"

    const-string v8, "Unable to add to power save whitelist"

    invoke-static {v5, v8, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_23a
    .catchall {:try_start_233 .. :try_end_23a} :catchall_22f

    .line 818
    nop

    .end local v3    # "e":Ljava/lang/Exception;
    goto :goto_22b

    :goto_23c
    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 819
    throw v3

    .line 822
    .end local v10    # "ident":J
    :cond_240
    :goto_240
    const-string v3, "android.intent.extra.UID"

    invoke-virtual {p2, v3, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 823
    .local v3, "uid":I
    if-ne v3, v6, :cond_24a

    .line 824
    goto/16 :goto_2eb

    .line 827
    :cond_24a
    if-eqz v2, :cond_272

    .line 828
    const-string v5, "DeviceIdleController"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Add to allow metered background list, uid="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 830
    :try_start_262
    invoke-static {p1}, Landroid/net/NetworkPolicyManager;->from(Landroid/content/Context;)Landroid/net/NetworkPolicyManager;

    move-result-object v5

    invoke-virtual {v5, v3, v12}, Landroid/net/NetworkPolicyManager;->addUidPolicy(II)V
    :try_end_269
    .catch Ljava/lang/Exception; {:try_start_262 .. :try_end_269} :catch_26a

    .line 834
    goto :goto_272

    .line 832
    :catch_26a
    move-exception v5

    .line 833
    .local v5, "e":Ljava/lang/Exception;
    const-string v6, "DeviceIdleController"

    const-string v8, "Unable to reach NetworkPolicyManager"

    invoke-static {v6, v8, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 837
    .end local v5    # "e":Ljava/lang/Exception;
    :cond_272
    :goto_272
    if-eqz v9, :cond_2eb

    .line 838
    const-string v5, "DeviceIdleController"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Add package to notification allowed list: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 840
    :try_start_28a
    const-string/jumbo v5, "notification"

    invoke-static {v5}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v5}, Landroid/app/INotificationManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/INotificationManager;

    move-result-object v5

    .line 841
    invoke-interface {v5, v1, v3, v4}, Landroid/app/INotificationManager;->setNotificationsEnabledForPackage(Ljava/lang/String;IZ)V
    :try_end_298
    .catch Ljava/lang/Exception; {:try_start_28a .. :try_end_298} :catch_299

    .line 845
    goto :goto_2eb

    .line 843
    :catch_299
    move-exception v4

    .line 844
    .local v4, "e":Ljava/lang/Exception;
    const-string v5, "DeviceIdleController"

    const-string v6, "Unable to reach INotificationManager"

    invoke-static {v5, v6, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2eb

    .line 706
    .end local v0    # "data":Landroid/net/Uri;
    .end local v1    # "packageName":Ljava/lang/String;
    .end local v2    # "isNetworkBackgroundAllowedApp":Z
    .end local v3    # "uid":I
    .end local v4    # "e":Ljava/lang/Exception;
    .end local v7    # "isPowerSaveWhitelistApp":Z
    .end local v9    # "isNotificationAllowedApp":Z
    :pswitch_2a2
    const-string v0, "android.intent.extra.REPLACING"

    invoke-virtual {p2, v0, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_2eb

    .line 707
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 709
    .restart local v0    # "data":Landroid/net/Uri;
    nop

    nop

    if-eqz v0, :cond_2be

    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    .local v2, "ssp":Ljava/lang/String;
    if-eqz v1, :cond_2be

    .line 710
    iget-object v1, p0, Lcom/android/server/DeviceIdleController$1;->this$0:Lcom/android/server/DeviceIdleController;

    invoke-virtual {v1, v2}, Lcom/android/server/DeviceIdleController;->removePowerSaveWhitelistAppInternal(Ljava/lang/String;)Z

    .line 712
    .end local v0    # "data":Landroid/net/Uri;
    .end local v2    # "ssp":Ljava/lang/String;
    :cond_2be
    goto :goto_2eb

    .line 699
    :pswitch_2bf
    const-string/jumbo v0, "present"

    invoke-virtual {p2, v0, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 700
    .local v0, "present":Z
    const-string/jumbo v1, "plugged"

    invoke-virtual {p2, v1, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_2d1

    move v1, v4

    goto :goto_2d2

    :cond_2d1
    move v1, v5

    .line 701
    .local v1, "plugged":Z
    :goto_2d2
    iget-object v2, p0, Lcom/android/server/DeviceIdleController$1;->this$0:Lcom/android/server/DeviceIdleController;

    monitor-enter v2

    .line 702
    :try_start_2d5
    iget-object v3, p0, Lcom/android/server/DeviceIdleController$1;->this$0:Lcom/android/server/DeviceIdleController;

    if-eqz v0, :cond_2dc

    if-eqz v1, :cond_2dc

    goto :goto_2dd

    :cond_2dc
    move v4, v5

    :goto_2dd
    invoke-virtual {v3, v4}, Lcom/android/server/DeviceIdleController;->updateChargingLocked(Z)V

    .line 703
    monitor-exit v2

    .line 704
    .end local v0    # "present":Z
    .end local v1    # "plugged":Z
    goto :goto_2eb

    .line 703
    .restart local v0    # "present":Z
    .restart local v1    # "plugged":Z
    :catchall_2e2
    move-exception v3

    monitor-exit v2
    :try_end_2e4
    .catchall {:try_start_2d5 .. :try_end_2e4} :catchall_2e2

    throw v3

    .line 696
    .end local v0    # "present":Z
    .end local v1    # "plugged":Z
    :pswitch_2e5
    iget-object v0, p0, Lcom/android/server/DeviceIdleController$1;->this$0:Lcom/android/server/DeviceIdleController;

    invoke-virtual {v0, p2}, Lcom/android/server/DeviceIdleController;->updateConnectivityState(Landroid/content/Intent;)V

    .line 697
    nop

    .line 852
    :cond_2eb
    :goto_2eb
    return-void

    :sswitch_data_2ec
    .sparse-switch
        -0x5bb23923 -> :sswitch_2f
        -0x45e5283a -> :sswitch_25
        0x1f50b9c2 -> :sswitch_1b
        0x5c1076e2 -> :sswitch_11
    .end sparse-switch

    :pswitch_data_2fe
    .packed-switch 0x0
        :pswitch_2e5
        :pswitch_2bf
        :pswitch_2a2
        :pswitch_3f
    .end packed-switch

    :sswitch_data_30a
    .sparse-switch
        -0x15689368 -> :sswitch_190
        -0x13b3bac9 -> :sswitch_185
        -0x122928ad -> :sswitch_179
        -0xf68917b -> :sswitch_16d
        -0x392d424 -> :sswitch_161
        0x58a42fd -> :sswitch_157
        0x58a431c -> :sswitch_14c
        0x58aa8ce -> :sswitch_142
        0x659ea0e -> :sswitch_137
        0x6921b06 -> :sswitch_12c
        0x6921b25 -> :sswitch_120
        0x6921b41 -> :sswitch_113
        0x6921b73 -> :sswitch_106
        0x6921c4a -> :sswitch_f9
        0x693f070 -> :sswitch_ec
        0x693f07e -> :sswitch_df
        0x69406e8 -> :sswitch_d3
    .end sparse-switch

    :pswitch_data_350
    .packed-switch 0x0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
        :pswitch_1a0
    .end packed-switch
.end method
