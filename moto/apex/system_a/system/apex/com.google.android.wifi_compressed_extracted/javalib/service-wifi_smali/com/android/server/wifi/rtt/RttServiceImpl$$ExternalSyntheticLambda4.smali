.class public final synthetic Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/WifiSettingsConfigStore$OnSettingsChangedListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/rtt/RttServiceImpl;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    return-void
.end method


# virtual methods
.method public final onSettingsChanged(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    check-cast p2, Ljava/lang/Boolean;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/rtt/RttServiceImpl;->$r8$lambda$e-sADahDjop8sIVDwuYB_ZbURaA(Lcom/android/server/wifi/rtt/RttServiceImpl;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V

    return-void
.end method
