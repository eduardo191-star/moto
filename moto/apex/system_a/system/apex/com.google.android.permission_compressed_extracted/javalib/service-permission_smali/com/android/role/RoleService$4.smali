.class Lcom/android/role/RoleService$4;
.super Landroid/database/ContentObserver;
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

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/android/role/RoleService;Landroid/os/Handler;Landroid/content/Context;)V
    .registers 4

    .line 275
    iput-object p1, p0, Lcom/android/role/RoleService$4;->this$0:Lcom/android/role/RoleService;

    iput-object p3, p0, Lcom/android/role/RoleService$4;->val$context:Landroid/content/Context;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 6

    .line 280
    iget-object p1, p0, Lcom/android/role/RoleService$4;->val$context:Landroid/content/Context;

    const-class p2, Landroid/os/UserManager;

    .line 281
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserManager;

    const/4 p2, 0x1

    .line 282
    invoke-virtual {p1, p2}, Landroid/os/UserManager;->getUserHandles(Z)Ljava/util/List;

    move-result-object p1

    .line 283
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    const/4 v0, 0x0

    :goto_14
    if-ge v0, p2, :cond_28

    .line 285
    iget-object v1, p0, Lcom/android/role/RoleService$4;->this$0:Lcom/android/role/RoleService;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    invoke-virtual {v2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/role/RoleService;->-$$Nest$mmaybeGrantDefaultRolesAsync(Lcom/android/role/RoleService;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    :cond_28
    return-void
.end method
