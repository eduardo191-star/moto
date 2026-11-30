.class abstract Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;
.super Ljava/lang/Object;
.source "ExtensionSchema.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract extensionNumber(Ljava/util/Map$Entry;)I
.end method

.method abstract getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;
.end method

.method abstract getMutableExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;
.end method

.method abstract hasExtensions(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Z
.end method

.method abstract makeImmutable(Ljava/lang/Object;)V
.end method

.method abstract serializeExtension(Lcom/android/permission/jarjar/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V
.end method
