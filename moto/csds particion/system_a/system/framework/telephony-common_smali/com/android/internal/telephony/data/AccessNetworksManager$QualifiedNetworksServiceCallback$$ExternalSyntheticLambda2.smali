.class public final synthetic Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback;

.field public final synthetic blacklist f$1:Ljava/lang/Integer;

.field public final synthetic blacklist f$2:Lcom/android/internal/telephony/IIntegerConsumer;


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback;Ljava/lang/Integer;Lcom/android/internal/telephony/IIntegerConsumer;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda2;->f$0:Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback;

    iput-object p2, p0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Integer;

    iput-object p3, p0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda2;->f$2:Lcom/android/internal/telephony/IIntegerConsumer;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda2;->f$0:Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback;

    iget-object v1, p0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Integer;

    iget-object p0, p0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda2;->f$2:Lcom/android/internal/telephony/IIntegerConsumer;

    invoke-static {v0, v1, p0}, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback;->$r8$lambda$4UEf9fFdIHdokTFPQiBeK-nKuUk(Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback;Ljava/lang/Integer;Lcom/android/internal/telephony/IIntegerConsumer;)V

    return-void
.end method
