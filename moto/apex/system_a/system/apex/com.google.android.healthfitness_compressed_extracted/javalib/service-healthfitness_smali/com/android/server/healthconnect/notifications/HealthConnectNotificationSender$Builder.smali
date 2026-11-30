.class public final Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mChannelGroupId:Ljava/lang/String;

.field public mChannelGroupNameResource:Ljava/lang/String;

.field public mChannelId:Ljava/lang/String;

.field public mChannelNameResource:Ljava/lang/String;

.field public mContext:Landroid/content/Context;

.field public mFixedNotificationId:I

.field public mIsEnabled:Z

.field public mNotificationTag:Ljava/lang/String;

.field public mResourcesContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mIsEnabled:Z

    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final build()Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_60

    .line 5
    .line 6
    iget-object v2, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mResourcesContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 7
    .line 8
    if-eqz v2, :cond_5a

    .line 9
    .line 10
    iget-object v3, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mNotificationTag:Ljava/lang/String;

    .line 11
    .line 12
    if-eqz v3, :cond_54

    .line 13
    .line 14
    iget-object v4, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelId:Ljava/lang/String;

    .line 15
    .line 16
    if-eqz v4, :cond_4e

    .line 17
    .line 18
    iget-object v5, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelGroupId:Ljava/lang/String;

    .line 19
    .line 20
    if-eqz v5, :cond_48

    .line 21
    .line 22
    iget-object v6, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelNameResource:Ljava/lang/String;

    .line 23
    .line 24
    if-eqz v6, :cond_42

    .line 25
    .line 26
    iget-object v7, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelGroupNameResource:Ljava/lang/String;

    .line 27
    .line 28
    if-eqz v7, :cond_3c

    .line 29
    .line 30
    new-instance v1, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 31
    .line 32
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 33
    .line 34
    .line 35
    iput-object v0, v1, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mContext:Landroid/content/Context;

    .line 36
    .line 37
    iput-object v2, v1, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mResourcesContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 38
    .line 39
    iget v0, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mFixedNotificationId:I

    .line 40
    .line 41
    iput v0, v1, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mFixedNotificationId:I

    .line 42
    .line 43
    iput-object v3, v1, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mNotificationTag:Ljava/lang/String;

    .line 44
    .line 45
    iput-object v4, v1, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mChannelId:Ljava/lang/String;

    .line 46
    .line 47
    iput-object v5, v1, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mChannelGroupId:Ljava/lang/String;

    .line 48
    .line 49
    iput-object v6, v1, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mChannelNameResource:Ljava/lang/String;

    .line 50
    .line 51
    iput-object v7, v1, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mChannelGroupNameResource:Ljava/lang/String;

    .line 52
    .line 53
    iget-boolean p0, p0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mIsEnabled:Z

    .line 54
    .line 55
    iput-boolean p0, v1, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mIsEnabled:Z

    .line 56
    .line 57
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 58
    .line 59
    .line 60
    return-object v1

    .line 61
    :cond_3c
    const-string p0, "mChannelGroupName cannot be null"

    .line 62
    .line 63
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    return-object v1

    .line 67
    :cond_42
    const-string p0, "mChannelName cannot be null"

    .line 68
    .line 69
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    return-object v1

    .line 73
    :cond_48
    const-string p0, "mChannelGroupId cannot be null"

    .line 74
    .line 75
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    return-object v1

    .line 79
    :cond_4e
    const-string p0, "mChannelId cannot be null"

    .line 80
    .line 81
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    return-object v1

    .line 85
    :cond_54
    const-string p0, "mNotificationTag cannot be null"

    .line 86
    .line 87
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    return-object v1

    .line 91
    :cond_5a
    const-string p0, "mResourcesContext cannot be null"

    .line 92
    .line 93
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    return-object v1

    .line 97
    :cond_60
    const-string p0, "mContext cannot be null"

    .line 98
    .line 99
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    return-object v1
.end method
