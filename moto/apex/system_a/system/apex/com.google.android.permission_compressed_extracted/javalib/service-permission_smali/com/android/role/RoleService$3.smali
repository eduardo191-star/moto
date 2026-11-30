.class Lcom/android/role/RoleService$3;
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

    .line 261
    iput-object p1, p0, Lcom/android/role/RoleService$3;->this$0:Lcom/android/role/RoleService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 264
    invoke-virtual {p0}, Landroid/content/BroadcastReceiver;->getSendingUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    .line 269
    iget-object p0, p0, Lcom/android/role/RoleService$3;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p1}, Lcom/android/role/RoleService;->-$$Nest$mmaybeGrantDefaultRolesAsync(Lcom/android/role/RoleService;I)V

    return-void
.end method
