.class public final synthetic Lcom/android/server/ranging/engine/StaticRangingEngine$$ExternalSyntheticLambda2;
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
    check-cast p1, Lcom/android/server/ranging/oob/packets/Technology;

    invoke-static {p1}, Lcom/android/server/ranging/engine/StaticRangingEngine;->$r8$lambda$Xkp2fuaEv2BtCpJeee5q2bHs8lk(Lcom/android/server/ranging/oob/packets/Technology;)Lcom/android/server/ranging/RangingTechnology;

    move-result-object p0

    return-object p0
.end method
