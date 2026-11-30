.class public final synthetic Lcom/android/server/wm/AppTransition$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    check-cast p1, Landroid/os/IRemoteCallback;

    invoke-static {p1}, Lcom/android/server/wm/AppTransition$1;->$r8$lambda$B23JvnOMcJu2nN8CnvkP8VpsbSc(Landroid/os/IRemoteCallback;)V

    return-void
.end method
