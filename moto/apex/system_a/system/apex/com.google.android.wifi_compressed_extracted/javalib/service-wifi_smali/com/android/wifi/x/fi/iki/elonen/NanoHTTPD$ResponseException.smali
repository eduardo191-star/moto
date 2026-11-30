.class public final Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;
.super Ljava/lang/Exception;
.source "NanoHTTPD.java"


# static fields
.field private static final serialVersionUID:J = 0x5b2cc1565237327cL


# instance fields
.field private final status:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;


# direct methods
.method public constructor <init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;Ljava/lang/String;)V
    .registers 3

    .line 1531
    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 1532
    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;->status:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 4

    .line 1536
    invoke-direct {p0, p2, p3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1537
    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;->status:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    return-void
.end method


# virtual methods
.method public getStatus()Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;
    .registers 1

    .line 1541
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$ResponseException;->status:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    return-object p0
.end method
