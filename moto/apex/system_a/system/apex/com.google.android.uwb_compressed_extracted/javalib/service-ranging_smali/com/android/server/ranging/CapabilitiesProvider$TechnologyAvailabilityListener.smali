.class public Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;
.super Ljava/lang/Object;
.source "CapabilitiesProvider.java"


# instance fields
.field private final mTechnology:Lcom/android/server/ranging/RangingTechnology;

.field final synthetic this$0:Lcom/android/server/ranging/CapabilitiesProvider;


# direct methods
.method constructor <init>(Lcom/android/server/ranging/CapabilitiesProvider;Lcom/android/server/ranging/RangingTechnology;)V
    .registers 3

    .line 143
    iput-object p1, p0, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->this$0:Lcom/android/server/ranging/CapabilitiesProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    iput-object p2, p0, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->mTechnology:Lcom/android/server/ranging/RangingTechnology;

    return-void
.end method


# virtual methods
.method public onAvailabilityChange(II)V
    .registers 7

    .line 151
    iget-object p2, p0, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->this$0:Lcom/android/server/ranging/CapabilitiesProvider;

    monitor-enter p2

    .line 152
    :try_start_3
    iget-object v0, p0, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->this$0:Lcom/android/server/ranging/CapabilitiesProvider;

    invoke-static {v0}, Lcom/android/server/ranging/CapabilitiesProvider;->-$$Nest$mqueryAdaptersForCapabilities(Lcom/android/server/ranging/CapabilitiesProvider;)Landroid/ranging/RangingCapabilities$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->mTechnology:Lcom/android/server/ranging/RangingTechnology;

    .line 153
    invoke-virtual {v2}, Lcom/android/server/ranging/RangingTechnology;->getValue()I

    move-result v2

    invoke-virtual {v1, v2, p1}, Landroid/ranging/RangingCapabilities$Builder;->addAvailability(II)Landroid/ranging/RangingCapabilities$Builder;

    move-result-object p1

    .line 154
    invoke-virtual {p1}, Landroid/ranging/RangingCapabilities$Builder;->build()Landroid/ranging/RangingCapabilities;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/server/ranging/CapabilitiesProvider;->-$$Nest$fputmCachedCapabilities(Lcom/android/server/ranging/CapabilitiesProvider;Landroid/ranging/RangingCapabilities;)V

    .line 155
    iget-object p1, p0, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->this$0:Lcom/android/server/ranging/CapabilitiesProvider;

    invoke-static {p1}, Lcom/android/server/ranging/CapabilitiesProvider;->-$$Nest$fgetmCallbacks(Lcom/android/server/ranging/CapabilitiesProvider;)Landroid/os/RemoteCallbackList;

    move-result-object p1

    monitor-enter p1
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_6f

    .line 156
    :try_start_21
    iget-object v0, p0, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->this$0:Lcom/android/server/ranging/CapabilitiesProvider;

    invoke-static {v0}, Lcom/android/server/ranging/CapabilitiesProvider;->-$$Nest$fgetmCallbacks(Lcom/android/server/ranging/CapabilitiesProvider;)Landroid/os/RemoteCallbackList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_45

    .line 167
    :goto_2b
    iget-object v1, p0, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->this$0:Lcom/android/server/ranging/CapabilitiesProvider;

    if-lez v0, :cond_65

    add-int/lit8 v0, v0, -0x1

    .line 160
    :try_start_31
    invoke-static {v1}, Lcom/android/server/ranging/CapabilitiesProvider;->-$$Nest$fgetmCallbacks(Lcom/android/server/ranging/CapabilitiesProvider;)Landroid/os/RemoteCallbackList;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Landroid/ranging/IRangingCapabilitiesCallback;

    iget-object v2, p0, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->this$0:Lcom/android/server/ranging/CapabilitiesProvider;

    invoke-static {v2}, Lcom/android/server/ranging/CapabilitiesProvider;->-$$Nest$fgetmCachedCapabilities(Lcom/android/server/ranging/CapabilitiesProvider;)Landroid/ranging/RangingCapabilities;

    move-result-object v2

    .line 161
    invoke-interface {v1, v2}, Landroid/ranging/IRangingCapabilitiesCallback;->onRangingCapabilities(Landroid/ranging/RangingCapabilities;)V
    :try_end_44
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_44} :catch_47
    .catchall {:try_start_31 .. :try_end_44} :catchall_45

    goto :goto_2b

    :catchall_45
    move-exception p0

    goto :goto_71

    .line 163
    :catch_47
    :try_start_47
    invoke-static {}, Lcom/android/server/ranging/CapabilitiesProvider;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to notify callback "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " of availability change"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2b

    .line 167
    :cond_65
    invoke-static {v1}, Lcom/android/server/ranging/CapabilitiesProvider;->-$$Nest$fgetmCallbacks(Lcom/android/server/ranging/CapabilitiesProvider;)Landroid/os/RemoteCallbackList;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 168
    monitor-exit p1
    :try_end_6d
    .catchall {:try_start_47 .. :try_end_6d} :catchall_45

    .line 169
    :try_start_6d
    monitor-exit p2
    :try_end_6e
    .catchall {:try_start_6d .. :try_end_6e} :catchall_6f

    return-void

    :catchall_6f
    move-exception p0

    goto :goto_73

    .line 168
    :goto_71
    :try_start_71
    monitor-exit p1
    :try_end_72
    .catchall {:try_start_71 .. :try_end_72} :catchall_45

    :try_start_72
    throw p0

    .line 169
    :goto_73
    monitor-exit p2
    :try_end_74
    .catchall {:try_start_72 .. :try_end_74} :catchall_6f

    throw p0
.end method
