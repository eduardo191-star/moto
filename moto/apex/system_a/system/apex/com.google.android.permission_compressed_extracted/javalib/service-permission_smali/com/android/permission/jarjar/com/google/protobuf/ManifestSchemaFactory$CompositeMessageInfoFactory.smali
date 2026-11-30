.class Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;
.super Ljava/lang/Object;
.source "ManifestSchemaFactory.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CompositeMessageInfoFactory"
.end annotation


# instance fields
.field private factories:[Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;


# direct methods
.method varargs constructor <init>([Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;)V
    .registers 2

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;->factories:[Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;

    return-void
.end method


# virtual methods
.method public isSupported(Ljava/lang/Class;)Z
    .registers 6

    .line 94
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;->factories:[Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    if-ge v2, v0, :cond_14

    aget-object v3, p0, v2

    .line 95
    invoke-interface {v3, p1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;->isSupported(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_14
    return v1
.end method

.method public messageInfoFor(Ljava/lang/Class;)Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;
    .registers 6

    .line 104
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;->factories:[Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_4
    if-ge v1, v0, :cond_16

    aget-object v2, p0, v1

    .line 105
    invoke-interface {v2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;->isSupported(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_13

    .line 106
    invoke-interface {v2, p1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageInfoFactory;->messageInfoFor(Ljava/lang/Class;)Lcom/android/permission/jarjar/com/google/protobuf/MessageInfo;

    move-result-object p0

    return-object p0

    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 109
    :cond_16
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 110
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "No factory is available for message type: "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
