.class public final synthetic Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/DexUseManagerLocal$DexLoader;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/DexUseManagerLocal$DexLoader;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;

    invoke-static {p0, p1}, Lcom/android/server/art/DexUseManagerLocal;->$r8$lambda$CnH00kKJZK5c0Zarvwd5xIVdY98(Lcom/android/server/art/DexUseManagerLocal$DexLoader;Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUse;)Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;

    move-result-object p0

    return-object p0
.end method
