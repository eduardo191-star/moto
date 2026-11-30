.class public final synthetic Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/ArtShellCommand;

.field public final synthetic f$1:Lcom/android/server/art/PreRebootDexoptJob;

.field public final synthetic f$2:Ljava/util/concurrent/CompletableFuture;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/ArtShellCommand;Lcom/android/server/art/PreRebootDexoptJob;Ljava/util/concurrent/CompletableFuture;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/art/ArtShellCommand;

    iput-object p2, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda5;->f$1:Lcom/android/server/art/PreRebootDexoptJob;

    iput-object p3, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda5;->f$2:Ljava/util/concurrent/CompletableFuture;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/art/ArtShellCommand;

    iget-object v1, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda5;->f$1:Lcom/android/server/art/PreRebootDexoptJob;

    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda5;->f$2:Ljava/util/concurrent/CompletableFuture;

    invoke-static {v0, v1, p0}, Lcom/android/server/art/ArtShellCommand;->$r8$lambda$Nn1fKVZ4whc6sj47paKeT-3xdc8(Lcom/android/server/art/ArtShellCommand;Lcom/android/server/art/PreRebootDexoptJob;Ljava/util/concurrent/CompletableFuture;)V

    return-void
.end method
