.class Lcom/android/server/policy/TnWindowManagerPolicyEx$3;
.super Ljava/lang/Object;
.source "TnWindowManagerPolicyEx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/policy/TnWindowManagerPolicyEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;


# direct methods
.method constructor <init>(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/policy/TnWindowManagerPolicyEx;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$3;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 119
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$3;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$misMusicActive(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 120
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$3;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$mincreaseVolume(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V

    .line 122
    :cond_d
    return-void
.end method
