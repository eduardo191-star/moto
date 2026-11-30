.class public Lcom/android/server/uwb/UwbConfigurationManager;
.super Ljava/lang/Object;
.source "UwbConfigurationManager.java"


# instance fields
.field private final mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/jni/NativeUwbManager;Lcom/android/server/uwb/UwbInjector;)V
    .registers 3

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/android/server/uwb/UwbConfigurationManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    .line 43
    iput-object p2, p0, Lcom/android/server/uwb/UwbConfigurationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-void
.end method


# virtual methods
.method public decodeTLV(Ljava/lang/String;Lcom/android/server/uwb/data/UwbTlvData;Ljava/lang/Class;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Landroid/util/Pair;
    .registers 9

    const/4 v0, 0x2

    .line 178
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    .line 162
    const-string v2, "UwbConfManager"

    if-eqz p2, :cond_63

    .line 163
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbTlvData;->getStatus()I

    move-result v3

    .line 168
    iget-object p0, p0, Lcom/android/server/uwb/UwbConfigurationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-static {p1, p0}, Lcom/android/server/uwb/params/TlvDecoder;->getDecoder(Ljava/lang/String;Lcom/android/server/uwb/UwbInjector;)Lcom/android/server/uwb/params/TlvDecoder;

    move-result-object p0

    if-nez p0, :cond_24

    .line 170
    const-string p0, "unsupported decoder protocol type"

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 174
    :cond_24
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbTlvData;->getLength()I

    move-result p1

    .line 175
    new-instance v3, Lcom/android/server/uwb/params/TlvDecoderBuffer;

    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbTlvData;->getTlv()[B

    move-result-object p2

    invoke-direct {v3, p2, p1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;-><init>([BI)V

    .line 176
    invoke-virtual {v3}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->parse()Z

    move-result p1

    if-nez p1, :cond_41

    .line 177
    const-string p0, "Failed to parse tlvs"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 182
    :cond_41
    :try_start_41
    invoke-virtual {p0, v3, p3, p4}, Lcom/android/server/uwb/params/TlvDecoder;->getParams(Lcom/android/server/uwb/params/TlvDecoderBuffer;Ljava/lang/Class;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object p0
    :try_end_45
    .catch Ljava/lang/IllegalArgumentException; {:try_start_41 .. :try_end_45} :catch_46

    goto :goto_4d

    :catch_46
    move-exception p0

    .line 184
    const-string p1, "Failed to decode"

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object p0, v1

    :goto_4d
    if-nez p0, :cond_59

    .line 187
    const-string p0, "Failed to get params from tlvs"

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :cond_59
    const/4 p1, 0x0

    .line 190
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 165
    :cond_63
    const-string p0, "TlvData is null or size of TlvData is zero"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method public getAppConfigurations(ILjava/lang/String;[BLjava/lang/Class;Ljava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Landroid/util/Pair;
    .registers 15

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getAppConfigurations for protocol: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbConfManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    const-string v0, "radar"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 135
    iget-object v2, p0, Lcom/android/server/uwb/UwbConfigurationManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    if-eqz v0, :cond_27

    .line 132
    array-length v4, p3

    array-length v5, p3

    move v3, p1

    move-object v6, p3

    move-object v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/uwb/jni/NativeUwbManager;->getRadarAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbTlvData;

    move-result-object p1

    goto :goto_30

    :cond_27
    move v3, p1

    move-object v6, p3

    move-object v7, p5

    .line 135
    array-length v4, v6

    array-length v5, v6

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/uwb/jni/NativeUwbManager;->getAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbTlvData;

    move-result-object p1

    .line 138
    :goto_30
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p5, "getAppConfigurations respData: "

    invoke-direct {p3, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_3e

    .line 139
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbTlvData;->toString()Ljava/lang/String;

    move-result-object p5

    goto :goto_40

    :cond_3e
    const-string p5, "null"

    :goto_40
    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 138
    invoke-static {v1, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    invoke-virtual {p0, p2, p1, p4, p6}, Lcom/android/server/uwb/UwbConfigurationManager;->decodeTLV(Ljava/lang/String;Lcom/android/server/uwb/data/UwbTlvData;Ljava/lang/Class;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method public getCapsInfo(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Landroid/util/Pair;
    .registers 8

    .line 149
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getCapsInfo for protocol: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbConfManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    iget-object v0, p0, Lcom/android/server/uwb/UwbConfigurationManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {v0, p3}, Lcom/android/server/uwb/jni/NativeUwbManager;->getCapsInfo(Ljava/lang/String;)Lcom/android/server/uwb/data/UwbTlvData;

    move-result-object p3

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "getCapsInfo respData: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p3, :cond_27

    .line 152
    invoke-virtual {p3}, Lcom/android/server/uwb/data/UwbTlvData;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_29

    :cond_27
    const-string v2, "null"

    :goto_29
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 151
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    invoke-virtual {p0, p1, p3, p2, p4}, Lcom/android/server/uwb/UwbConfigurationManager;->decodeTLV(Ljava/lang/String;Lcom/android/server/uwb/data/UwbTlvData;Ljava/lang/Class;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method public setAppConfigurations(ILcom/android/x/uwb/com/google/uwb/support/base/Params;Ljava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)I
    .registers 14

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setAppConfigurations for protocol: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getProtocolName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbConfManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getProtocolName()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/uwb/UwbConfigurationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-static {v0, v2}, Lcom/android/server/uwb/params/TlvEncoder;->getEncoder(Ljava/lang/String;Lcom/android/server/uwb/UwbInjector;)Lcom/android/server/uwb/params/TlvEncoder;

    move-result-object v0

    const/4 v2, 0x2

    if-nez v0, :cond_2a

    .line 57
    const-string p0, "unsupported encoder protocol type"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 61
    :cond_2a
    invoke-virtual {v0, p2, p4}, Lcom/android/server/uwb/params/TlvEncoder;->getTlvBuffer(Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p4

    .line 63
    invoke-virtual {p4}, Lcom/android/server/uwb/params/TlvBuffer;->getNoOfParams()I

    move-result v0

    if-eqz v0, :cond_7b

    .line 64
    invoke-virtual {p4}, Lcom/android/server/uwb/params/TlvBuffer;->getByteArray()[B

    move-result-object v7

    .line 66
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getProtocolName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "radar"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    .line 71
    iget-object v3, p0, Lcom/android/server/uwb/UwbConfigurationManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    if-eqz p2, :cond_52

    .line 68
    invoke-virtual {p4}, Lcom/android/server/uwb/params/TlvBuffer;->getNoOfParams()I

    move-result v5

    array-length v6, v7

    move v4, p1

    move-object v8, p3

    .line 67
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/uwb/jni/NativeUwbManager;->setRadarAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbConfigStatusData;

    move-result-object p0

    goto :goto_5d

    :cond_52
    move v4, p1

    move-object v8, p3

    .line 72
    invoke-virtual {p4}, Lcom/android/server/uwb/params/TlvBuffer;->getNoOfParams()I

    move-result v5

    array-length v6, v7

    .line 71
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/uwb/jni/NativeUwbManager;->setAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbConfigStatusData;

    move-result-object p0

    :goto_5d
    if-eqz p0, :cond_75

    .line 76
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "setAppConfigurations respData: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    invoke-virtual {p0}, Lcom/android/server/uwb/data/UwbConfigStatusData;->getStatus()I

    move-result p0

    return p0

    .line 79
    :cond_75
    const-string p0, "appConfigList is null or size of appConfigList is zero"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_7b
    const/4 p0, 0x0

    return p0
.end method

.method public setRfTestAppConfigurations(ILcom/android/x/uwb/com/google/uwb/support/base/Params;Ljava/lang/String;)I
    .registers 13

    .line 94
    const-string v0, "setRfTestAppConfigurations"

    const-string v1, "UwbConfManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getProtocolName()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/uwb/UwbConfigurationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 95
    invoke-static {v0, v2}, Lcom/android/server/uwb/params/TlvEncoder;->getEncoder(Ljava/lang/String;Lcom/android/server/uwb/UwbInjector;)Lcom/android/server/uwb/params/TlvEncoder;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/params/RfTestEncoder;

    const/4 v2, 0x2

    if-nez v0, :cond_1c

    .line 98
    const-string p0, "unsupported encoder protocol type"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 101
    :cond_1c
    invoke-virtual {v0, p2}, Lcom/android/server/uwb/params/RfTestEncoder;->getRfTestTlvBuffer(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p2

    .line 103
    invoke-virtual {p2}, Lcom/android/server/uwb/params/TlvBuffer;->getNoOfParams()I

    move-result v0

    if-eqz v0, :cond_55

    .line 104
    invoke-virtual {p2}, Lcom/android/server/uwb/params/TlvBuffer;->getByteArray()[B

    move-result-object v7

    .line 105
    iget-object v3, p0, Lcom/android/server/uwb/UwbConfigurationManager;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    .line 106
    invoke-virtual {p2}, Lcom/android/server/uwb/params/TlvBuffer;->getNoOfParams()I

    move-result v5

    array-length v6, v7

    move v4, p1

    move-object v8, p3

    .line 105
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/uwb/jni/NativeUwbManager;->setRfTestAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbConfigStatusData;

    move-result-object p0

    if-eqz p0, :cond_4f

    .line 109
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "setRfTestAppConfigurations respData: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    invoke-virtual {p0}, Lcom/android/server/uwb/data/UwbConfigStatusData;->getStatus()I

    move-result p0

    return p0

    .line 112
    :cond_4f
    const-string p0, "appConfigList is null or size of appConfigList is zero"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 116
    :cond_55
    const-string p0, "tlvBuffer is empty"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method
