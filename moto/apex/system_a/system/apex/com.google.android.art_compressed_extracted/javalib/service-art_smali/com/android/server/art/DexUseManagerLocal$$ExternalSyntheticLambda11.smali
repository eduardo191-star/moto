.class public final synthetic Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;

    invoke-static {p0, p1}, Lcom/android/server/art/DexUseManagerLocal;->$r8$lambda$SWcga_vNYfFysGO7MqZY9vfAjSk(Ljava/lang/String;Lcom/android/server/art/DexUseManagerLocal$PackageDexUse;)Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;

    move-result-object p0

    return-object p0
.end method
