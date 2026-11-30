.class public final synthetic Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiSettingsConfigStore;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    iput-boolean p2, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda3;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda3;->f$1:Z

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->$r8$lambda$HK3nTE3ITP5K5cMz1nThaVOuUiU(Lcom/android/server/wifi/WifiSettingsConfigStore;Z)V

    return-void
.end method
