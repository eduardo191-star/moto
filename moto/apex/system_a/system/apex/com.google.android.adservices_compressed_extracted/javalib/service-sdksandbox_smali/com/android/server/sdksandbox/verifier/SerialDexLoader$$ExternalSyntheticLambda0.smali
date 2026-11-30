.class public final synthetic Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/sdksandbox/verifier/SerialDexLoader;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/sdksandbox/verifier/SerialDexLoader;Ljava/io/File;Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;Ljava/lang/String;Landroid/content/Context;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/sdksandbox/verifier/SerialDexLoader;

    iput-object p2, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;

    iput-object p4, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda0;->f$4:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/sdksandbox/verifier/SerialDexLoader;

    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;

    iget-object v3, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$$ExternalSyntheticLambda0;->f$4:Landroid/content/Context;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->$r8$lambda$oyU9-Hge21VXFfgK49fXqfoJUNw(Lcom/android/server/sdksandbox/verifier/SerialDexLoader;Ljava/io/File;Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method
