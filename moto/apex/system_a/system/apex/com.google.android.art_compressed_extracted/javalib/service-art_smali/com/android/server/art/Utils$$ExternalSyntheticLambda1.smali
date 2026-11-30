.class public final synthetic Lcom/android/server/art/Utils$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/Utils$Abi;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/Utils$Abi;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/art/Utils$Abi;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/art/Utils$Abi;

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/server/art/Utils;->$r8$lambda$3yCWi04w_XCdDoeHaeF9FqGBe1w(Lcom/android/server/art/Utils$Abi;Ljava/lang/String;)Lcom/android/server/art/Utils$Abi;

    move-result-object p0

    return-object p0
.end method
