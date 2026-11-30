.class public final synthetic Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;

    invoke-static {p1}, Lcom/android/server/art/DexUseManagerLocal;->$r8$lambda$ntV2FJBj9swPknRFHhsxq4kc2Nc(Lcom/android/server/art/DexUseManagerLocal$SecondaryDexUseRecord;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
