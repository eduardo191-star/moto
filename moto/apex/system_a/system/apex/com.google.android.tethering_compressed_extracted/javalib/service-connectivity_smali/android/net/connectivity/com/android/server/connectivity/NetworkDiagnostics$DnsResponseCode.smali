.class public final enum Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;
.super Ljava/lang/Enum;
.source "NetworkDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DnsResponseCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

.field public static final enum FORMERR:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

.field public static final enum NOERROR:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

.field public static final enum NOTIMP:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

.field public static final enum NXDOMAIN:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

.field public static final enum REFUSED:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

.field public static final enum SERVFAIL:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;
    .registers 6

    .line 123
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->NOERROR:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->FORMERR:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->SERVFAIL:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    sget-object v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->NXDOMAIN:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->NOTIMP:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    sget-object v5, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->REFUSED:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    filled-new-array/range {v0 .. v5}, [Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 123
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    const-string v1, "NOERROR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->NOERROR:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    const-string v1, "FORMERR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->FORMERR:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    const-string v1, "SERVFAIL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->SERVFAIL:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    const-string v1, "NXDOMAIN"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->NXDOMAIN:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    const-string v1, "NOTIMP"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->NOTIMP:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    const-string v1, "REFUSED"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->REFUSED:Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->$values()[Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->$VALUES:[Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 123
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;
    .registers 2

    .line 123
    const-class v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;
    .registers 1

    .line 123
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->$VALUES:[Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    invoke-virtual {v0}, [Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/com/android/server/connectivity/NetworkDiagnostics$DnsResponseCode;

    return-object v0
.end method
