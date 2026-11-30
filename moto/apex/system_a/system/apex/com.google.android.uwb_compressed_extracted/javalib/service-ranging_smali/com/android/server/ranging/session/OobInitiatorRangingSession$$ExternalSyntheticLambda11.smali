.class public final synthetic Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    check-cast p1, Lcom/android/server/ranging/RangingTechnology;

    invoke-static {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->$r8$lambda$dES_Iky7nideKEsKptK83BM0dOo(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/RangingTechnology;)Z

    move-result p0

    return p0
.end method
