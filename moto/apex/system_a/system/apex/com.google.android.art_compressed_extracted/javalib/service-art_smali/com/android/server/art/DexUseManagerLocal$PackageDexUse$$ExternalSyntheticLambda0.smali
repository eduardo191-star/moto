.class public final synthetic Lcom/android/server/art/DexUseManagerLocal$PackageDexUse$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Ljava/util/function/BiFunction;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/BiFunction;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/BiFunction;

    iput-object p2, p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/BiFunction;

    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p0, p1}, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;->$r8$lambda$a_ysS-B4sASBqnKFWbdkSZy8W2A(Ljava/util/function/BiFunction;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
