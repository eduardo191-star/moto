.class public Lcom/android/server/wifi/WakeupOnboarding;
.super Ljava/lang/Object;
.source "WakeupOnboarding.java"


# static fields
.field static final NOTIFICATIONS_UNTIL_ONBOARDED:I = 0x3

.field static final REQUIRED_NOTIFICATION_DELAY:J = 0x5265c00L


# instance fields
.field private final mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mHandler:Landroid/os/Handler;

.field private final mIntentFilter:Landroid/content/IntentFilter;

.field private mIsNotificationShowing:Z

.field private mIsOnboarded:Z

.field private mLastShownTimestamp:J

.field private final mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

.field private mTotalNotificationsShown:I

.field private final mWakeupNotificationFactory:Lcom/android/server/wifi/WakeupNotificationFactory;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/WakeupOnboarding;)Landroid/net/wifi/WifiContext;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mContext:Landroid/net/wifi/WifiContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/WakeupOnboarding;)Lcom/android/server/wifi/FrameworkFacade;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsOnboarded(Lcom/android/server/wifi/WakeupOnboarding;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mIsOnboarded:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTotalNotificationsShown(Lcom/android/server/wifi/WakeupOnboarding;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mTotalNotificationsShown:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmIsOnboarded(Lcom/android/server/wifi/WakeupOnboarding;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WakeupOnboarding;->mIsOnboarded:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTotalNotificationsShown(Lcom/android/server/wifi/WakeupOnboarding;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WakeupOnboarding;->mTotalNotificationsShown:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mdismissNotification(Lcom/android/server/wifi/WakeupOnboarding;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WakeupOnboarding;->dismissNotification(Z)V

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiConfigManager;Landroid/os/Handler;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WakeupNotificationFactory;Lcom/android/server/wifi/WifiNotificationManager;)V
    .registers 9

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 65
    iput-wide v0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mLastShownTimestamp:J

    .line 68
    new-instance v0, Lcom/android/server/wifi/WakeupOnboarding$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WakeupOnboarding$1;-><init>(Lcom/android/server/wifi/WakeupOnboarding;)V

    iput-object v0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 100
    iput-object p1, p0, Lcom/android/server/wifi/WakeupOnboarding;->mContext:Landroid/net/wifi/WifiContext;

    .line 101
    iput-object p2, p0, Lcom/android/server/wifi/WakeupOnboarding;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 102
    iput-object p3, p0, Lcom/android/server/wifi/WakeupOnboarding;->mHandler:Landroid/os/Handler;

    .line 103
    iput-object p4, p0, Lcom/android/server/wifi/WakeupOnboarding;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 104
    iput-object p5, p0, Lcom/android/server/wifi/WakeupOnboarding;->mWakeupNotificationFactory:Lcom/android/server/wifi/WakeupNotificationFactory;

    .line 105
    iput-object p6, p0, Lcom/android/server/wifi/WakeupOnboarding;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    .line 107
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WakeupOnboarding;->mIntentFilter:Landroid/content/IntentFilter;

    .line 108
    const-string p0, "com.android.server.wifi.wakeup.TURN_OFF_WIFI_WAKE"

    invoke-virtual {p1, p0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 109
    const-string p0, "com.android.server.wifi.wakeup.DISMISS_NOTIFICATION"

    invoke-virtual {p1, p0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 110
    const-string p0, "com.android.server.wifi.wakeup.OPEN_WIFI_PREFERENCES"

    invoke-virtual {p1, p0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-void
.end method

.method private dismissNotification(Z)V
    .registers 3

    .line 168
    iget-boolean v0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mIsNotificationShowing:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    if-eqz p1, :cond_a

    .line 173
    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupOnboarding;->setOnboarded()V

    .line 176
    :cond_a
    iget-object p1, p0, Lcom/android/server/wifi/WakeupOnboarding;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiContext;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 177
    iget-object p1, p0, Lcom/android/server/wifi/WakeupOnboarding;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    const/16 v0, 0x2b

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiNotificationManager;->cancel(I)V

    const/4 p1, 0x0

    .line 178
    iput-boolean p1, p0, Lcom/android/server/wifi/WakeupOnboarding;->mIsNotificationShowing:Z

    return-void
.end method

.method private incrementTotalNotificationsShown()V
    .registers 3

    .line 145
    iget v0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mTotalNotificationsShown:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mTotalNotificationsShown:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_d

    .line 147
    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupOnboarding;->setOnboarded()V

    return-void

    .line 149
    :cond_d
    iget-object p0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return-void
.end method

.method private shouldShowNotification(J)Z
    .registers 9

    .line 154
    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupOnboarding;->isOnboarded()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_20

    iget-boolean v0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mIsNotificationShowing:Z

    if-eqz v0, :cond_c

    goto :goto_20

    .line 158
    :cond_c
    iget-wide v2, p0, Lcom/android/server/wifi/WakeupOnboarding;->mLastShownTimestamp:J

    const-wide/16 v4, -0x1

    cmp-long p0, v2, v4

    if-eqz p0, :cond_1e

    sub-long/2addr p1, v2

    const-wide/32 v2, 0x5265c00

    cmp-long p0, p1, v2

    if-lez p0, :cond_1d

    goto :goto_1e

    :cond_1d
    return v1

    :cond_1e
    :goto_1e
    const/4 p0, 0x1

    return p0

    :cond_20
    :goto_20
    return v1
.end method


# virtual methods
.method public getIsOnboadedDataSource()Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;
    .registers 3

    .line 193
    new-instance v0, Lcom/android/server/wifi/WakeupOnboarding$IsOnboardedDataSource;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/WakeupOnboarding$IsOnboardedDataSource;-><init>(Lcom/android/server/wifi/WakeupOnboarding;Lcom/android/server/wifi/WakeupOnboarding-IA;)V

    return-object v0
.end method

.method public getNotificationsDataSource()Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;
    .registers 3

    .line 198
    new-instance v0, Lcom/android/server/wifi/WakeupOnboarding$NotificationsDataSource;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/WakeupOnboarding$NotificationsDataSource;-><init>(Lcom/android/server/wifi/WakeupOnboarding;Lcom/android/server/wifi/WakeupOnboarding-IA;)V

    return-object v0
.end method

.method public isOnboarded()Z
    .registers 1

    .line 115
    iget-boolean p0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mIsOnboarded:Z

    return p0
.end method

.method public maybeShowNotification()V
    .registers 3

    .line 120
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/android/server/wifi/WakeupOnboarding;->maybeShowNotification(J)V

    return-void
.end method

.method maybeShowNotification(J)V
    .registers 6

    .line 125
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WakeupOnboarding;->shouldShowNotification(J)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 128
    :cond_7
    const-string v0, "WakeupOnboarding"

    const-string v1, "Showing onboarding notification."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    invoke-direct {p0}, Lcom/android/server/wifi/WakeupOnboarding;->incrementTotalNotificationsShown()V

    const/4 v0, 0x1

    .line 131
    iput-boolean v0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mIsNotificationShowing:Z

    .line 132
    iput-wide p1, p0, Lcom/android/server/wifi/WakeupOnboarding;->mLastShownTimestamp:J

    .line 134
    iget-object p1, p0, Lcom/android/server/wifi/WakeupOnboarding;->mContext:Landroid/net/wifi/WifiContext;

    iget-object p2, p0, Lcom/android/server/wifi/WakeupOnboarding;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    iget-object v0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mIntentFilter:Landroid/content/IntentFilter;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/android/server/wifi/WakeupOnboarding;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 136
    iget-object p1, p0, Lcom/android/server/wifi/WakeupOnboarding;->mNotificationManager:Lcom/android/server/wifi/WifiNotificationManager;

    iget-object p0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mWakeupNotificationFactory:Lcom/android/server/wifi/WakeupNotificationFactory;

    .line 137
    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupNotificationFactory;->createOnboardingNotification()Landroid/app/Notification;

    move-result-object p0

    const/16 p2, 0x2b

    .line 136
    invoke-virtual {p1, p2, p0}, Lcom/android/server/wifi/WifiNotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method public onStop()V
    .registers 2

    const/4 v0, 0x0

    .line 164
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WakeupOnboarding;->dismissNotification(Z)V

    return-void
.end method

.method public setOnboarded()V
    .registers 3

    .line 183
    iget-boolean v0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mIsOnboarded:Z

    if-eqz v0, :cond_5

    return-void

    .line 186
    :cond_5
    const-string v0, "WakeupOnboarding"

    const-string v1, "Setting user as onboarded."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 187
    iput-boolean v0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mIsOnboarded:Z

    .line 188
    iget-object p0, p0, Lcom/android/server/wifi/WakeupOnboarding;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return-void
.end method
