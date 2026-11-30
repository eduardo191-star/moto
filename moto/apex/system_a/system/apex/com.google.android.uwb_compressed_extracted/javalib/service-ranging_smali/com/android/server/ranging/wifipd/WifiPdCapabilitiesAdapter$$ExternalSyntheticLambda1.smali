.class public final synthetic Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;

.field public final synthetic f$1:Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;

    iput-object p2, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;

    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;

    check-cast p1, Landroid/net/MacAddress;

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->$r8$lambda$v_5RvYRxlt_YpfCnOZ32WzepIT0(Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;Landroid/net/MacAddress;)V

    return-void
.end method
