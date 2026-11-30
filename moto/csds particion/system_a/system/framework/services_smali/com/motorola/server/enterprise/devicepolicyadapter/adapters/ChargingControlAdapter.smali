.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ChargingControlAdapter;
.super Ljava/lang/Object;
.source "ChargingControlAdapter.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getOptzChargControlPropertyName()Ljava/lang/String;
    .registers 2

    .line 17
    const-string v0, "optimized_charging_control"

    return-object v0
.end method

.method public getOverChargProtControlPropertyName()Ljava/lang/String;
    .registers 2

    .line 13
    const-string v0, "overcharge_protection_control"

    return-object v0
.end method
