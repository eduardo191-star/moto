.class public final synthetic Lcom/android/role/RoleService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/role/RoleUserState;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;


# direct methods
.method public synthetic constructor <init>(Lcom/android/role/RoleUserState;Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda1;->f$0:Lcom/android/role/RoleUserState;

    iput-object p2, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda1;->f$2:Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda1;->f$0:Lcom/android/role/RoleUserState;

    iget-object v1, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda1;->f$2:Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, v1, p0, p1}, Lcom/android/role/RoleService;->$r8$lambda$K0qBHx_gNAo5wxk3NJY5FvqRllE(Lcom/android/role/RoleUserState;Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;Ljava/lang/Boolean;)V

    return-void
.end method
