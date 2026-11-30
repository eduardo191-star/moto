.class public final synthetic Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    check-cast p1, Lcom/android/server/ranging/RangingTechnology;

    invoke-static {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->$r8$lambda$QD66HijnMYW42sb8K7aZnFedhTk(Ljava/util/Map;Lcom/android/server/ranging/RangingTechnology;)Z

    move-result p0

    return p0
.end method
