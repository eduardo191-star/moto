.class public final Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;
.super Ljava/lang/Object;
.source "SafetyCenterDataChangeNotifier.java"


# instance fields
.field private final mSafetyCenterListeners:Lcom/android/safetycenter/SafetyCenterListeners;

.field private final mSafetyCenterNotificationSender:Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;


# direct methods
.method constructor <init>(Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;Lcom/android/safetycenter/SafetyCenterListeners;)V
    .registers 3

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->mSafetyCenterNotificationSender:Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;

    .line 44
    iput-object p2, p0, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->mSafetyCenterListeners:Lcom/android/safetycenter/SafetyCenterListeners;

    return-void
.end method


# virtual methods
.method updateDataConsumers(Lcom/android/safetycenter/UserProfileGroup;)V
    .registers 3

    .line 55
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->mSafetyCenterNotificationSender:Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;

    invoke-virtual {v0, p1}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->updateNotifications(Lcom/android/safetycenter/UserProfileGroup;)V

    .line 56
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->mSafetyCenterListeners:Lcom/android/safetycenter/SafetyCenterListeners;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/SafetyCenterListeners;->deliverDataForUserProfileGroup(Lcom/android/safetycenter/UserProfileGroup;)V

    return-void
.end method

.method public updateDataConsumers(Lcom/android/safetycenter/UserProfileGroup;I)V
    .registers 4

    .line 49
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->mSafetyCenterNotificationSender:Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;

    invoke-virtual {v0, p2}, Lcom/android/safetycenter/notifications/SafetyCenterNotificationSender;->updateNotifications(I)V

    .line 50
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->mSafetyCenterListeners:Lcom/android/safetycenter/SafetyCenterListeners;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/SafetyCenterListeners;->deliverDataForUserProfileGroup(Lcom/android/safetycenter/UserProfileGroup;)V

    return-void
.end method

.method updateDataConsumers(Ljava/util/List;)V
    .registers 4

    const/4 v0, 0x0

    .line 61
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_13

    .line 62
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/safetycenter/UserProfileGroup;

    invoke-virtual {p0, v1}, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->updateDataConsumers(Lcom/android/safetycenter/UserProfileGroup;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_13
    return-void
.end method
