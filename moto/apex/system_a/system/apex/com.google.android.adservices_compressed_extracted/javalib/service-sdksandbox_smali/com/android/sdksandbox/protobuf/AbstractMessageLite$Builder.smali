.class public abstract Lcom/android/sdksandbox/protobuf/AbstractMessageLite$Builder;
.super Ljava/lang/Object;
.source "AbstractMessageLite.java"

# interfaces
.implements Lcom/android/sdksandbox/protobuf/MessageLite$Builder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/protobuf/AbstractMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static newUninitializedMessageException(Lcom/android/sdksandbox/protobuf/MessageLite;)Lcom/android/sdksandbox/protobuf/UninitializedMessageException;
    .registers 2

    .line 368
    new-instance v0, Lcom/android/sdksandbox/protobuf/UninitializedMessageException;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/protobuf/UninitializedMessageException;-><init>(Lcom/android/sdksandbox/protobuf/MessageLite;)V

    return-object v0
.end method
