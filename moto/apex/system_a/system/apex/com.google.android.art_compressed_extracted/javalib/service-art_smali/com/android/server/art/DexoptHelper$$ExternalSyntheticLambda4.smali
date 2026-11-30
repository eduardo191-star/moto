.class public final synthetic Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Consumer;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Consumer;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda4;->f$0:Ljava/util/function/Consumer;

    iput-object p2, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda4;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p3, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda4;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda4;->f$0:Ljava/util/function/Consumer;

    iget-object v1, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda4;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object p0, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda4;->f$2:Ljava/util/List;

    check-cast p1, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    invoke-static {v0, v1, p0, p1}, Lcom/android/server/art/DexoptHelper;->$r8$lambda$h_z8Olfc-t88oDZmILSNt7pUDEM(Ljava/util/function/Consumer;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;)V

    return-void
.end method
