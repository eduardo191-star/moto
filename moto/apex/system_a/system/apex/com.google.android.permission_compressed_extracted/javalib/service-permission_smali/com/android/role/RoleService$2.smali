.class Lcom/android/role/RoleService$2;
.super Landroid/content/BroadcastReceiver;
.source "RoleService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/role/RoleService;->onStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/role/RoleService;


# direct methods
.method constructor <init>(Lcom/android/role/RoleService;)V
    .registers 2

    .line 237
    iput-object p1, p0, Lcom/android/role/RoleService$2;->this$0:Lcom/android/role/RoleService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 240
    const-string p1, "android.intent.extra.UID"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Landroid/permission/internal/compat/UserHandleCompat;->getUserId(I)I

    move-result p1

    .line 245
    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string v0, "android.intent.extra.REPLACING"

    const/4 v1, 0x0

    .line 246
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_21

    return-void

    .line 250
    :cond_21
    iget-object p0, p0, Lcom/android/role/RoleService$2;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p1}, Lcom/android/role/RoleService;->-$$Nest$mmaybeGrantDefaultRolesAsync(Lcom/android/role/RoleService;I)V

    return-void
.end method
