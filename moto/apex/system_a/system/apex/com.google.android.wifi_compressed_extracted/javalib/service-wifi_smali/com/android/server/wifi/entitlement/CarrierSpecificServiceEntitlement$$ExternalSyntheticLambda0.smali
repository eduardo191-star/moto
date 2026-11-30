.class public final synthetic Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;

.field public final synthetic f$1:Landroid/os/Handler;

.field public final synthetic f$2:Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;Landroid/os/Handler;Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;

    iput-object p2, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda0;->f$1:Landroid/os/Handler;

    iput-object p3, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;

    iput p4, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda0;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda0;->f$1:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;

    iget p0, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda0;->f$3:I

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->$r8$lambda$ALDL35WHvjYHBuGyvXB74AKrRyM(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;Landroid/os/Handler;Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;I)V

    return-void
.end method
