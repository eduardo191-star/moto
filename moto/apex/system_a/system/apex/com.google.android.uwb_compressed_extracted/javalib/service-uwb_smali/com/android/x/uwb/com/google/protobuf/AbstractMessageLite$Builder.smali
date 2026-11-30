.class public abstract Lcom/android/x/uwb/com/google/protobuf/AbstractMessageLite$Builder;
.super Ljava/lang/Object;
.source "AbstractMessageLite.java"

# interfaces
.implements Lcom/android/x/uwb/com/google/protobuf/MessageLite$Builder;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static newUninitializedMessageException(Lcom/android/x/uwb/com/google/protobuf/MessageLite;)Lcom/android/x/uwb/com/google/protobuf/UninitializedMessageException;
    .registers 2

    .line 392
    new-instance v0, Lcom/android/x/uwb/com/google/protobuf/UninitializedMessageException;

    invoke-direct {v0, p0}, Lcom/android/x/uwb/com/google/protobuf/UninitializedMessageException;-><init>(Lcom/android/x/uwb/com/google/protobuf/MessageLite;)V

    return-object v0
.end method
