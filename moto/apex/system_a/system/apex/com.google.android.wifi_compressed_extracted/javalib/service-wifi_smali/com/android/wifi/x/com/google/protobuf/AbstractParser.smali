.class public abstract Lcom/android/wifi/x/com/google/protobuf/AbstractParser;
.super Ljava/lang/Object;
.source "AbstractParser.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/Parser;


# static fields
.field private static final EMPTY_REGISTRY:Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 52
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/com/google/protobuf/AbstractParser;->EMPTY_REGISTRY:Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
