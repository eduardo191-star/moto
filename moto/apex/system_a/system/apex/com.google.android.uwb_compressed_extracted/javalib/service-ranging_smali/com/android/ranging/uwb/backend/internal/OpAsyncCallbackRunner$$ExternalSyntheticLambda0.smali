.class public final synthetic Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Resolver;


# instance fields
.field public final synthetic f$0:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

.field public final synthetic f$1:Ljava/lang/Runnable;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;Ljava/lang/Runnable;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner$$ExternalSyntheticLambda0;->f$0:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final attachCompleter(Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner$$ExternalSyntheticLambda0;->f$0:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Runnable;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, p0, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->$r8$lambda$k1XVNZuFesIHTA9_KZSPmY7YIYE(Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;Ljava/lang/Runnable;Ljava/lang/String;Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
