.class abstract Lcom/android/server/deviceconfig/internal/protobuf/ExtensionSchema;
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
.method abstract getExtensions(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/FieldSet;
.end method

.method abstract getMutableExtensions(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/FieldSet;
.end method

.method abstract hasExtensions(Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;)Z
.end method

.method abstract makeImmutable(Ljava/lang/Object;)V
.end method
