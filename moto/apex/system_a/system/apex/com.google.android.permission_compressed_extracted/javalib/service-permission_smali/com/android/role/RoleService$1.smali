.class Lcom/android/role/RoleService$1;
.super Landroid/content/BroadcastReceiver;
.source "RoleService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/role/RoleService;->registerUserRemovedReceiver()V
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

    .line 214
    iput-object p1, p0, Lcom/android/role/RoleService$1;->this$0:Lcom/android/role/RoleService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 217
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.intent.action.USER_REMOVED"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1d

    .line 218
    const-string p1, "android.intent.extra.USER"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/UserHandle;

    .line 219
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    .line 220
    iget-object p0, p0, Lcom/android/role/RoleService$1;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p1}, Lcom/android/role/RoleService;->-$$Nest$monRemoveUser(Lcom/android/role/RoleService;I)V

    :cond_1d
    return-void
.end method
