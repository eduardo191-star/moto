.class Lcom/android/internal/telephony/data/DataRetryManager$4;
.super Landroid/content/BroadcastReceiver;
.source "DataRetryManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/internal/telephony/data/DataRetryManager;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Landroid/util/SparseArray;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/DataRetryManager$DataRetryManagerCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/data/DataRetryManager;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/data/DataRetryManager;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1084
    iput-object p1, p0, Lcom/android/internal/telephony/data/DataRetryManager$4;->this$0:Lcom/android/internal/telephony/data/DataRetryManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 1087
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.android.internal.telephony.data.ACTION_RETRY"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    .line 1088
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataRetryManager$4;->this$0:Lcom/android/internal/telephony/data/DataRetryManager;

    const-string p1, "extra_retry_hashcode"

    const/4 v0, -0x1

    .line 1089
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 1088
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataRetryManager;->-$$Nest$monAlarmIntentRetry(Lcom/android/internal/telephony/data/DataRetryManager;I)V

    :cond_18
    return-void
.end method
