.class public final synthetic Lcom/android/server/art/Utils$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda9;->f$0:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda9;->f$0:Ljava/util/Set;

    check-cast p1, Lcom/android/server/art/Utils$Abi;

    invoke-static {p0, p1}, Lcom/android/server/art/Utils;->$r8$lambda$y7b3M-FyjbWPmxnG6k6N6RS36NA(Ljava/util/Set;Lcom/android/server/art/Utils$Abi;)Z

    move-result p0

    return p0
.end method
