.class Lcom/android/server/policy/TnQuickLaunchPolicyEx$2;
.super Landroid/database/ContentObserver;
.source "TnQuickLaunchPolicyEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/policy/TnQuickLaunchPolicyEx;->initSettingsObserver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/policy/TnQuickLaunchPolicyEx;

.field final synthetic val$resolver:Landroid/content/ContentResolver;


# direct methods
.method constructor <init>(Lcom/android/server/policy/TnQuickLaunchPolicyEx;Landroid/os/Handler;Landroid/content/ContentResolver;)V
    .registers 4
    .param p1, "this$0"    # Lcom/android/server/policy/TnQuickLaunchPolicyEx;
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

    .line 161
    iput-object p1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$2;->this$0:Lcom/android/server/policy/TnQuickLaunchPolicyEx;

    iput-object p3, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$2;->val$resolver:Landroid/content/ContentResolver;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 5
    .param p1, "selfChange"    # Z
    .param p2, "uri"    # Landroid/net/Uri;

    .line 164
    const-string v0, "key_disabled_quick_swipe"

    invoke-static {v0}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 165
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$2;->this$0:Lcom/android/server/policy/TnQuickLaunchPolicyEx;

    iget-object v1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$2;->val$resolver:Landroid/content/ContentResolver;

    invoke-static {v0, v1}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->-$$Nest$mupdateSwipe(Lcom/android/server/policy/TnQuickLaunchPolicyEx;Landroid/content/ContentResolver;)V

    goto :goto_3b

    .line 166
    :cond_14
    const-string v0, "quick_tap_choose_to_launch"

    invoke-static {v0}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 167
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$2;->this$0:Lcom/android/server/policy/TnQuickLaunchPolicyEx;

    iget-object v1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$2;->val$resolver:Landroid/content/ContentResolver;

    invoke-static {v0, v1}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->-$$Nest$mupdateStrength(Lcom/android/server/policy/TnQuickLaunchPolicyEx;Landroid/content/ContentResolver;)V

    goto :goto_3b

    .line 168
    :cond_28
    const-string v0, "quick_tap_choose_to_try"

    invoke-static {v0}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 169
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$2;->this$0:Lcom/android/server/policy/TnQuickLaunchPolicyEx;

    iget-object v1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$2;->val$resolver:Landroid/content/ContentResolver;

    invoke-static {v0, v1}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->-$$Nest$mupdateTry(Lcom/android/server/policy/TnQuickLaunchPolicyEx;Landroid/content/ContentResolver;)V

    .line 171
    :cond_3b
    :goto_3b
    return-void
.end method
