.class public final synthetic Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/DumpHelper;

.field public final synthetic f$1:Ljava/io/PrintWriter;

.field public final synthetic f$2:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/DumpHelper;Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/art/DumpHelper;

    iput-object p2, p0, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda3;->f$1:Ljava/io/PrintWriter;

    iput-object p3, p0, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda3;->f$2:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/art/DumpHelper;

    iget-object v1, p0, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda3;->f$1:Ljava/io/PrintWriter;

    iget-object p0, p0, Lcom/android/server/art/DumpHelper$$ExternalSyntheticLambda3;->f$2:Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    check-cast p1, Lcom/android/server/pm/pkg/PackageState;

    invoke-static {v0, v1, p0, p1}, Lcom/android/server/art/DumpHelper;->$r8$lambda$ZtL7HMI3Rh-ixQXmrLUjZmec1iE(Lcom/android/server/art/DumpHelper;Ljava/io/PrintWriter;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Lcom/android/server/pm/pkg/PackageState;)V

    return-void
.end method
