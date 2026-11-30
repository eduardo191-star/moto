.class public Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;
.super Ljava/lang/Object;
.source "SppCommand.java"


# static fields
.field private static final sCommands:Ljava/util/Map;

.field private static final sExecs:Ljava/util/Map;


# instance fields
.field private mCommandData:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;

.field private mExecCommandId:I

.field private mSppCommandId:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 58
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->sCommands:Ljava/util/Map;

    const/4 v1, 0x0

    .line 60
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "exec"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x1

    .line 61
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "addMO"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x2

    .line 62
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "updateNode"

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v4, 0x3

    .line 63
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "noMOUpdate"

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->sExecs:Ljava/util/Map;

    .line 78
    const-string v5, "launchBrowserToURI"

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    const-string v1, "getCertificate"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    const-string v1, "useClientCertTLS"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    const-string v1, "uploadMO"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V
    .registers 7

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 38
    iput v0, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mExecCommandId:I

    .line 85
    sget-object v1, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->sCommands:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_bd

    .line 88
    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mSppCommandId:I

    .line 90
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "command name: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PasspointSppCommand"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    iget v1, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mSppCommandId:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_53

    if-eq v1, v4, :cond_4c

    const/4 p1, 0x2

    if-eq v1, p1, :cond_4b

    const/4 p1, 0x3

    if-eq v1, p1, :cond_4b

    .line 158
    iput v0, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mExecCommandId:I

    .line 159
    iput-object v3, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mCommandData:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;

    :cond_4b
    return-void

    .line 142
    :cond_4c
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;->createInstance(Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Lcom/android/server/wifi/hotspot2/soap/command/PpsMoData;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mCommandData:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;

    return-void

    .line 98
    :cond_53
    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;

    .line 99
    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getPropertyCount()I

    move-result v0

    if-ne v0, v4, :cond_b2

    .line 105
    new-instance v0, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;

    invoke-direct {v0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;-><init>()V

    const/4 v1, 0x0

    .line 106
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getPropertyInfo(ILcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V

    .line 107
    sget-object p1, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->sExecs:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a7

    .line 111
    invoke-virtual {v0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mExecCommandId:I

    .line 112
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "exec command: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    iget p1, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mExecCommandId:I

    if-eqz p1, :cond_a0

    .line 132
    iput-object v3, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mCommandData:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;

    return-void

    .line 121
    :cond_a0
    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;->createInstance(Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Lcom/android/server/wifi/hotspot2/soap/command/BrowserUri;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mCommandData:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;

    return-void

    .line 108
    :cond_a7
    const-string p0, "Unrecognized exec command: "

    .line 109
    invoke-virtual {v0}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/wifi/x/com/google/common/collect/Range$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0

    .line 100
    :cond_b2
    const-string p0, "more than one child element found for exec command: "

    .line 102
    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/SoapObject;->getPropertyCount()I

    move-result p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    throw p0

    .line 86
    :cond_bd
    const-string p0, "can\'t find the command: "

    invoke-virtual {p1}, Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/wifi/x/com/google/common/collect/Range$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static createInstance(Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;
    .registers 3

    .line 173
    :try_start_0
    new-instance v0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;-><init>(Lcom/android/wifi/x/org/ksoap2/serialization/PropertyInfo;)V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_6

    return-object v0

    :catch_6
    move-exception p0

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fails to create an instance: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "PasspointSppCommand"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 196
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 197
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;

    .line 198
    iget v1, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mSppCommandId:I

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->getSppCommandId()I

    move-result v3

    if-ne v1, v3, :cond_29

    iget v1, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mExecCommandId:I

    .line 199
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->getExecCommandId()I

    move-result v3

    if-ne v1, v3, :cond_29

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mCommandData:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;

    .line 200
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->getCommandData()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    return v0

    :cond_29
    return v2
.end method

.method public getCommandData()Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;
    .registers 1

    .line 190
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mCommandData:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;

    return-object p0
.end method

.method public getExecCommandId()I
    .registers 1

    .line 186
    iget p0, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mExecCommandId:I

    return p0
.end method

.method public getSppCommandId()I
    .registers 1

    .line 182
    iget p0, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mSppCommandId:I

    return p0
.end method

.method public hashCode()I
    .registers 3

    .line 205
    iget v0, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mSppCommandId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mExecCommandId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mCommandData:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SppCommand{mSppCommandId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mSppCommandId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mExecCommandId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mExecCommandId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mCommandData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/soap/command/SppCommand;->mCommandData:Lcom/android/server/wifi/hotspot2/soap/command/SppCommand$SppCommandData;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
