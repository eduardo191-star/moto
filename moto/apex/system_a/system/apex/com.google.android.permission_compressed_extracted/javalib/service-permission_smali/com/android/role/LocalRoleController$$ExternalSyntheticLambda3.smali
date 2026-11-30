.class public final synthetic Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Consumer;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Consumer;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda3;->f$0:Ljava/util/function/Consumer;

    iput-boolean p2, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda3;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda3;->f$0:Ljava/util/function/Consumer;

    iget-boolean p0, p0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda3;->f$1:Z

    invoke-static {v0, p0}, Lcom/android/role/LocalRoleController;->$r8$lambda$LrNpVshW3pUcOU1InI5v-8F_MBM(Ljava/util/function/Consumer;Z)V

    return-void
.end method
