.class public final synthetic Lcom/android/role/RoleService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/os/RemoteCallback$OnResultListener;


# instance fields
.field public final synthetic f$0:Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;


# direct methods
.method public synthetic constructor <init>(Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda5;->f$0:Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    return-void
.end method


# virtual methods
.method public final onResult(Landroid/os/Bundle;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/role/RoleService$$ExternalSyntheticLambda5;->f$0:Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    invoke-static {p0, p1}, Lcom/android/role/RoleService;->$r8$lambda$Om9nm5NZdlenn0zIVGjSzULpLvU(Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;Landroid/os/Bundle;)V

    return-void
.end method
