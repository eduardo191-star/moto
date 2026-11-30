.class public final synthetic Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    check-cast p1, Lcom/android/server/ranging/RangingTechnology;

    invoke-static {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->$r8$lambda$nwYIBWuDET46O2mODn8Y7IM5JFQ(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Lcom/android/server/ranging/RangingTechnology;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method
