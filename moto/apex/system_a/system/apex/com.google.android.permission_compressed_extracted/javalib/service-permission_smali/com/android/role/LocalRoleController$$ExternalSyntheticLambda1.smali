.class public final synthetic Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/role/LocalRoleController;

.field public final synthetic f$1:Ljava/util/concurrent/Executor;

.field public final synthetic f$2:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Lcom/android/role/LocalRoleController;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda1;->f$0:Lcom/android/role/LocalRoleController;

    iput-object p2, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/Executor;

    iput-object p3, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda1;->f$2:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda1;->f$0:Lcom/android/role/LocalRoleController;

    iget-object v1, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/Executor;

    iget-object p0, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda1;->f$2:Ljava/util/function/Consumer;

    invoke-static {v0, v1, p0}, Lcom/android/role/LocalRoleController;->$r8$lambda$ye-flP7Mf14AbTzwSmiTgndT6Cg(Lcom/android/role/LocalRoleController;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    return-void
.end method
