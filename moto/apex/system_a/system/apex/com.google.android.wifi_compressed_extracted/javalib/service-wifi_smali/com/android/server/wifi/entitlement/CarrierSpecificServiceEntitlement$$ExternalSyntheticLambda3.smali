.class public final synthetic Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;ILcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;

    iput p2, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda3;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda3;->f$2:Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;

    iget v1, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda3;->f$1:I

    iget-object p0, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda3;->f$2:Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->$r8$lambda$mp7cmYB6bATjXz1AtityrXAj724(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;ILcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;)V

    return-void
.end method
