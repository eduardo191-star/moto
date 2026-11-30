.class final Lcom/android/sdksandbox/protobuf/ExtensionSchemaLite;
.super Lcom/android/sdksandbox/protobuf/ExtensionSchema;
.source "ExtensionSchemaLite.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/android/sdksandbox/protobuf/ExtensionSchema;-><init>()V

    return-void
.end method


# virtual methods
.method getExtensions(Ljava/lang/Object;)Lcom/android/sdksandbox/protobuf/FieldSet;
    .registers 2

    .line 27
    invoke-static {p1}, Lcom/android/sdksandbox/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method getMutableExtensions(Ljava/lang/Object;)Lcom/android/sdksandbox/protobuf/FieldSet;
    .registers 2

    .line 37
    invoke-static {p1}, Lcom/android/sdksandbox/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method hasExtensions(Lcom/android/sdksandbox/protobuf/MessageLite;)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method makeImmutable(Ljava/lang/Object;)V
    .registers 2

    .line 42
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/protobuf/ExtensionSchemaLite;->getExtensions(Ljava/lang/Object;)Lcom/android/sdksandbox/protobuf/FieldSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/sdksandbox/protobuf/FieldSet;->makeImmutable()V

    return-void
.end method
