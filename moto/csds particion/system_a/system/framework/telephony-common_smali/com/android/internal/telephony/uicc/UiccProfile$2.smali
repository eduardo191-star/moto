.class Lcom/android/internal/telephony/uicc/UiccProfile$2;
.super Landroid/content/BroadcastReceiver;
.source "UiccProfile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/uicc/UiccProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/uicc/UiccProfile;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/uicc/UiccProfile;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 192
    iput-object p1, p0, Lcom/android/internal/telephony/uicc/UiccProfile$2;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 195
    iget-object p1, p0, Lcom/android/internal/telephony/uicc/UiccProfile$2;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    iget-object p1, p1, Lcom/android/internal/telephony/uicc/UiccProfile;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 196
    :try_start_5
    iget-object p2, p0, Lcom/android/internal/telephony/uicc/UiccProfile$2;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    iget-object p2, p2, Lcom/android/internal/telephony/uicc/UiccProfile;->mContext:Landroid/content/Context;

    invoke-virtual {p2, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 197
    iget-object p2, p0, Lcom/android/internal/telephony/uicc/UiccProfile$2;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$fputmUserUnlockReceiverRegistered(Lcom/android/internal/telephony/uicc/UiccProfile;Z)V

    .line 198
    iget-object p0, p0, Lcom/android/internal/telephony/uicc/UiccProfile$2;->this$0:Lcom/android/internal/telephony/uicc/UiccProfile;

    invoke-static {p0}, Lcom/android/internal/telephony/uicc/UiccProfile;->-$$Nest$mshowCarrierAppNotificationsIfPossible(Lcom/android/internal/telephony/uicc/UiccProfile;)V

    .line 199
    monitor-exit p1

    return-void

    :catchall_19
    move-exception p0

    monitor-exit p1
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_19

    throw p0
.end method
