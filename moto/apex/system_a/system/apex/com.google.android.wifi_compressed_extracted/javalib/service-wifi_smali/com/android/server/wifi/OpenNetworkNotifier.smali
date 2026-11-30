.class public Lcom/android/server/wifi/OpenNetworkNotifier;
.super Lcom/android/server/wifi/AvailableNetworkNotifier;
.source "OpenNetworkNotifier.java"


# direct methods
.method public constructor <init>(Landroid/net/wifi/WifiContext;Landroid/os/Looper;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/ConnectHelper;Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;Lcom/android/server/wifi/MakeBeforeBreakManager;Lcom/android/server/wifi/WifiNotificationManager;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;)V
    .registers 36

    .line 54
    sget-object v4, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_NETWORKS_AVAILABLE_NOTIFICATION_ON:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const v5, 0x1080703

    const/16 v6, 0x9

    const-string v1, "WifiOpenNetworkNotifier"

    const-string v2, "OpenNetworkNotifierBlacklist"

    const-string v3, "wifi_networks_available_notification_on"

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    move-object/from16 v12, p6

    move-object/from16 v13, p7

    move-object/from16 v14, p8

    move-object/from16 v15, p9

    move-object/from16 v16, p10

    move-object/from16 v17, p11

    move-object/from16 v18, p12

    move-object/from16 v19, p13

    move-object/from16 v20, p14

    invoke-direct/range {v0 .. v20}, Lcom/android/server/wifi/AvailableNetworkNotifier;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;IILandroid/net/wifi/WifiContext;Landroid/os/Looper;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/ConnectHelper;Lcom/android/server/wifi/ConnectToNetworkNotificationBuilder;Lcom/android/server/wifi/MakeBeforeBreakManager;Lcom/android/server/wifi/WifiNotificationManager;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;)V

    return-void
.end method
