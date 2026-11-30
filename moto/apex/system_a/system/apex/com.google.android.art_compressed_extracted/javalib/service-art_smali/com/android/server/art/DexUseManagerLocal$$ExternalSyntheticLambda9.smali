.class public final synthetic Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/DexUseManagerLocal;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/DexUseManagerLocal;ZZLjava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/art/DexUseManagerLocal;

    iput-boolean p2, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda9;->f$1:Z

    iput-boolean p3, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda9;->f$2:Z

    iput-object p4, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda9;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/art/DexUseManagerLocal;

    iget-boolean v1, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda9;->f$1:Z

    iget-boolean v2, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda9;->f$2:Z

    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda9;->f$3:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, p0, p1}, Lcom/android/server/art/DexUseManagerLocal;->$r8$lambda$9ctEjUBMZF1i7qaDx07GPzcVeqk(Lcom/android/server/art/DexUseManagerLocal;ZZLjava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
