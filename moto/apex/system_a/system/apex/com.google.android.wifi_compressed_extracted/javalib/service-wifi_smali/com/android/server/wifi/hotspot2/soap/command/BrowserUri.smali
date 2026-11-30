.class public Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;
.super Ljava/lang/Object;
.source "BrowserUri.java"

# interfaces
.implements Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;


# instance fields
.field private final mUri:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;->mUri:Ljava/lang/String;

    return-void
.end method

.method public static createInstance(Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;
    .registers 3

    .line 44
    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "launchBrowserToURI"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_25

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "received wrong command : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "PasspointBrowserUri"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 48
    :cond_25
    new-instance v0, Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;-><init>(Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 58
    :cond_4
    instance-of v0, p1, Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 59
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;

    .line 60
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;->mUri:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;->mUri:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public getUri()Ljava/lang/String;
    .registers 1

    .line 52
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;->mUri:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;->mUri:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BrowserUri{mUri: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;->mUri:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
