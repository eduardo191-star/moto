.class public final synthetic Lcom/android/server/art/Utils$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    check-cast p1, Ljava/lang/String;

    invoke-interface {p0, p1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageState(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object p0

    return-object p0
.end method
