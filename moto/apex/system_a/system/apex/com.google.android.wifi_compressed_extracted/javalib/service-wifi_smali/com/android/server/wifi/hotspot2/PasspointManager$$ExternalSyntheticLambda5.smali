.class public final synthetic Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hotspot2/PasspointManager;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    check-cast p1, Landroid/util/Pair;

    invoke-static {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->$r8$lambda$aX2s_WopyYVU-Az5-3o6uViRoys(Lcom/android/server/wifi/hotspot2/PasspointManager;Landroid/util/Pair;)Z

    move-result p0

    return p0
.end method
