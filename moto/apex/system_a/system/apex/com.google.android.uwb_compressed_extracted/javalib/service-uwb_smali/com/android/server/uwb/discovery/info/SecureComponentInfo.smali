.class public Lcom/android/server/uwb/discovery/info/SecureComponentInfo;
.super Ljava/lang/Object;
.source "SecureComponentInfo.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "SecureComponentInfo"


# instance fields
.field public final secid:I

.field public final secureComponentProtocolType:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

.field public final secureComponentType:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

.field public final staticIndication:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(ZILcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;)V
    .registers 5

    .line 229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 230
    iput-boolean p1, p0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->staticIndication:Z

    .line 231
    iput p2, p0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->secid:I

    .line 232
    iput-object p3, p0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->secureComponentType:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    .line 233
    iput-object p4, p0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->secureComponentProtocolType:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    return-void
.end method

.method public static fromBytes([B)Lcom/android/server/uwb/discovery/info/SecureComponentInfo;
    .registers 7

    .line 150
    invoke-static {p0}, Lcom/android/server/uwb/util/ArrayUtils;->isEmpty([B)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    .line 151
    const-string p0, "Failed to convert empty into UWB Secure Component info."

    invoke-static {p0}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->logw(Ljava/lang/String;)V

    return-object v1

    .line 155
    :cond_d
    array-length v0, p0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_17

    .line 156
    const-string p0, "Failed to convert bytes into UWB Secure Component info due to invalid data size."

    invoke-static {p0}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->logw(Ljava/lang/String;)V

    return-object v1

    :cond_17
    const/4 v0, 0x0

    .line 162
    aget-byte v3, p0, v0

    and-int/lit8 v4, v3, -0x80

    const/4 v5, 0x1

    if-eqz v4, :cond_20

    move v0, v5

    :cond_20
    const/16 v4, 0x7f

    and-int/2addr v3, v4

    if-lt v3, v2, :cond_50

    if-le v3, v4, :cond_28

    goto :goto_50

    .line 168
    :cond_28
    aget-byte v2, p0, v5

    and-int/lit8 v2, v2, -0x10

    ushr-int/lit8 v2, v2, 0x4

    .line 169
    invoke-static {v2}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;->valueOf(I)Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    move-result-object v2

    if-nez v2, :cond_3a

    .line 172
    const-string p0, "Failed to convert bytes into UWB Secure Component info due to invalid Secure Component Type"

    invoke-static {p0}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->logw(Ljava/lang/String;)V

    return-object v1

    .line 177
    :cond_3a
    aget-byte p0, p0, v5

    and-int/lit8 p0, p0, 0xf

    .line 178
    invoke-static {p0}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;->valueOf(I)Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    move-result-object p0

    if-nez p0, :cond_4a

    .line 181
    const-string p0, "Failed to convert bytes into UWB Secure Component info due to invalid Secure Component Protocol Type"

    invoke-static {p0}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->logw(Ljava/lang/String;)V

    return-object v1

    .line 187
    :cond_4a
    new-instance v1, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;

    invoke-direct {v1, v0, v3, v2, p0}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;-><init>(ZILcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;)V

    return-object v1

    .line 165
    :cond_50
    :goto_50
    const-string p0, "Failed to convert bytes into UWB Secure Component info due to invalid secid"

    invoke-static {p0}, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->logw(Ljava/lang/String;)V

    return-object v1
.end method

.method private static logw(Ljava/lang/String;)V
    .registers 2

    .line 260
    sget-object v0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static size()I
    .registers 1

    .line 0
    const/4 v0, 0x2

    return v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SecureComponentInfo: staticIndication="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 239
    iget-boolean v1, p0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->staticIndication:Z

    .line 240
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " secid="

    .line 241
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->secid:I

    .line 242
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " secureComponentType="

    .line 243
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->secureComponentType:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentType;

    .line 244
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " secureComponentProtocolType="

    .line 245
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/discovery/info/SecureComponentInfo;->secureComponentProtocolType:Lcom/android/server/uwb/discovery/info/SecureComponentInfo$SecureComponentProtocolType;

    .line 246
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 247
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
