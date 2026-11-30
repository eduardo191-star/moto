.class public final synthetic Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/Map$Entry;

.field public final synthetic f$1:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

.field public final synthetic f$2:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map$Entry;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda2;->f$0:Ljava/util/Map$Entry;

    iput-object p2, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iput-object p3, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda2;->f$2:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda2;->f$0:Ljava/util/Map$Entry;

    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda2;->f$2:Ljava/lang/Object;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->$r8$lambda$h5iLq4NEgNJZGVjf2aVxpu6nEeg(Ljava/util/Map$Entry;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    return-void
.end method
