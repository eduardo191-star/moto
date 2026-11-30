.class Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;
.super Ljava/lang/Object;
.source "UwbServiceCore.java"


# instance fields
.field private final mMap:Ljava/util/Map;

.field final synthetic this$0:Lcom/android/server/uwb/UwbServiceCore;


# direct methods
.method public static synthetic $r8$lambda$A9TkPhPps8Tzn-xzOuLlgG4m9Rw(Ljava/lang/Boolean;)Z
    .registers 1

    .line 288
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private constructor <init>(Lcom/android/server/uwb/UwbServiceCore;)V
    .registers 2

    .line 235
    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 236
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->mMap:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/uwb/UwbServiceCore;Lcom/android/server/uwb/UwbServiceCore-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;-><init>(Lcom/android/server/uwb/UwbServiceCore;)V

    return-void
.end method


# virtual methods
.method public getOrCreate(Landroid/content/AttributionSource;Landroid/os/IBinder;)Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;
    .registers 6

    .line 259
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    .line 260
    invoke-virtual {v0, p1}, Lcom/android/server/uwb/UwbInjector;->getAnyNonPrivilegedAppInAttributionSource(Landroid/content/AttributionSource;)Landroid/content/AttributionSource;

    move-result-object v0

    if-eqz v0, :cond_d

    move-object p1, v0

    .line 262
    :cond_d
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->mMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;

    .line 263
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v2

    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    return-object v1

    .line 267
    :cond_2e
    new-instance v0, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;

    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;-><init>(Lcom/android/server/uwb/UwbServiceCore;Landroid/content/AttributionSource;Landroid/os/IBinder;)V

    return-object v0
.end method

.method public isEnabled(Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;)Z
    .registers 3

    .line 271
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->mMap:Ljava/util/Map;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setEnabled(Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;Z)V
    .registers 4

    .line 239
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->mMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-nez p0, :cond_10

    .line 240
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 242
    :cond_10
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1b

    if-eqz p2, :cond_1b

    .line 243
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->linkToDeath()V

    .line 246
    :cond_1b
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_26

    if-nez p2, :cond_26

    .line 247
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;->unlinkToDeath()V

    :cond_26
    return-void
.end method

.method public shouldHwBeEnabled()Z
    .registers 2

    .line 286
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isHwIdleTurnOffEnabled()Z

    move-result v0

    if-nez v0, :cond_12

    const/4 p0, 0x1

    return p0

    .line 288
    :cond_12
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->mMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object p0

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 293
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbClientHwState ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->mMap:Ljava/util/Map;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
