.class public interface abstract Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;
.super Ljava/lang/Object;
.source "SimSlotControl.java"


# virtual methods
.method public abstract deleteSubscription(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/model/DeleteSubscriptionInfo;)V
.end method

.method public abstract disableSlot(I)V
.end method

.method public abstract enableSlot(I)V
.end method

.method public abstract getIccId(I)Ljava/lang/String;
.end method

.method public abstract getSlotsIds()Ljava/util/List;
.end method

.method public abstract isEsimSlot(I)Z
.end method

.method public abstract isMultiSim()Z
.end method

.method public abstract isSubscriptionActive(I)Z
.end method
