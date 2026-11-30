.class public Lcom/android/wifi/x/org/ksoap2/transport/HttpResponseException;
.super Ljava/io/IOException;
.source "HttpResponseException.java"


# instance fields
.field private responseHeaders:Ljava/util/List;

.field private statusCode:I


# direct methods
.method public constructor <init>(Ljava/lang/String;ILjava/util/List;)V
    .registers 4

    .line 29
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 30
    iput p2, p0, Lcom/android/wifi/x/org/ksoap2/transport/HttpResponseException;->statusCode:I

    .line 31
    iput-object p3, p0, Lcom/android/wifi/x/org/ksoap2/transport/HttpResponseException;->responseHeaders:Ljava/util/List;

    return-void
.end method
