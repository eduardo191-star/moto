.class public final synthetic Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/DumpHelper;

.field public final synthetic f$1:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/DumpHelper;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/art/DumpHelper;

    iput-object p2, p0, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda5;->f$1:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/art/DumpHelper;

    iget-object p0, p0, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda5;->f$1:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    invoke-static {v0, p0, p1}, Lcom/android/server/art/DumpHelper;->$r8$lambda$q9NixjT7VYLHnlpB8qJk_945NRo(Lcom/android/server/art/DumpHelper;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/art/DexUseManagerLocal$DexLoader;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
