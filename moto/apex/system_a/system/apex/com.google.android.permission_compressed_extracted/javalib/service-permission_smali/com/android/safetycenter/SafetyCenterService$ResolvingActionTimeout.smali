.class final Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;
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
    name = "ResolvingActionTimeout"
.end annotation


# instance fields
.field private final mSafetyCenterIssueActionId:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

.field private final mUserProfileGroup:Lcom/android/safetycenter/UserProfileGroup;

.field final synthetic this$0:Lcom/android/safetycenter/SafetyCenterService;


# direct methods
.method constructor <init>(Lcom/android/safetycenter/SafetyCenterService;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Lcom/android/safetycenter/UserProfileGroup;)V
    .registers 4

    .line 1015
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1016
    iput-object p2, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->mSafetyCenterIssueActionId:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    .line 1017
    iput-object p3, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->mUserProfileGroup:Lcom/android/safetycenter/UserProfileGroup;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1022
    const-string v0, "Resolving action timed out for: "

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmApiLock(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/ApiLock;

    move-result-object v1

    monitor-enter v1

    .line 1023
    :try_start_9
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterTimeouts(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterTimeouts;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/android/safetycenter/SafetyCenterTimeouts;->remove(Ljava/lang/Runnable;)V

    .line 1024
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataManager(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/data/SafetyCenterDataManager;

    move-result-object v2

    iget-object v3, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->mSafetyCenterIssueActionId:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    .line 1026
    invoke-virtual {v3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v3

    .line 1025
    invoke-virtual {v2, v3}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getSafetySourceIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/safetycenter/SafetySourceIssue;

    move-result-object v2

    .line 1027
    iget-object v3, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v3}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataManager(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/data/SafetyCenterDataManager;

    move-result-object v3

    iget-object v4, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->mSafetyCenterIssueActionId:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    const/4 v5, 0x2

    .line 1028
    invoke-virtual {v3, v4, v2, v5}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->unmarkSafetyCenterIssueActionInFlight(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Landroid/safetycenter/SafetySourceIssue;I)Z

    move-result v2

    if-nez v2, :cond_35

    .line 1033
    monitor-exit v1

    return-void

    :catchall_33
    move-exception p0

    goto :goto_75

    .line 1035
    :cond_35
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterDataChangeNotifier(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;

    move-result-object v2

    iget-object v3, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->mUserProfileGroup:Lcom/android/safetycenter/UserProfileGroup;

    invoke-virtual {v2, v3}, Lcom/android/safetycenter/SafetyCenterDataChangeNotifier;->updateDataConsumers(Lcom/android/safetycenter/UserProfileGroup;)V

    .line 1036
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterListeners(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/safetycenter/SafetyCenterListeners;

    move-result-object v2

    iget-object v3, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->mUserProfileGroup:Lcom/android/safetycenter/UserProfileGroup;

    new-instance v4, Landroid/safetycenter/SafetyCenterErrorDetails;

    iget-object v5, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->this$0:Lcom/android/safetycenter/SafetyCenterService;

    invoke-static {v5}, Lcom/android/safetycenter/SafetyCenterService;->-$$Nest$fgetmSafetyCenterResourcesApk(Lcom/android/safetycenter/SafetyCenterService;)Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    move-result-object v5

    const-string v6, "resolving_action_error"

    .line 1039
    invoke-virtual {v5, v6}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/safetycenter/SafetyCenterErrorDetails;-><init>(Ljava/lang/CharSequence;)V

    .line 1036
    invoke-virtual {v2, v3, v4}, Lcom/android/safetycenter/SafetyCenterListeners;->deliverErrorForUserProfileGroup(Lcom/android/safetycenter/UserProfileGroup;Landroid/safetycenter/SafetyCenterErrorDetails;)V

    .line 1041
    const-string v2, "SafetyCenterService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->mSafetyCenterIssueActionId:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    .line 1044
    invoke-static {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1041
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1045
    monitor-exit v1

    return-void

    :goto_75
    monitor-exit v1
    :try_end_76
    .catchall {:try_start_9 .. :try_end_76} :catchall_33

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1050
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ResolvingActionTimeout{mSafetyCenterIssueActionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->mSafetyCenterIssueActionId:Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    .line 1052
    invoke-static {v1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mUserProfileGroup="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterService$ResolvingActionTimeout;->mUserProfileGroup:Lcom/android/safetycenter/UserProfileGroup;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
