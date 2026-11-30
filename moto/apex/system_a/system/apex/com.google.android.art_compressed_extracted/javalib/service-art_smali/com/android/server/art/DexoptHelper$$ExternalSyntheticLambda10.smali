.class public final synthetic Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;

.field public final synthetic f$1:Ljava/util/Queue;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;Ljava/util/Queue;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda10;->f$0:Ljava/util/Set;

    iput-object p2, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda10;->f$1:Ljava/util/Queue;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda10;->f$0:Ljava/util/Set;

    iget-object p0, p0, Lcom/android/server/art/DexoptHelper$$ExternalSyntheticLambda10;->f$1:Ljava/util/Queue;

    check-cast p1, Lcom/android/server/pm/pkg/SharedLibrary;

    invoke-static {v0, p0, p1}, Lcom/android/server/art/DexoptHelper;->$r8$lambda$hmM5GTxpUW6EU9rnkjwVxrVrilw(Ljava/util/Set;Ljava/util/Queue;Lcom/android/server/pm/pkg/SharedLibrary;)V

    return-void
.end method
