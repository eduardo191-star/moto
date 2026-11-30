.class public interface abstract Landroid/net/http/Proxy$HttpConnectCallback;
.super Ljava/lang/Object;
.source "Proxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/Proxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "HttpConnectCallback"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/Proxy$HttpConnectCallback$OnResponseReceivedAction;,
        Landroid/net/http/Proxy$HttpConnectCallback$Request;
    }
.end annotation


# static fields
.field public static final blacklist RESPONSE_ACTION_CLOSE:I = 0x0

.field public static final blacklist RESPONSE_ACTION_PROCEED:I = 0x1


# virtual methods
.method public abstract blacklist onBeforeRequest(Landroid/net/http/Proxy$HttpConnectCallback$Request;)V
.end method

.method public abstract blacklist onResponseReceived(Ljava/util/List;I)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;I)I"
        }
    .end annotation
.end method
