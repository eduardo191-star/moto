.class public final synthetic Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;

    check-cast p1, Ljava/lang/Void;

    invoke-static {p0, p1}, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->$r8$lambda$3Z8n-AG3yfL39-cfUGlU6TBews0(Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;Ljava/lang/Void;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method
