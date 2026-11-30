.class final Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;
.super Ljava/lang/Object;
.source "TaskFragmentContainer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/TaskFragmentContainer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation


# instance fields
.field private final mActivityInTask:Landroid/app/Activity;

.field private mAssociatedActivity:Landroid/app/Activity;

.field private mLaunchOptions:Landroid/os/Bundle;

.field private mOverlayTag:Ljava/lang/String;

.field private mPairedPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

.field private mPendingAppearedActivity:Landroid/app/Activity;

.field private mPendingAppearedIntent:Landroid/content/Intent;

.field private final mSplitController:Landroidx/window/extensions/embedding/SplitController;

.field private final mTaskId:I


# direct methods
.method constructor <init>(Landroidx/window/extensions/embedding/SplitController;ILandroid/app/Activity;)V
    .registers 7
    .param p1, "splitController"    # Landroidx/window/extensions/embedding/SplitController;
    .param p2, "taskId"    # I
    .param p3, "activityInTask"    # Landroid/app/Activity;

    .line 1138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1139
    if-lez p2, :cond_c

    .line 1143
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mSplitController:Landroidx/window/extensions/embedding/SplitController;

    .line 1144
    iput p2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mTaskId:I

    .line 1145
    iput-object p3, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mActivityInTask:Landroid/app/Activity;

    .line 1146
    return-void

    .line 1140
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "taskId is invalid, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method build()Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 14

    .line 1186
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mOverlayTag:Ljava/lang/String;

    if-eqz v0, :cond_a

    .line 1187
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mLaunchOptions:Landroid/os/Bundle;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    .line 1188
    :cond_a
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mAssociatedActivity:Landroid/app/Activity;

    if-nez v0, :cond_4f

    .line 1193
    :goto_e
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mSplitController:Landroidx/window/extensions/embedding/SplitController;

    iget v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mTaskId:I

    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    .line 1194
    .local v0, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    if-nez v0, :cond_25

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mActivityInTask:Landroid/app/Activity;

    if-eqz v1, :cond_1d

    goto :goto_25

    .line 1195
    :cond_1d
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "mActivityInTask must be set."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1198
    :cond_25
    :goto_25
    if-nez v0, :cond_38

    .line 1200
    new-instance v1, Landroidx/window/extensions/embedding/TaskContainer;

    iget v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mTaskId:I

    iget-object v3, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mActivityInTask:Landroid/app/Activity;

    invoke-direct {v1, v2, v3}, Landroidx/window/extensions/embedding/TaskContainer;-><init>(ILandroid/app/Activity;)V

    move-object v0, v1

    .line 1201
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mSplitController:Landroidx/window/extensions/embedding/SplitController;

    iget v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mTaskId:I

    invoke-virtual {v1, v2, v0}, Landroidx/window/extensions/embedding/SplitController;->addTaskContainer(ILandroidx/window/extensions/embedding/TaskContainer;)V

    .line 1204
    :cond_38
    new-instance v1, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    iget-object v4, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mPendingAppearedActivity:Landroid/app/Activity;

    iget-object v5, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mPendingAppearedIntent:Landroid/content/Intent;

    iget-object v7, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mSplitController:Landroidx/window/extensions/embedding/SplitController;

    iget-object v8, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mPairedPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    iget-object v9, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mOverlayTag:Ljava/lang/String;

    iget-object v10, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mLaunchOptions:Landroid/os/Bundle;

    iget-object v11, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mAssociatedActivity:Landroid/app/Activity;

    const/4 v12, 0x0

    move-object v3, v1

    move-object v6, v0

    invoke-direct/range {v3 .. v12}, Landroidx/window/extensions/embedding/TaskFragmentContainer;-><init>(Landroid/app/Activity;Landroid/content/Intent;Landroidx/window/extensions/embedding/TaskContainer;Landroidx/window/extensions/embedding/SplitController;Landroidx/window/extensions/embedding/TaskFragmentContainer;Ljava/lang/String;Landroid/os/Bundle;Landroid/app/Activity;Landroidx/window/extensions/embedding/TaskFragmentContainer-IA;)V

    return-object v1

    .line 1189
    .end local v0    # "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    :cond_4f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Associated activity must be null for non-overlay activity."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method setAssociatedActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;
    .registers 2
    .param p1, "associatedActivity"    # Landroid/app/Activity;

    .line 1180
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mAssociatedActivity:Landroid/app/Activity;

    .line 1181
    return-object p0
.end method

.method setLaunchOptions(Landroid/os/Bundle;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;
    .registers 2
    .param p1, "launchOptions"    # Landroid/os/Bundle;

    .line 1168
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mLaunchOptions:Landroid/os/Bundle;

    .line 1169
    return-object p0
.end method

.method setOverlayTag(Ljava/lang/String;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;
    .registers 2
    .param p1, "overlayTag"    # Ljava/lang/String;

    .line 1174
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mOverlayTag:Ljava/lang/String;

    .line 1175
    return-object p0
.end method

.method setPairedPrimaryContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;
    .registers 2
    .param p1, "pairedPrimaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 1162
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mPairedPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 1163
    return-object p0
.end method

.method setPendingAppearedActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;
    .registers 2
    .param p1, "pendingAppearedActivity"    # Landroid/app/Activity;

    .line 1150
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mPendingAppearedActivity:Landroid/app/Activity;

    .line 1151
    return-object p0
.end method

.method setPendingAppearedIntent(Landroid/content/Intent;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;
    .registers 2
    .param p1, "pendingAppearedIntent"    # Landroid/content/Intent;

    .line 1156
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->mPendingAppearedIntent:Landroid/content/Intent;

    .line 1157
    return-object p0
.end method
