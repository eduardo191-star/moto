.class public final synthetic Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/DexUseManagerLocal;

.field public final synthetic f$1:Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/DexUseManagerLocal;Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda15;->f$0:Lcom/android/server/art/DexUseManagerLocal;

    iput-object p2, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda15;->f$1:Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    iput-object p3, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda15;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda15;->f$0:Lcom/android/server/art/DexUseManagerLocal;

    iget-object v1, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda15;->f$1:Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda15;->f$2:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, p0, p1}, Lcom/android/server/art/DexUseManagerLocal;->$r8$lambda$46cT2_NBnaP0Wh37h-9FTzWSneo(Lcom/android/server/art/DexUseManagerLocal;Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;

    move-result-object p0

    return-object p0
.end method
