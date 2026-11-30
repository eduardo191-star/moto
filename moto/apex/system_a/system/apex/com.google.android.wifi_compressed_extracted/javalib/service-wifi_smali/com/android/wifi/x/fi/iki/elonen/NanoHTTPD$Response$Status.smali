.class public final enum Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;
.super Ljava/lang/Enum;
.source "NanoHTTPD.java"

# interfaces
.implements Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$IStatus;


# static fields
.field private static final synthetic $VALUES:[Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum ACCEPTED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum BAD_REQUEST:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum CONFLICT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum CREATED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum FORBIDDEN:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum INTERNAL_ERROR:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum METHOD_NOT_ALLOWED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum NOT_ACCEPTABLE:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum NOT_FOUND:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum NOT_IMPLEMENTED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum NOT_MODIFIED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum NO_CONTENT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum OK:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum PARTIAL_CONTENT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum RANGE_NOT_SATISFIABLE:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum REDIRECT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum REQUEST_TIMEOUT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum SWITCH_PROTOCOL:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum TEMPORARY_REDIRECT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum UNAUTHORIZED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

.field public static final enum UNSUPPORTED_HTTP_VERSION:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;


# instance fields
.field private final description:Ljava/lang/String;

.field private final requestStatus:I


# direct methods
.method private static synthetic $values()[Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;
    .registers 22

    .line 1188
    sget-object v1, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->SWITCH_PROTOCOL:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v2, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->OK:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v3, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->CREATED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v4, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->ACCEPTED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v5, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->NO_CONTENT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v6, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->PARTIAL_CONTENT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v7, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->REDIRECT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v8, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->TEMPORARY_REDIRECT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v9, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->NOT_MODIFIED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v10, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->BAD_REQUEST:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v11, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->UNAUTHORIZED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v12, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->FORBIDDEN:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v13, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->NOT_FOUND:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v14, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->METHOD_NOT_ALLOWED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v15, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->NOT_ACCEPTABLE:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v16, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->REQUEST_TIMEOUT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v17, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->CONFLICT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v18, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->RANGE_NOT_SATISFIABLE:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v19, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->INTERNAL_ERROR:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v20, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->NOT_IMPLEMENTED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    sget-object v21, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->UNSUPPORTED_HTTP_VERSION:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    filled-new-array/range {v1 .. v21}, [Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 1189
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x65

    const-string v2, "Switching Protocols"

    const-string v3, "SWITCH_PROTOCOL"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->SWITCH_PROTOCOL:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1190
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/4 v1, 0x1

    const/16 v2, 0xc8

    const-string v3, "OK"

    invoke-direct {v0, v3, v1, v2, v3}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->OK:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1191
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0xc9

    const-string v2, "Created"

    const-string v3, "CREATED"

    const/4 v4, 0x2

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->CREATED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1192
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0xca

    const-string v2, "Accepted"

    const-string v3, "ACCEPTED"

    const/4 v4, 0x3

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->ACCEPTED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1193
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0xcc

    const-string v2, "No Content"

    const-string v3, "NO_CONTENT"

    const/4 v4, 0x4

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->NO_CONTENT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1194
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0xce

    const-string v2, "Partial Content"

    const-string v3, "PARTIAL_CONTENT"

    const/4 v4, 0x5

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->PARTIAL_CONTENT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1195
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x12d

    const-string v2, "Moved Permanently"

    const-string v3, "REDIRECT"

    const/4 v4, 0x6

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->REDIRECT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1196
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x12e

    const-string v2, "Moved Temporarily"

    const-string v3, "TEMPORARY_REDIRECT"

    const/4 v4, 0x7

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->TEMPORARY_REDIRECT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1197
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x130

    const-string v2, "Not Modified"

    const-string v3, "NOT_MODIFIED"

    const/16 v4, 0x8

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->NOT_MODIFIED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1198
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x190

    const-string v2, "Bad Request"

    const-string v3, "BAD_REQUEST"

    const/16 v4, 0x9

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->BAD_REQUEST:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1199
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x191

    const-string v2, "Unauthorized"

    const-string v3, "UNAUTHORIZED"

    const/16 v4, 0xa

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->UNAUTHORIZED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1200
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x193

    const-string v2, "Forbidden"

    const-string v3, "FORBIDDEN"

    const/16 v4, 0xb

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->FORBIDDEN:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1201
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x194

    const-string v2, "Not Found"

    const-string v3, "NOT_FOUND"

    const/16 v4, 0xc

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->NOT_FOUND:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1202
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x195

    const-string v2, "Method Not Allowed"

    const-string v3, "METHOD_NOT_ALLOWED"

    const/16 v4, 0xd

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->METHOD_NOT_ALLOWED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1203
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x196

    const-string v2, "Not Acceptable"

    const-string v3, "NOT_ACCEPTABLE"

    const/16 v4, 0xe

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->NOT_ACCEPTABLE:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1204
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x198

    const-string v2, "Request Timeout"

    const-string v3, "REQUEST_TIMEOUT"

    const/16 v4, 0xf

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->REQUEST_TIMEOUT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1205
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x199

    const-string v2, "Conflict"

    const-string v3, "CONFLICT"

    const/16 v4, 0x10

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->CONFLICT:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1206
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x1a0

    const-string v2, "Requested Range Not Satisfiable"

    const-string v3, "RANGE_NOT_SATISFIABLE"

    const/16 v4, 0x11

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->RANGE_NOT_SATISFIABLE:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1207
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x1f4

    const-string v2, "Internal Server Error"

    const-string v3, "INTERNAL_ERROR"

    const/16 v4, 0x12

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->INTERNAL_ERROR:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1208
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x1f5

    const-string v2, "Not Implemented"

    const-string v3, "NOT_IMPLEMENTED"

    const/16 v4, 0x13

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->NOT_IMPLEMENTED:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1209
    new-instance v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    const/16 v1, 0x1f9

    const-string v2, "HTTP Version Not Supported"

    const-string v3, "UNSUPPORTED_HTTP_VERSION"

    const/16 v4, 0x14

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->UNSUPPORTED_HTTP_VERSION:Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    .line 1188
    invoke-static {}, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->$values()[Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->$VALUES:[Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .registers 5

    .line 1215
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1216
    iput p3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->requestStatus:I

    .line 1217
    iput-object p4, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->description:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;
    .registers 2

    .line 1188
    const-class v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    return-object p0
.end method

.method public static values()[Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;
    .registers 1

    .line 1188
    sget-object v0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->$VALUES:[Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    invoke-virtual {v0}, [Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;

    return-object v0
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .registers 3

    .line 1222
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->requestStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response$Status;->description:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
