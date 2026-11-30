.class final Lcom/android/server/policy/TnWindowManagerPolicyEx$SingleTapRule;
.super Lcom/android/server/policy/TnWindowManagerPolicyEx$KeyRule;
.source "TnWindowManagerPolicyEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/policy/TnWindowManagerPolicyEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SingleTapRule"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;


# direct methods
.method constructor <init>(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 464
    iput-object p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$SingleTapRule;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    .line 465
    const/16 p1, 0xf9

    invoke-direct {p0, p1}, Lcom/android/server/policy/TnWindowManagerPolicyEx$KeyRule;-><init>(I)V

    .line 466
    return-void
.end method


# virtual methods
.method protected getTag()Ljava/lang/String;
    .registers 2

    .line 479
    const-string v0, "SingleTap"

    return-object v0
.end method

.method protected onAction()V
    .registers 2

    .line 470
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$SingleTapRule;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$fgetmIsSingleTapEnabled(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 471
    return-void

    .line 474
    :cond_9
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$SingleTapRule;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$mshowAod(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Z

    .line 475
    return-void
.end method
