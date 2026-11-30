.class public final Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;
.super Ljava/lang/Object;
.source "SafetyCenterNotificationChannels.java"


# instance fields
.field private final mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;


# direct methods
.method public constructor <init>(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)V
    .registers 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    return-void
.end method

.method private createAllChannelsWithoutCallingIdentity(Landroid/app/NotificationManager;)V
    .registers 5

    .line 186
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 188
    :try_start_4
    invoke-direct {p0}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getChannelGroupDefinition()Landroid/app/NotificationChannelGroup;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/app/NotificationManager;->createNotificationChannelGroup(Landroid/app/NotificationChannelGroup;)V

    .line 189
    invoke-direct {p0}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getInformationChannelDefinition()Landroid/app/NotificationChannel;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 190
    invoke-direct {p0}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getRecommendationChannelDefinition()Landroid/app/NotificationChannel;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 191
    invoke-direct {p0}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getCriticalWarningChannelDefinition()Landroid/app/NotificationChannel;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    :try_end_20
    .catchall {:try_start_4 .. :try_end_20} :catchall_24

    .line 193
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_24
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 194
    throw p0
.end method

.method private getChannelGroupDefinition()Landroid/app/NotificationChannelGroup;
    .registers 3

    .line 209
    new-instance v0, Landroid/app/NotificationChannelGroup;

    const-string v1, "notification_channel_group_name"

    .line 210
    invoke-direct {p0, v1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "safety_center_channels"

    invoke-direct {v0, v1, p0}, Landroid/app/NotificationChannelGroup;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private getChannelIdForIssue(Landroid/safetycenter/SafetySourceIssue;)Ljava/lang/String;
    .registers 6

    .line 155
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result p0

    const/16 v0, 0x64

    const/4 v1, 0x0

    .line 156
    const-string v2, "SafetyCenterNC"

    if-eq p0, v0, :cond_3a

    const/16 v0, 0xc8

    if-eq p0, v0, :cond_37

    const/16 v0, 0x12c

    if-eq p0, v0, :cond_34

    const/16 v0, 0x190

    if-eq p0, v0, :cond_31

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected SafetySourceData.SeverityLevel: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", for issue: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 162
    :cond_31
    const-string p0, "safety_center_critical_warning"

    return-object p0

    .line 160
    :cond_34
    const-string p0, "safety_center_recommendation"

    return-object p0

    .line 158
    :cond_37
    const-string p0, "safety_center_information"

    return-object p0

    .line 164
    :cond_3a
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "SafetySourceData.SeverityLevel is unspecified for issue: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method static getContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;
    .registers 7

    .line 78
    const-string v0, "Could not create Context as user id: "

    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    const/4 v3, 0x0

    .line 80
    :try_start_7
    invoke-virtual {p0, p1, v3}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_b} :catch_11
    .catchall {:try_start_7 .. :try_end_b} :catchall_f

    .line 85
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_2c

    :catch_11
    move-exception p0

    .line 82
    :try_start_12
    const-string v3, "SafetyCenterNC"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_27
    .catchall {:try_start_12 .. :try_end_27} :catchall_f

    .line 85
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return-object p0

    :goto_2c
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 86
    throw p0
.end method

.method private getCriticalWarningChannelDefinition()Landroid/app/NotificationChannel;
    .registers 4

    .line 236
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "notification_channel_name_critical_warning"

    .line 239
    invoke-direct {p0, v1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x4

    const-string v2, "safety_center_critical_warning"

    invoke-direct {v0, v2, p0, v1}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 241
    const-string p0, "safety_center_channels"

    invoke-virtual {v0, p0}, Landroid/app/NotificationChannel;->setGroup(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 242
    invoke-virtual {v0, p0}, Landroid/app/NotificationChannel;->setBlockable(Z)V

    return-object v0
.end method

.method private getInformationChannelDefinition()Landroid/app/NotificationChannel;
    .registers 4

    .line 214
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "notification_channel_name_information"

    .line 217
    invoke-direct {p0, v1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x2

    const-string v2, "safety_center_information"

    invoke-direct {v0, v2, p0, v1}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 219
    const-string p0, "safety_center_channels"

    invoke-virtual {v0, p0}, Landroid/app/NotificationChannel;->setGroup(Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 220
    invoke-virtual {v0, p0}, Landroid/app/NotificationChannel;->setBlockable(Z)V

    return-object v0
.end method

.method static getNotificationManagerForUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/app/NotificationManager;
    .registers 4

    .line 61
    invoke-static {p0, p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_f

    .line 64
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    goto :goto_10

    :cond_f
    const/4 p0, 0x0

    :goto_10
    if-nez p0, :cond_29

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Could not retrieve NotificationManager for user id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 70
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 67
    const-string v0, "SafetyCenterNC"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_29
    return-object p0
.end method

.method private getRecommendationChannelDefinition()Landroid/app/NotificationChannel;
    .registers 4

    .line 225
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "notification_channel_name_recommendation"

    .line 228
    invoke-direct {p0, v1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x3

    const-string v2, "safety_center_recommendation"

    invoke-direct {v0, v2, p0, v1}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 230
    const-string p0, "safety_center_channels"

    invoke-virtual {v0, p0}, Landroid/app/NotificationChannel;->setGroup(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 231
    invoke-virtual {v0, p0}, Landroid/app/NotificationChannel;->setBlockable(Z)V

    return-object v0
.end method

.method private getString(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 247
    iget-object p0, p0, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public createAllChannelsForAllUsers(Landroid/content/Context;)V
    .registers 5

    .line 109
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getNotificationsEnabled()Z

    move-result v0

    if-nez v0, :cond_e

    .line 111
    const-string p0, "SafetyCenterNC"

    const-string p1, "Not creating notification channels because Safety Center notifications are disabled"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 118
    :cond_e
    invoke-static {p1}, Lcom/android/permission/util/UserUtils;->getUserHandles(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 119
    :goto_13
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_25

    .line 120
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    invoke-virtual {p0, p1, v2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->createAllChannelsForUser(Landroid/content/Context;Landroid/os/UserHandle;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    :cond_25
    return-void
.end method

.method public createAllChannelsForUser(Landroid/content/Context;Landroid/os/UserHandle;)V
    .registers 5

    .line 129
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getNotificationsEnabled()Z

    move-result v0

    const-string v1, "SafetyCenterNC"

    if-nez v0, :cond_e

    .line 131
    const-string p0, "Not creating notification channels because Safety Center notifications are disabled"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 138
    :cond_e
    invoke-static {p1, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getNotificationManagerForUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/app/NotificationManager;

    move-result-object p1

    if-nez p1, :cond_15

    return-void

    .line 144
    :cond_15
    :try_start_15
    invoke-direct {p0, p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->createAllChannelsWithoutCallingIdentity(Landroid/app/NotificationManager;)V
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception p0

    .line 146
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Error creating notification channels for user id: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 148
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 146
    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method getCreatedChannelId(Landroid/app/NotificationManager;Landroid/safetycenter/SafetySourceIssue;)Ljava/lang/String;
    .registers 3

    .line 96
    :try_start_0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->createAllChannelsWithoutCallingIdentity(Landroid/app/NotificationManager;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_8

    .line 101
    invoke-direct {p0, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationChannels;->getChannelIdForIssue(Landroid/safetycenter/SafetySourceIssue;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_8
    move-exception p0

    .line 98
    const-string p1, "SafetyCenterNC"

    const-string p2, "Unable to create notification channels"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method
