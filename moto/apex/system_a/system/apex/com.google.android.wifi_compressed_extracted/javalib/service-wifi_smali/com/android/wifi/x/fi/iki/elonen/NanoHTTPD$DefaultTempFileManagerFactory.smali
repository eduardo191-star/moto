.class Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultTempFileManagerFactory;
.super Ljava/lang/Object;
.source "NanoHTTPD.java"

# interfaces
.implements Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManagerFactory;


# direct methods
.method private constructor <init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;)V
    .registers 2

    .line 462
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultTempFileManagerFactory;-><init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;)V

    return-void
.end method


# virtual methods
.method public create()Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$TempFileManager;
    .registers 1

    .line 466
    new-instance p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultTempFileManager;

    invoke-direct {p0}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$DefaultTempFileManager;-><init>()V

    return-object p0
.end method
