.class public final synthetic Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Landroid/ranging/RangingData;


# direct methods
.method public synthetic constructor <init>(Landroid/ranging/RangingData;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda4;->f$0:Landroid/ranging/RangingData;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda4;->f$0:Landroid/ranging/RangingData;

    check-cast p1, Lcom/android/server/ranging/RangingTechnology;

    check-cast p2, Lcom/android/server/ranging/session/Peer$TechnologyInfo;

    invoke-static {p0, p1, p2}, Lcom/android/server/ranging/session/Peer;->$r8$lambda$BcBA7KkLMfMFjcJRyeQwrHzkHaM(Landroid/ranging/RangingData;Lcom/android/server/ranging/RangingTechnology;Lcom/android/server/ranging/session/Peer$TechnologyInfo;)V

    return-void
.end method
