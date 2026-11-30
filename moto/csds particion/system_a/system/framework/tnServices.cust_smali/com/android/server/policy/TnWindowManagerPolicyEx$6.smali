.class Lcom/android/server/policy/TnWindowManagerPolicyEx$6;
.super Landroid/database/ContentObserver;
.source "TnWindowManagerPolicyEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/policy/TnWindowManagerPolicyEx;->initSettingsObserver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

.field final synthetic val$resolver:Landroid/content/ContentResolver;


# direct methods
.method constructor <init>(Lcom/android/server/policy/TnWindowManagerPolicyEx;Landroid/os/Handler;Landroid/content/ContentResolver;)V
    .registers 4
    .param p1, "this$0"    # Lcom/android/server/policy/TnWindowManagerPolicyEx;
    .param p2, "arg0"    # Landroid/os/Handler;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 390
    iput-object p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$6;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    iput-object p3, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$6;->val$resolver:Landroid/content/ContentResolver;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 5
    .param p1, "selfChange"    # Z

    .line 393
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$6;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$6;->val$resolver:Landroid/content/ContentResolver;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$mupdateSettings(Lcom/android/server/policy/TnWindowManagerPolicyEx;Landroid/content/ContentResolver;Z)V

    .line 394
    return-void
.end method
