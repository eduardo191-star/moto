.class public abstract Lcom/android/sdksandbox/protobuf/AbstractMessageLite;
.super Ljava/lang/Object;
.source "AbstractMessageLite.java"

# interfaces
.implements Lcom/android/sdksandbox/protobuf/MessageLite;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/protobuf/AbstractMessageLite$Builder;
    }
.end annotation


# instance fields
.field protected memoizedHashCode:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput v0, p0, Lcom/android/sdksandbox/protobuf/AbstractMessageLite;->memoizedHashCode:I

    return-void
.end method


# virtual methods
.method newUninitializedMessageException()Lcom/android/sdksandbox/protobuf/UninitializedMessageException;
    .registers 2

    .line 98
    new-instance v0, Lcom/android/sdksandbox/protobuf/UninitializedMessageException;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/protobuf/UninitializedMessageException;-><init>(Lcom/android/sdksandbox/protobuf/MessageLite;)V

    return-object v0
.end method
