.class public abstract Lcom/android/server/deviceconfig/internal/protobuf/AbstractParser;
.super Ljava/lang/Object;
.source "AbstractParser.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/protobuf/Parser;


# static fields
.field private static final EMPTY_REGISTRY:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 52
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/AbstractParser;->EMPTY_REGISTRY:Lcom/android/server/deviceconfig/internal/protobuf/ExtensionRegistryLite;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
