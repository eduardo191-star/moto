.class public final synthetic Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/ArtShellCommand;

.field public final synthetic f$1:Ljava/io/PrintWriter;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/ArtShellCommand;Ljava/io/PrintWriter;ILjava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/art/ArtShellCommand;

    iput-object p2, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda2;->f$1:Ljava/io/PrintWriter;

    iput p3, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda2;->f$2:I

    iput-object p4, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/art/ArtShellCommand;

    iget-object v1, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda2;->f$1:Ljava/io/PrintWriter;

    iget v2, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda2;->f$2:I

    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    check-cast p1, Lcom/android/server/art/model/OperationProgress;

    invoke-static {v0, v1, v2, p0, p1}, Lcom/android/server/art/ArtShellCommand;->$r8$lambda$kvIFRTQsqw5x17A6xCsc68VOvLY(Lcom/android/server/art/ArtShellCommand;Ljava/io/PrintWriter;ILjava/lang/String;Lcom/android/server/art/model/OperationProgress;)V

    return-void
.end method
