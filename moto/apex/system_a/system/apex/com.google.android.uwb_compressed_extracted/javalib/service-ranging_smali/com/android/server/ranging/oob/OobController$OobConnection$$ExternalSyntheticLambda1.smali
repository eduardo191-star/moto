.class public final synthetic Lcom/android/server/ranging/oob/OobController$OobConnection$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/oob/OobController$OobConnection;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/oob/OobController$OobConnection;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/ranging/oob/OobController$OobConnection;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/ranging/oob/OobController$OobConnection;

    check-cast p1, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;

    invoke-static {p0, p1}, Lcom/android/server/ranging/oob/OobController$OobConnection;->$r8$lambda$aeaRYPQnSCP_eWLVHeUKxzJ1yxg(Lcom/android/server/ranging/oob/OobController$OobConnection;Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;)V

    return-void
.end method
