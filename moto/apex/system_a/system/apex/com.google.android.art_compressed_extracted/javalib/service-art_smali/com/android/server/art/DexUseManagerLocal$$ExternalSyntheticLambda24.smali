.class public final synthetic Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda24;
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
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    invoke-static {p1}, Lcom/android/server/art/DexUseManagerLocal;->$r8$lambda$uK9_F1zXfwVtl8w6PC3Xqq7Ju7U(Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
