.class public final synthetic Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/android/enterprise/managers/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;

.field public final synthetic f$1:Landroid/view/KeyEvent;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;Landroid/view/KeyEvent;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda3;->f$0:Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;

    iput-object p2, p0, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda3;->f$1:Landroid/view/KeyEvent;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda3;->f$0:Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;

    iget-object v1, p0, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager$$ExternalSyntheticLambda3;->f$1:Landroid/view/KeyEvent;

    invoke-static {v0, v1}, Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;->$r8$lambda$HRgmmpIjXA5jYJCQnGlBLggckbo(Lcom/motorola/android/enterprise/managers/internal/RemoteControlInternalManager;Landroid/view/KeyEvent;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
