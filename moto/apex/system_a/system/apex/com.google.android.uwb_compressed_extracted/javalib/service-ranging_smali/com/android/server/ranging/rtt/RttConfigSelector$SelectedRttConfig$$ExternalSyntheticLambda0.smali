.class public final synthetic Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;

    check-cast p1, Landroid/ranging/RangingDevice;

    invoke-static {p0, p1}, Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;->$r8$lambda$OyxD_v3ZoRDatsqwhCB5z-I3wDs(Lcom/android/server/ranging/rtt/RttConfigSelector$SelectedRttConfig;Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/rtt/RttConfig;

    move-result-object p0

    return-object p0
.end method
