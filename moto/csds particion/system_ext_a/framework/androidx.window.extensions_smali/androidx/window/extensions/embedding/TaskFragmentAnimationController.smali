.class Landroidx/window/extensions/embedding/TaskFragmentAnimationController;
.super Ljava/lang/Object;
.source "TaskFragmentAnimationController.java"


# static fields
.field static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "TaskFragAnimationCtrl"


# instance fields
.field final mDefinition:Landroid/view/RemoteAnimationDefinition;

.field private mIsRegistered:Z

.field private final mOrganizer:Landroid/window/TaskFragmentOrganizer;

.field private final mRemoteRunner:Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;


# direct methods
.method constructor <init>(Landroid/window/TaskFragmentOrganizer;)V
    .registers 10
    .param p1, "organizer"    # Landroid/window/TaskFragmentOrganizer;

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;

    invoke-direct {v0}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mRemoteRunner:Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;

    .line 47
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mOrganizer:Landroid/window/TaskFragmentOrganizer;

    .line 48
    new-instance v0, Landroid/view/RemoteAnimationDefinition;

    invoke-direct {v0}, Landroid/view/RemoteAnimationDefinition;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mDefinition:Landroid/view/RemoteAnimationDefinition;

    .line 49
    new-instance v0, Landroid/view/RemoteAnimationAdapter;

    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mRemoteRunner:Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;

    const-wide/16 v5, 0x0

    const/4 v7, 0x1

    const-wide/16 v3, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Landroid/view/RemoteAnimationAdapter;-><init>(Landroid/view/IRemoteAnimationRunner;JJZ)V

    .line 51
    .local v0, "animationAdapter":Landroid/view/RemoteAnimationAdapter;
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mDefinition:Landroid/view/RemoteAnimationDefinition;

    const/4 v2, 0x6

    invoke-virtual {v1, v2, v0}, Landroid/view/RemoteAnimationDefinition;->addRemoteAnimation(ILandroid/view/RemoteAnimationAdapter;)V

    .line 52
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mDefinition:Landroid/view/RemoteAnimationDefinition;

    const/16 v2, 0x1c

    invoke-virtual {v1, v2, v0}, Landroid/view/RemoteAnimationDefinition;->addRemoteAnimation(ILandroid/view/RemoteAnimationAdapter;)V

    .line 53
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mDefinition:Landroid/view/RemoteAnimationDefinition;

    const/4 v2, 0x7

    invoke-virtual {v1, v2, v0}, Landroid/view/RemoteAnimationDefinition;->addRemoteAnimation(ILandroid/view/RemoteAnimationAdapter;)V

    .line 54
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mDefinition:Landroid/view/RemoteAnimationDefinition;

    const/16 v2, 0x1d

    invoke-virtual {v1, v2, v0}, Landroid/view/RemoteAnimationDefinition;->addRemoteAnimation(ILandroid/view/RemoteAnimationAdapter;)V

    .line 55
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mDefinition:Landroid/view/RemoteAnimationDefinition;

    const/16 v2, 0x1e

    invoke-virtual {v1, v2, v0}, Landroid/view/RemoteAnimationDefinition;->addRemoteAnimation(ILandroid/view/RemoteAnimationAdapter;)V

    .line 56
    return-void
.end method


# virtual methods
.method registerRemoteAnimations()V
    .registers 3

    .line 62
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mIsRegistered:Z

    if-eqz v0, :cond_5

    .line 63
    return-void

    .line 65
    :cond_5
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mOrganizer:Landroid/window/TaskFragmentOrganizer;

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mDefinition:Landroid/view/RemoteAnimationDefinition;

    invoke-virtual {v0, v1}, Landroid/window/TaskFragmentOrganizer;->registerRemoteAnimations(Landroid/view/RemoteAnimationDefinition;)V

    .line 66
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mIsRegistered:Z

    .line 67
    return-void
.end method

.method unregisterRemoteAnimations()V
    .registers 2

    .line 73
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mIsRegistered:Z

    if-nez v0, :cond_5

    .line 74
    return-void

    .line 76
    :cond_5
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mOrganizer:Landroid/window/TaskFragmentOrganizer;

    invoke-virtual {v0}, Landroid/window/TaskFragmentOrganizer;->unregisterRemoteAnimations()V

    .line 77
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->mIsRegistered:Z

    .line 78
    return-void
.end method
