.class Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob$Callback;
.super Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback$Stub;
.source "SecretkeeperJobService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Callback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;


# direct methods
.method constructor <init>(Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 135
    iput-object p1, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob$Callback;->this$0:Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;

    invoke-direct {p0}, Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback$Stub;-><init>()V

    return-void
.end method

.method private checkForStop()V
    .registers 4

    .line 178
    iget-object v0, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob$Callback;->this$0:Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;

    invoke-static {v0}, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;->-$$Nest$fgetmStopRequested(Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 181
    return-void

    .line 179
    :cond_9
    new-instance v0, Landroid/os/ServiceSpecificException;

    const/4 v1, 0x1

    const-string v2, "Stop requested"

    invoke-direct {v0, v1, v2}, Landroid/os/ServiceSpecificException;-><init>(ILjava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public doAppsExist(I[I)[Z
    .registers 9
    .param p1, "userId"    # I
    .param p2, "appIds"    # [I

    .line 156
    invoke-direct {p0}, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob$Callback;->checkForStop()V

    .line 160
    const-wide/16 v0, 0x2000

    invoke-static {v0, v1}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    move-result-object v0

    .line 161
    .local v0, "flags":Landroid/content/pm/PackageManager$ApplicationInfoFlags;
    iget-object v1, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob$Callback;->this$0:Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;

    invoke-static {v1}, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;->-$$Nest$fgetmPackageManager(Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;)Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 162
    invoke-virtual {v1, v0, p1}, Landroid/content/pm/PackageManager;->getInstalledApplicationsAsUser(Landroid/content/pm/PackageManager$ApplicationInfoFlags;I)Ljava/util/List;

    move-result-object v1

    .line 163
    .local v1, "appInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ApplicationInfo;>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [I

    .line 164
    .local v2, "currentAppIds":[I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1a
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_31

    .line 165
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v4}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v4

    aput v4, v2, v3

    .line 164
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 167
    .end local v3    # "i":I
    :cond_31
    invoke-static {v2}, Ljava/util/Arrays;->sort([I)V

    .line 169
    array-length v3, p2

    new-array v3, v3, [Z

    .line 170
    .local v3, "results":[Z
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_38
    array-length v5, p2

    if-ge v4, v5, :cond_4b

    .line 171
    aget v5, p2, v4

    invoke-static {v2, v5}, Ljava/util/Arrays;->binarySearch([II)I

    move-result v5

    if-ltz v5, :cond_45

    const/4 v5, 0x1

    goto :goto_46

    :cond_45
    const/4 v5, 0x0

    :goto_46
    aput-boolean v5, v3, v4

    .line 170
    add-int/lit8 v4, v4, 0x1

    goto :goto_38

    .line 174
    .end local v4    # "i":I
    :cond_4b
    return-object v3
.end method

.method public doUsersExist([I)[Z
    .registers 9
    .param p1, "userIds"    # [I

    .line 138
    invoke-direct {p0}, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob$Callback;->checkForStop()V

    .line 139
    iget-object v0, p0, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob$Callback;->this$0:Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;

    invoke-static {v0}, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;->-$$Nest$fgetmUserManager(Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;)Lcom/android/server/pm/UserManagerInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v0

    .line 140
    .local v0, "currentUsers":[I
    array-length v1, p1

    new-array v1, v1, [Z

    .line 141
    .local v1, "results":[Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_11
    array-length v3, p1

    if-ge v2, v3, :cond_28

    .line 144
    array-length v3, v0

    const/4 v4, 0x0

    :goto_16
    if-ge v4, v3, :cond_25

    aget v5, v0, v4

    .line 145
    .local v5, "user":I
    aget v6, p1, v2

    if-ne v5, v6, :cond_22

    .line 146
    const/4 v3, 0x1

    aput-boolean v3, v1, v2

    .line 147
    goto :goto_25

    .line 144
    .end local v5    # "user":I
    :cond_22
    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    .line 141
    :cond_25
    :goto_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 151
    .end local v2    # "i":I
    :cond_28
    return-object v1
.end method
