.class public Lcom/android/server/wifi/WifiSettingsConfigStore$Key;
.super Ljava/lang/Object;
.source "WifiSettingsConfigStore.java"


# instance fields
.field public final defaultValue:Ljava/lang/Object;

.field public final key:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    .line 712
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 713
    iput-object p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    .line 714
    iput-object p2, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->defaultValue:Ljava/lang/Object;

    .line 715
    invoke-static {}, Lcom/android/server/wifi/WifiSettingsConfigStore;->-$$Nest$sfgetsKeys()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiSettingsConfigStore-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 735
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 739
    :cond_a
    check-cast p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 740
    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->defaultValue:Ljava/lang/Object;

    iget-object p1, p1, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->defaultValue:Ljava/lang/Object;

    .line 741
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    return v0

    :cond_21
    return v2
.end method

.method public getKey()Ljava/lang/String;
    .registers 1

    .line 720
    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 746
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->defaultValue:Ljava/lang/Object;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 725
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[Key "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", DefaultValue: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$Key;->defaultValue:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
