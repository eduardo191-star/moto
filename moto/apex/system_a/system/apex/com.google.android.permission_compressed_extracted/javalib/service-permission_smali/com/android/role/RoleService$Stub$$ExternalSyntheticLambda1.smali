.class public final synthetic Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda1;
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

    iput-object p1, p0, Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda1;->f$0:Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    return-void
.end method


# virtual methods
.method public final onResult(Landroid/os/Bundle;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda1;->f$0:Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    invoke-static {p0, p1}, Lcom/android/role/RoleService$Stub;->$r8$lambda$8HS4EpXNMLM0_teSiSglC5iud1w(Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;Landroid/os/Bundle;)V

    return-void
.end method
