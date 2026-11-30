.class Lcom/android/server/wifi/coex/CoexManager$CoexOnSubscriptionsChangedListener;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "CoexManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/coex/CoexManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/coex/CoexManager;)V
    .registers 2

    .line 136
    iput-object p1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexOnSubscriptionsChangedListener;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSubscriptionsChanged()V
    .registers 8

    .line 140
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager$CoexOnSubscriptionsChangedListener;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {v0}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmSubscriptionManager(Lcom/android/server/wifi/coex/CoexManager;)Landroid/telephony/SubscriptionManager;

    move-result-object v0

    .line 141
    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getAvailableSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    .line 142
    iget-object v1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexOnSubscriptionsChangedListener;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {v1, v0}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$mupdateCarrierConfigs(Lcom/android/server/wifi/coex/CoexManager;Ljava/util/List;)Z

    .line 143
    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    if-eqz v0, :cond_2b

    .line 145
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiCarrierInfoManager$$ExternalSyntheticLambda3;-><init>()V

    .line 146
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 147
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/util/Set;

    .line 149
    :cond_2b
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager$CoexOnSubscriptionsChangedListener;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {v0}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/coex/CoexManager;)Z

    move-result v0

    const-string v2, "WifiCoexManager"

    if-eqz v0, :cond_46

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onSubscriptionsChanged called with subIds: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    :cond_46
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager$CoexOnSubscriptionsChangedListener;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {v0}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmTelephonyManagersAndCallbacks(Lcom/android/server/wifi/coex/CoexManager;)Ljava/util/List;

    move-result-object v0

    .line 154
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 155
    :cond_50
    :goto_50
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_82

    .line 156
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    .line 157
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Landroid/telephony/TelephonyManager;

    .line 158
    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Landroid/telephony/TelephonyCallback;

    .line 159
    invoke-virtual {v4}, Landroid/telephony/TelephonyManager;->getSubscriptionId()I

    move-result v5

    .line 160
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_50

    .line 162
    iget-object v6, p0, Lcom/android/server/wifi/coex/CoexManager$CoexOnSubscriptionsChangedListener;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {v6}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmCellChannelsPerSubId(Lcom/android/server/wifi/coex/CoexManager;)Landroid/util/SparseArray;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->remove(I)V

    .line 163
    invoke-virtual {v4, v3}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V

    .line 164
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_50

    .line 168
    :cond_82
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_86
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 169
    iget-object v3, p0, Lcom/android/server/wifi/coex/CoexManager$CoexOnSubscriptionsChangedListener;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {v3}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmDefaultTelephonyManager(Lcom/android/server/wifi/coex/CoexManager;)Landroid/telephony/TelephonyManager;

    move-result-object v3

    .line 170
    invoke-virtual {v3, v1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v3

    if-nez v3, :cond_b3

    .line 172
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Could not create TelephonyManager for subId: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    :cond_b3
    new-instance v4, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;

    iget-object v5, p0, Lcom/android/server/wifi/coex/CoexManager$CoexOnSubscriptionsChangedListener;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    const/4 v6, 0x0

    invoke-direct {v4, v5, v1, v6}, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;-><init>(Lcom/android/server/wifi/coex/CoexManager;ILcom/android/server/wifi/coex/CoexManager-IA;)V

    .line 175
    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    iget-object v5, p0, Lcom/android/server/wifi/coex/CoexManager$CoexOnSubscriptionsChangedListener;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {v5}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmCallbackHandler(Lcom/android/server/wifi/coex/CoexManager;)Landroid/os/Handler;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    invoke-virtual {v3, v1, v4}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 177
    iget-object v1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexOnSubscriptionsChangedListener;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {v1}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmTelephonyManagersAndCallbacks(Lcom/android/server/wifi/coex/CoexManager;)Ljava/util/List;

    move-result-object v1

    new-instance v5, Landroid/util/Pair;

    invoke-direct {v5, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_86

    :cond_d8
    return-void
.end method
