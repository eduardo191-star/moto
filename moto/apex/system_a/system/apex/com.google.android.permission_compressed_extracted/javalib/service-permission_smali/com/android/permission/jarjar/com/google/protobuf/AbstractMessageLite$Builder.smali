.class public abstract Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite$Builder;
.super Ljava/lang/Object;
.source "AbstractMessageLite.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/MessageLite$Builder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/google/protobuf/AbstractMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static newUninitializedMessageException(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Lcom/android/permission/jarjar/com/google/protobuf/UninitializedMessageException;
    .registers 2

    .line 392
    new-instance v0, Lcom/android/permission/jarjar/com/google/protobuf/UninitializedMessageException;

    invoke-direct {v0, p0}, Lcom/android/permission/jarjar/com/google/protobuf/UninitializedMessageException;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)V

    return-object v0
.end method
