.class public final synthetic Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/ArtShellCommand;

.field public final synthetic f$1:Ljava/util/Map;

.field public final synthetic f$2:Ljava/io/PrintWriter;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/ArtShellCommand;Ljava/util/Map;Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/art/ArtShellCommand;

    iput-object p2, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda3;->f$1:Ljava/util/Map;

    iput-object p3, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda3;->f$2:Ljava/io/PrintWriter;

    iput-object p4, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/art/ArtShellCommand;

    iget-object v1, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda3;->f$1:Ljava/util/Map;

    iget-object v2, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda3;->f$2:Ljava/io/PrintWriter;

    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/art/ArtShellCommand;->$r8$lambda$24LWntf6B5gZIqWdZy3IENo385E(Lcom/android/server/art/ArtShellCommand;Ljava/util/Map;Ljava/io/PrintWriter;Ljava/lang/String;)V

    return-void
.end method
