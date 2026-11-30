.class public final synthetic Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/role/RoleService$Stub;

.field public final synthetic f$1:Landroid/os/RemoteCallback;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/role/RoleService$Stub;Landroid/os/RemoteCallback;Ljava/lang/String;I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda0;->f$0:Lcom/android/role/RoleService$Stub;

    iput-object p2, p0, Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda0;->f$1:Landroid/os/RemoteCallback;

    iput-object p3, p0, Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda0;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda0;->f$0:Lcom/android/role/RoleService$Stub;

    iget-object v1, p0, Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda0;->f$1:Landroid/os/RemoteCallback;

    iget-object v2, p0, Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget p0, p0, Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda0;->f$3:I

    invoke-static {v0, v1, v2, p0}, Lcom/android/role/RoleService$Stub;->$r8$lambda$AZ31wP2HymXzOQVhX2Njg7q70zw(Lcom/android/role/RoleService$Stub;Landroid/os/RemoteCallback;Ljava/lang/String;I)V

    return-void
.end method
