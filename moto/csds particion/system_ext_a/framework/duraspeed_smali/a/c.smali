.class public La/c;
.super Landroid/service/notification/INotificationListener$Stub;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# instance fields
.field private a:La/a;


# direct methods
.method public constructor <init>(La/a;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Landroid/service/notification/INotificationListener$Stub;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, La/c;->a:La/a;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public onActionClicked(Ljava/lang/String;Landroid/app/Notification$Action;I)V
    .registers 4

    .line 1
    return-void
.end method

.method public onAllowedAdjustmentsChanged()V
    .registers 1

    .line 1
    return-void
.end method

.method public onInterruptionFilterChanged(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1
    return-void
.end method

.method public onListenerConnected(Landroid/service/notification/NotificationRankingUpdate;)V
    .registers 2

    .line 1
    return-void
.end method

.method public onListenerHintsChanged(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1
    return-void
.end method

.method public onNotificationChannelGroupModification(Ljava/lang/String;Landroid/os/UserHandle;Landroid/app/NotificationChannelGroup;I)V
    .registers 5

    .line 1
    return-void
.end method

.method public onNotificationChannelModification(Ljava/lang/String;Landroid/os/UserHandle;Landroid/app/NotificationChannel;I)V
    .registers 5

    .line 1
    return-void
.end method

.method public onNotificationClicked(Ljava/lang/String;)V
    .registers 2

    .line 1
    return-void
.end method

.method public onNotificationDirectReply(Ljava/lang/String;)V
    .registers 2

    .line 1
    return-void
.end method

.method public onNotificationEnqueuedWithChannel(Landroid/service/notification/IStatusBarNotificationHolder;Landroid/app/NotificationChannel;Landroid/service/notification/NotificationRankingUpdate;)V
    .registers 4

    .line 1
    return-void
.end method

.method public onNotificationExpansionChanged(Ljava/lang/String;ZZ)V
    .registers 4

    .line 1
    return-void
.end method

.method public onNotificationFeedbackReceived(Ljava/lang/String;Landroid/service/notification/NotificationRankingUpdate;Landroid/os/Bundle;)V
    .registers 4

    .line 1
    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/IStatusBarNotificationHolder;Landroid/service/notification/NotificationRankingUpdate;)V
    .registers 5

    .line 1
    :try_start_0
    invoke-interface {p1}, Landroid/service/notification/IStatusBarNotificationHolder;->get()Landroid/service/notification/StatusBarNotification;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    if-eqz p1, :cond_1e

    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p2

    .line 11
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    iget-object v0, p1, Landroid/app/Notification;->category:Ljava/lang/String;

    .line 16
    .line 17
    iget p1, p1, Landroid/app/Notification;->priority:I

    .line 18
    .line 19
    const/4 v1, 0x1

    .line 20
    if-eq p1, v1, :cond_17

    .line 21
    .line 22
    if-eqz v0, :cond_1e

    .line 23
    .line 24
    :cond_17
    iget-object p1, p0, La/c;->a:La/a;

    .line 25
    .line 26
    if-eqz p1, :cond_1e

    .line 27
    .line 28
    invoke-interface {p1, p2}, La/a;->a(Ljava/lang/String;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_1e} :catch_1f

    .line 29
    .line 30
    .line 31
    :cond_1e
    return-void

    .line 32
    :catch_1f
    const-string p1, "onNotificationPosted: Error receiving StatusBarNotification"

    .line 33
    .line 34
    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method public onNotificationRankingUpdate(Landroid/service/notification/NotificationRankingUpdate;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1
    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/IStatusBarNotificationHolder;Landroid/service/notification/NotificationRankingUpdate;Landroid/service/notification/NotificationStats;I)V
    .registers 5

    .line 1
    return-void
.end method

.method public onNotificationSnoozedUntilContext(Landroid/service/notification/IStatusBarNotificationHolder;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1
    return-void
.end method

.method public onNotificationVisibilityChanged(Ljava/lang/String;Z)V
    .registers 3

    .line 1
    return-void
.end method

.method public onNotificationsSeen(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1
    return-void
.end method

.method public onPanelHidden()V
    .registers 1

    .line 1
    return-void
.end method

.method public onPanelRevealed(I)V
    .registers 2

    .line 1
    return-void
.end method

.method public onStatusBarIconsBehaviorChanged(Z)V
    .registers 2

    .line 1
    return-void
.end method

.method public onSuggestedReplySent(Ljava/lang/String;Ljava/lang/CharSequence;I)V
    .registers 4

    .line 1
    return-void
.end method
