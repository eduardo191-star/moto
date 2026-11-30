.class public final synthetic Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    check-cast p1, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    invoke-static {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->$r8$lambda$sdbcCZucRRbXAUDsjTOChB_aot4(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/PasspointProvider;)Z

    move-result p0

    return p0
.end method
