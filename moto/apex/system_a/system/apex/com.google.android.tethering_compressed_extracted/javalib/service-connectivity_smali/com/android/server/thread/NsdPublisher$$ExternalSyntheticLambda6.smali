.class public final synthetic Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/thread/NsdPublisher;

.field public final synthetic f$1:Landroid/net/nsd/NsdServiceInfo;

.field public final synthetic f$2:Lcom/android/server/thread/openthread/INsdStatusReceiver;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/thread/NsdPublisher;Landroid/net/nsd/NsdServiceInfo;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/thread/NsdPublisher;

    iput-object p2, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda6;->f$1:Landroid/net/nsd/NsdServiceInfo;

    iput-object p3, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda6;->f$2:Lcom/android/server/thread/openthread/INsdStatusReceiver;

    iput p4, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda6;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/thread/NsdPublisher;

    iget-object v1, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda6;->f$1:Landroid/net/nsd/NsdServiceInfo;

    iget-object v2, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda6;->f$2:Lcom/android/server/thread/openthread/INsdStatusReceiver;

    iget p0, p0, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticLambda6;->f$3:I

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/thread/NsdPublisher;->$r8$lambda$5xmUpxLdUTsjaqAdF_dGCisnFug(Lcom/android/server/thread/NsdPublisher;Landroid/net/nsd/NsdServiceInfo;Lcom/android/server/thread/openthread/INsdStatusReceiver;I)V

    return-void
.end method
