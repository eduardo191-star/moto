.class public final synthetic Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/DexUseManagerLocal;

.field public final synthetic f$1:Ljava/util/Set;

.field public final synthetic f$2:Ljava/util/Map;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/DexUseManagerLocal;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/art/DexUseManagerLocal;

    iput-object p2, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda4;->f$1:Ljava/util/Set;

    iput-object p3, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda4;->f$2:Ljava/util/Map;

    iput-object p4, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/art/DexUseManagerLocal;

    iget-object v1, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda4;->f$1:Ljava/util/Set;

    iget-object v2, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda4;->f$2:Ljava/util/Map;

    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, p0, p1}, Lcom/android/server/art/DexUseManagerLocal;->$r8$lambda$373bgWxb7GxhgRPA6oMc7VyMTqk(Lcom/android/server/art/DexUseManagerLocal;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$FindResult;

    move-result-object p0

    return-object p0
.end method
