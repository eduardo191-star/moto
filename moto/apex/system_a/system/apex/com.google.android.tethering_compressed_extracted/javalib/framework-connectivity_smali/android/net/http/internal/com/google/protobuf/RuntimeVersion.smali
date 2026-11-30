.class public final Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;
.super Ljava/lang/Object;
.source "RuntimeVersion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;,
        Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$ProtobufRuntimeVersionException;
    }
.end annotation


# static fields
.field public static final blacklist DOMAIN:Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

.field public static final blacklist MAJOR:I = 0x4

.field private static final blacklist MAX_WARNING_COUNT:I = 0x14

.field public static final blacklist MINOR:I = 0x20

.field public static final blacklist OSS_DOMAIN:Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

.field public static final blacklist OSS_MAJOR:I = 0x4

.field public static final blacklist OSS_MINOR:I = 0x20

.field public static final blacklist OSS_PATCH:I = 0x0

.field public static final blacklist OSS_SUFFIX:Ljava/lang/String; = ""

.field public static final blacklist PATCH:I = 0x0

.field public static final blacklist SUFFIX:Ljava/lang/String; = ""

.field private static final blacklist VERSION_STRING:Ljava/lang/String;

.field private static final blacklist logger:Ljava/util/logging/Logger;

.field static blacklist majorWarningLoggedCount:I

.field static blacklist minorWarningLoggedCount:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 4

    .line 28
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;->PUBLIC:Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->OSS_DOMAIN:Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    .line 34
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->OSS_DOMAIN:Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->DOMAIN:Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    .line 43
    const/4 v0, 0x0

    sput v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->majorWarningLoggedCount:I

    .line 46
    sput v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->minorWarningLoggedCount:I

    .line 48
    const/16 v1, 0x20

    const-string v2, ""

    const/4 v3, 0x4

    invoke-static {v3, v1, v0, v2}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->versionString(IIILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->VERSION_STRING:Ljava/lang/String;

    .line 49
    const-class v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist checkDisabled()Z
    .registers 2

    .line 156
    const-string v0, "TEMPORARILY_DISABLE_PROTOBUF_VERSION_CHECK"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 157
    .local v0, "disableFlag":Ljava/lang/String;
    if-eqz v0, :cond_12

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 158
    const/4 v1, 0x1

    return v1

    .line 161
    :cond_12
    const/4 v1, 0x0

    return v1
.end method

.method public static blacklist validateProtobufGencodeVersion(Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;IIILjava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p0, "domain"    # Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;
    .param p1, "major"    # I
    .param p2, "minor"    # I
    .param p3, "patch"    # I
    .param p4, "suffix"    # Ljava/lang/String;
    .param p5, "location"    # Ljava/lang/String;

    .line 68
    invoke-static/range {p0 .. p5}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->validateProtobufGencodeVersionImpl(Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;IIILjava/lang/String;Ljava/lang/String;)V

    .line 69
    return-void
.end method

.method private static blacklist validateProtobufGencodeVersionImpl(Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;IIILjava/lang/String;Ljava/lang/String;)V
    .registers 10
    .param p0, "domain"    # Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;
    .param p1, "major"    # I
    .param p2, "minor"    # I
    .param p3, "patch"    # I
    .param p4, "suffix"    # Ljava/lang/String;
    .param p5, "location"    # Ljava/lang/String;

    .line 74
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->checkDisabled()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 75
    return-void

    .line 78
    :cond_7
    if-ltz p1, :cond_a4

    if-ltz p2, :cond_a4

    if-ltz p3, :cond_a4

    .line 84
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->DOMAIN:Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    if-ne p0, v0, :cond_92

    .line 92
    const/4 v0, 0x0

    .line 95
    .local v0, "gencodeVersionString":Ljava/lang/String;
    const/4 v1, 0x4

    if-eq p1, v1, :cond_50

    .line 96
    const/4 v1, 0x3

    if-ne p1, v1, :cond_3a

    sget v1, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->majorWarningLoggedCount:I

    const/16 v2, 0x14

    if-ge v1, v2, :cond_3a

    .line 97
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->versionString(IIILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 98
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->logger:Ljava/util/logging/Logger;

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->VERSION_STRING:Ljava/lang/String;

    filled-new-array {v0, v2, p5}, [Ljava/lang/Object;

    move-result-object v2

    .line 99
    const-string v3, " Protobuf gencode version %s is exactly one major version older than the runtime version %s at %s. Please update the gencode to avoid compatibility violations in the next runtime release."

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 98
    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 104
    sget v1, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->majorWarningLoggedCount:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->majorWarningLoggedCount:I

    goto :goto_50

    .line 106
    :cond_3a
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$ProtobufRuntimeVersionException;

    .line 110
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->versionString(IIILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->VERSION_STRING:Ljava/lang/String;

    filled-new-array {p5, v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 107
    const-string v3, "Detected mismatched Protobuf Gencode/Runtime major versions when loading %s: gencode %s, runtime %s. Same major version is required."

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$ProtobufRuntimeVersionException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 115
    :cond_50
    :goto_50
    const/16 v1, 0x20

    if-lt v1, p2, :cond_7a

    if-ne p2, v1, :cond_59

    if-lez p3, :cond_59

    goto :goto_7a

    .line 127
    :cond_59
    const-string v1, ""

    invoke-virtual {p4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_79

    .line 128
    if-nez v0, :cond_67

    .line 129
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->versionString(IIILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 131
    :cond_67
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$ProtobufRuntimeVersionException;

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->VERSION_STRING:Ljava/lang/String;

    filled-new-array {p5, v0, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 132
    const-string v3, "Detected mismatched Protobuf Gencode/Runtime version suffixes when loading %s: gencode %s, runtime %s. Version suffixes must be the same."

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$ProtobufRuntimeVersionException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 137
    :cond_79
    return-void

    .line 116
    :cond_7a
    :goto_7a
    if-nez v0, :cond_80

    .line 117
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->versionString(IIILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 119
    :cond_80
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$ProtobufRuntimeVersionException;

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->VERSION_STRING:Ljava/lang/String;

    filled-new-array {p5, v0, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 120
    const-string v3, "Detected incompatible Protobuf Gencode/Runtime versions when loading %s: gencode %s, runtime %s. Runtime version cannot be older than the linked gencode version."

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$ProtobufRuntimeVersionException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 85
    .end local v0    # "gencodeVersionString":Ljava/lang/String;
    :cond_92
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$ProtobufRuntimeVersionException;

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->DOMAIN:Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$RuntimeDomain;

    filled-new-array {p5, p0, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 86
    const-string v2, "Detected mismatched Protobuf Gencode/Runtime domains when loading %s: gencode %s, runtime %s. Cross-domain usage of Protobuf is not supported."

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$ProtobufRuntimeVersionException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 79
    :cond_a4
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$ProtobufRuntimeVersionException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid gencode version: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 80
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion;->versionString(IIILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/RuntimeVersion$ProtobufRuntimeVersionException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist versionString(IIILjava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p0, "major"    # I
    .param p1, "minor"    # I
    .param p2, "patch"    # I
    .param p3, "suffix"    # Ljava/lang/String;

    .line 151
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, v1, v2, p3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%d.%d.%d%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
