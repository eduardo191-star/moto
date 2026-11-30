.class public final synthetic Lcom/android/role/controller/model/RoleParser$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Supplier;

.field public final synthetic f$1:Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Supplier;Ljava/util/function/Supplier;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/role/controller/model/RoleParser$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Supplier;

    iput-object p2, p0, Lcom/android/role/controller/model/RoleParser$$ExternalSyntheticLambda0;->f$1:Ljava/util/function/Supplier;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/role/controller/model/RoleParser$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Supplier;

    iget-object p0, p0, Lcom/android/role/controller/model/RoleParser$$ExternalSyntheticLambda0;->f$1:Ljava/util/function/Supplier;

    invoke-static {v0, p0}, Lcom/android/role/controller/model/RoleParser;->$r8$lambda$EhICYg8f2V33K7edCVWlJeXk-YQ(Ljava/util/function/Supplier;Ljava/util/function/Supplier;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
