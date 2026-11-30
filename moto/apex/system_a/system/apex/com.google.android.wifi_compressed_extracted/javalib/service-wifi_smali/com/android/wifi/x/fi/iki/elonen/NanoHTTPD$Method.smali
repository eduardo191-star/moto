.class public final enum Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;
.super Ljava/lang/Enum;
.source "NanoHTTPD.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

.field public static final enum CONNECT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

.field public static final enum DELETE:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

.field public static final enum GET:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

.field public static final enum HEAD:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

.field public static final enum OPTIONS:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

.field public static final enum PATCH:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

.field public static final enum POST:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

.field public static final enum PUT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

.field public static final enum TRACE:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;


# direct methods
.method private static synthetic $values()[Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;
    .registers 9

    .line 1152
    sget-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->GET:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    sget-object v1, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->PUT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    sget-object v2, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->POST:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    sget-object v3, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->DELETE:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    sget-object v4, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->HEAD:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    sget-object v5, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->OPTIONS:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    sget-object v6, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->TRACE:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    sget-object v7, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->CONNECT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    sget-object v8, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->PATCH:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    filled-new-array/range {v0 .. v8}, [Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 1153
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    const-string v1, "GET"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->GET:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    .line 1154
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    const-string v1, "PUT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->PUT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    .line 1155
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    const-string v1, "POST"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->POST:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    .line 1156
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    const-string v1, "DELETE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->DELETE:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    .line 1157
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    const-string v1, "HEAD"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->HEAD:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    .line 1158
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    const-string v1, "OPTIONS"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->OPTIONS:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    .line 1159
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    const-string v1, "TRACE"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->TRACE:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    .line 1160
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    const-string v1, "CONNECT"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->CONNECT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    .line 1161
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    const-string v1, "PATCH"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->PATCH:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    .line 1152
    invoke-static {}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->$values()[Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->$VALUES:[Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 1152
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method static lookup(Ljava/lang/String;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;
    .registers 6

    .line 1164
    invoke-static {}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->values()[Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_18

    aget-object v3, v0, v2

    .line 1165
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_15

    return-object v3

    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_18
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;
    .registers 2

    .line 1152
    const-class v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    return-object p0
.end method

.method public static values()[Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;
    .registers 1

    .line 1152
    sget-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->$VALUES:[Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    invoke-virtual {v0}, [Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Method;

    return-object v0
.end method
