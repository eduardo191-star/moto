.class public final Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mAppIcon:Ljava/util/Optional;

.field public mContext:Landroid/content/Context;

.field public mHealthConnectNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

.field public mNotificationStateManager:Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;

.field public mNotificationUtils:Lcom/android/server/healthconnect/notifications/NotificationUtils;

.field public mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;


# virtual methods
.method public setNotificationSenderForTesting(Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mHealthConnectNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 2
    .line 3
    return-void
.end method
