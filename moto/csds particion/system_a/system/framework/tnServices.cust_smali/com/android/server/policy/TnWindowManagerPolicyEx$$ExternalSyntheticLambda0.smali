.class public final synthetic Lcom/android/server/policy/TnWindowManagerPolicyEx$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/policy/ITnWindowManagerPolicyInner;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/policy/ITnWindowManagerPolicyInner;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/policy/ITnWindowManagerPolicyInner;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/policy/ITnWindowManagerPolicyInner;

    invoke-interface {v0}, Lcom/android/server/policy/ITnWindowManagerPolicyInner;->updateWakeGestureListener()V

    return-void
.end method
