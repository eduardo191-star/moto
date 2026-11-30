.class Lcom/mediatek/internal/telephony/MtkServiceStateTracker$1;
.super Landroid/content/BroadcastReceiver;
.source "MtkServiceStateTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkServiceStateTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 223
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$1;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 226
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 227
    .local v0, "action":Ljava/lang/String;
    const-string v1, "com.mediatek.common.carrierexpress.operator_config_changed"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4b

    .line 230
    :try_start_c
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$1;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$1;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 231
    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;
    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$000(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->getOpFactory(Landroid/content/Context;)Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fputmTelephonyCustomizationFactory(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;)V

    .line 232
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$1;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$1;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetmTelephonyCustomizationFactory(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$1;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 233
    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;
    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$100(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;->makeServiceStateTrackerExt(Landroid/content/Context;)Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fputmServiceStateTrackerExt(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;)V

    .line 234
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$1;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    const-string v2, "mServiceStateTrackerExt reload success"

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_3f} :catch_40

    .line 238
    goto :goto_4b

    .line 235
    :catch_40
    move-exception v1

    .line 236
    .local v1, "e":Ljava/lang/Exception;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$1;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    const-string v3, "mServiceStateTrackerExt init fail"

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 237
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 241
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_4b
    :goto_4b
    return-void
.end method
