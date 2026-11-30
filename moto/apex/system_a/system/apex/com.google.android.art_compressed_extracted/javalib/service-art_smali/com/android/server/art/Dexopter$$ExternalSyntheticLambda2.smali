.class public final synthetic Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/Dexopter;

.field public final synthetic f$1:Lcom/android/server/art/model/Config$Callback;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/Dexopter;Lcom/android/server/art/model/Config$Callback;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/art/Dexopter;

    iput-object p2, p0, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/art/model/Config$Callback;

    iput-object p3, p0, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/art/Dexopter;

    iget-object v1, p0, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/art/model/Config$Callback;

    iget-object p0, p0, Lcom/android/server/art/Dexopter$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/android/server/art/Dexopter;->$r8$lambda$KyRWBTweS_7j8aXqNkIqkv9AJcE(Lcom/android/server/art/Dexopter;Lcom/android/server/art/model/Config$Callback;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
