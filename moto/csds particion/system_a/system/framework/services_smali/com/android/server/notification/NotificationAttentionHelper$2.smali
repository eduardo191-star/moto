.class Lcom/android/server/notification/NotificationAttentionHelper$2;
.super Ljava/lang/Thread;
.source "NotificationAttentionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/notification/NotificationAttentionHelper;->playInCallNotification()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/notification/NotificationAttentionHelper;


# direct methods
.method constructor <init>(Lcom/android/server/notification/NotificationAttentionHelper;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/notification/NotificationAttentionHelper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 786
    iput-object p1, p0, Lcom/android/server/notification/NotificationAttentionHelper$2;->this$0:Lcom/android/server/notification/NotificationAttentionHelper;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 789
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 791
    .local v0, "identity":J
    :try_start_4
    iget-object v2, p0, Lcom/android/server/notification/NotificationAttentionHelper$2;->this$0:Lcom/android/server/notification/NotificationAttentionHelper;

    invoke-static {v2}, Lcom/android/server/notification/NotificationAttentionHelper;->-$$Nest$fgetmAudioManager(Lcom/android/server/notification/NotificationAttentionHelper;)Landroid/media/AudioManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/AudioManager;->getRingtonePlayer()Landroid/media/IRingtonePlayer;

    move-result-object v2

    .line 792
    .local v2, "player":Landroid/media/IRingtonePlayer;
    if-eqz v2, :cond_4d

    .line 793
    iget-object v3, p0, Lcom/android/server/notification/NotificationAttentionHelper$2;->this$0:Lcom/android/server/notification/NotificationAttentionHelper;

    invoke-static {v3}, Lcom/android/server/notification/NotificationAttentionHelper;->-$$Nest$fgetmCallNotificationToken(Lcom/android/server/notification/NotificationAttentionHelper;)Landroid/os/Binder;

    move-result-object v3

    if-eqz v3, :cond_26

    .line 794
    iget-object v3, p0, Lcom/android/server/notification/NotificationAttentionHelper$2;->this$0:Lcom/android/server/notification/NotificationAttentionHelper;

    invoke-static {v3}, Lcom/android/server/notification/NotificationAttentionHelper;->-$$Nest$fgetmCallNotificationToken(Lcom/android/server/notification/NotificationAttentionHelper;)Landroid/os/Binder;

    move-result-object v3

    invoke-interface {v2, v3}, Landroid/media/IRingtonePlayer;->stop(Landroid/os/IBinder;)V

    goto :goto_26

    .line 804
    .end local v2    # "player":Landroid/media/IRingtonePlayer;
    :catchall_22
    move-exception v2

    goto :goto_6c

    .line 801
    :catch_24
    move-exception v2

    goto :goto_52

    .line 796
    .restart local v2    # "player":Landroid/media/IRingtonePlayer;
    :cond_26
    :goto_26
    iget-object v3, p0, Lcom/android/server/notification/NotificationAttentionHelper$2;->this$0:Lcom/android/server/notification/NotificationAttentionHelper;

    new-instance v4, Landroid/os/Binder;

    invoke-direct {v4}, Landroid/os/Binder;-><init>()V

    invoke-static {v3, v4}, Lcom/android/server/notification/NotificationAttentionHelper;->-$$Nest$fputmCallNotificationToken(Lcom/android/server/notification/NotificationAttentionHelper;Landroid/os/Binder;)V

    .line 797
    iget-object v3, p0, Lcom/android/server/notification/NotificationAttentionHelper$2;->this$0:Lcom/android/server/notification/NotificationAttentionHelper;

    invoke-static {v3}, Lcom/android/server/notification/NotificationAttentionHelper;->-$$Nest$fgetmCallNotificationToken(Lcom/android/server/notification/NotificationAttentionHelper;)Landroid/os/Binder;

    move-result-object v4

    iget-object v3, p0, Lcom/android/server/notification/NotificationAttentionHelper$2;->this$0:Lcom/android/server/notification/NotificationAttentionHelper;

    invoke-static {v3}, Lcom/android/server/notification/NotificationAttentionHelper;->-$$Nest$fgetmInCallNotificationUri(Lcom/android/server/notification/NotificationAttentionHelper;)Landroid/net/Uri;

    move-result-object v5

    iget-object v3, p0, Lcom/android/server/notification/NotificationAttentionHelper$2;->this$0:Lcom/android/server/notification/NotificationAttentionHelper;

    invoke-static {v3}, Lcom/android/server/notification/NotificationAttentionHelper;->-$$Nest$fgetmInCallNotificationAudioAttributes(Lcom/android/server/notification/NotificationAttentionHelper;)Landroid/media/AudioAttributes;

    move-result-object v6

    iget-object v3, p0, Lcom/android/server/notification/NotificationAttentionHelper$2;->this$0:Lcom/android/server/notification/NotificationAttentionHelper;

    invoke-static {v3}, Lcom/android/server/notification/NotificationAttentionHelper;->-$$Nest$fgetmInCallNotificationVolume(Lcom/android/server/notification/NotificationAttentionHelper;)F

    move-result v7

    const/4 v8, 0x0

    move-object v3, v2

    invoke-interface/range {v3 .. v8}, Landroid/media/IRingtonePlayer;->play(Landroid/os/IBinder;Landroid/net/Uri;Landroid/media/AudioAttributes;FZ)V
    :try_end_4d
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4d} :catch_24
    .catchall {:try_start_4 .. :try_end_4d} :catchall_22

    .line 804
    .end local v2    # "player":Landroid/media/IRingtonePlayer;
    :cond_4d
    nop

    :goto_4e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 805
    goto :goto_6b

    .line 801
    :goto_52
    nop

    .line 802
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_53
    const-string v3, "NotifAttentionHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed playInCallNotification: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_69
    .catchall {:try_start_53 .. :try_end_69} :catchall_22

    .line 804
    nop

    .end local v2    # "e":Landroid/os/RemoteException;
    goto :goto_4e

    .line 806
    :goto_6b
    return-void

    .line 804
    :goto_6c
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 805
    throw v2
.end method
