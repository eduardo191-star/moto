.class public final synthetic Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/thread/NsdPublisher;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lcom/android/server/thread/openthread/INsdResolveServiceCallback;

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/thread/NsdPublisher;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveServiceCallback;I)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/thread/NsdPublisher;

    iput-object p2, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda1;->f$3:Lcom/android/server/thread/openthread/INsdResolveServiceCallback;

    iput p5, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda1;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/thread/NsdPublisher;

    iget-object v1, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda1;->f$3:Lcom/android/server/thread/openthread/INsdResolveServiceCallback;

    iget p0, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda1;->f$4:I

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/thread/NsdPublisher;->$r8$lambda$KoxAeJupjdYGhTLxxc8wkc9wE1Q(Lcom/android/server/thread/NsdPublisher;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/thread/openthread/INsdResolveServiceCallback;I)V

    return-void
.end method
