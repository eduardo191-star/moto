.class public final synthetic Lcom/android/server/nearby/managers/BluetoothFinderManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Landroid/nearby/PoweredOffFindingEphemeralId;

    invoke-static {p1}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->$r8$lambda$x5Z6IkDjOAjDpFo9g4bdlPqsjV0(Landroid/nearby/PoweredOffFindingEphemeralId;)Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;

    move-result-object p0

    return-object p0
.end method
