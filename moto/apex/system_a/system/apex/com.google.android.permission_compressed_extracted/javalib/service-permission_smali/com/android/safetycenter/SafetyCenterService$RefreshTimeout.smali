.class final Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;
.super Ljava/lang/Object;
.source "SafetyCenterService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/SafetyCenterService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "RefreshTimeout"
.end annotation


# instance fields
.field private final mRefreshBroadcastId:Ljava/lang/String;

.field private final mRefreshReason:I

.field private final mUserProfileGroup:Lcom/android/safetycenter/UserProfileGroup;

.field final synthetic this$0:Lcom/android/safetycenter/SafetyCenterService;


# direct methods
.method constructor <init>(Lcom/android/safetycenter/SafetyCenterService;Ljava/lang/String;ILcom/android/safetycenter/UserProfileGroup;)V
    .registers 5

    .line 971
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 972
    iput-object p2, p0, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;->mRefreshBroadcastId:Ljava/lang/String;

    .line 973
    iput p3, p0, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;->mRefreshReason:I

    .line 974
    iput-object p4, p0, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;->mUserProfileGroup:Lcom/android/safetycenter/UserProfileGroup;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 979
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v0

    monitor-enter v0

    .line 980
    :try_start_7
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterTimeouts(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterTimeouts;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/android/safetycenter/SafetyCenterTimeouts;->remove(Ljava/lang/Runnable;)V

    .line 981
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterRefreshTracker(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    move-result-object v1

    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;->mRefreshBroadcastId:Ljava/lang/String;

    .line 982
    invoke-virtual {v1, v2}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->timeoutRefresh(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v1

    if-nez v1, :cond_22

    .line 984
    monitor-exit v0

    return-void

    :catchall_20
    move-exception p0

    goto :goto_4e

    .line 986
    :cond_22
    iget v2, p0, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;->mRefreshReason:I

    invoke-static {v2}, Lcom/android/safetycenter/RefreshReasons;->isBackgroundRefresh(I)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    const/4 v3, 0x0

    .line 987
    :goto_2b
    invoke-virtual {v1}, Landroid/util/ArraySet;->size()I

    move-result v4
    :try_end_2f
    .catchall {:try_start_7 .. :try_end_2f} :catchall_20

    .line 991
    iget-object v5, p0, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    if-ge v3, v4, :cond_43

    .line 988
    :try_start_33
    invoke-static {v5}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataManager(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/data/SafetyCenterDataManager;

    move-result-object v4

    .line 989
    invoke-virtual {v1, v3}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/safetycenter/SafetySourceKey;

    .line 988
    invoke-virtual {v4, v5, v2}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->markSafetySourceRefreshTimedOut(Lcom/android/safetycenter/SafetySourceKey;Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    .line 991
    :cond_43
    invoke-static {v5}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataChangeNotifier(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    move-result-object v1

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;->mUserProfileGroup:Lcom/android/safetycenter/UserProfileGroup;

    invoke-virtual {v1, p0}, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->updateDataConsumers(Lcom/android/safetycenter/UserProfileGroup;)V

    .line 992
    monitor-exit v0

    return-void

    :goto_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_33 .. :try_end_4f} :catchall_20

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 997
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RefreshTimeout{mRefreshBroadcastId=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;->mRefreshBroadcastId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mUserProfileGroup="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$RefreshTimeout;->mUserProfileGroup:Lcom/android/safetycenter/UserProfileGroup;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
