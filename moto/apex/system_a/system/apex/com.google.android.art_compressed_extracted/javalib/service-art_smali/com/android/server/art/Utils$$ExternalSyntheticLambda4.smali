.class public final synthetic Lcom/android/server/art/Utils$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/art/Utils$ProfileInitializer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/IArtd;

.field public final synthetic f$1:Lcom/android/server/art/ProfilePath;

.field public final synthetic f$2:Lcom/android/server/art/OutputProfile;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/IArtd;Lcom/android/server/art/ProfilePath;Lcom/android/server/art/OutputProfile;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/art/IArtd;

    iput-object p2, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda4;->f$1:Lcom/android/server/art/ProfilePath;

    iput-object p3, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda4;->f$2:Lcom/android/server/art/OutputProfile;

    iput-object p4, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final get()Lcom/android/server/art/CopyAndRewriteProfileResult;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/art/IArtd;

    iget-object v1, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda4;->f$1:Lcom/android/server/art/ProfilePath;

    iget-object v2, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda4;->f$2:Lcom/android/server/art/OutputProfile;

    iget-object p0, p0, Lcom/android/server/art/Utils$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/art/Utils;->$r8$lambda$yBa8B49y9ZIG9FnfFdNBlmQEy5M(Lcom/android/server/art/IArtd;Lcom/android/server/art/ProfilePath;Lcom/android/server/art/OutputProfile;Ljava/lang/String;)Lcom/android/server/art/CopyAndRewriteProfileResult;

    move-result-object p0

    return-object p0
.end method
