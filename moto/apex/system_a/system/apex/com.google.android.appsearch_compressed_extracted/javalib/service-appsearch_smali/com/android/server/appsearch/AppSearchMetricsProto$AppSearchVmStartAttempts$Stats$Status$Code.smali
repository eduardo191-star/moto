.class public final enum Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;
.super Ljava/lang/Enum;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;",
        ">;",
        "Lcom/android/server/appsearch/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

.field public static final enum ERROR:Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

.field public static final enum SUCCESS:Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

.field public static final enum TIMEOUT:Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

.field public static final enum UNKNOWN:Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 1
    new-instance v0, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 2
    .line 3
    const-string v1, "UNKNOWN"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;-><init>(Ljava/lang/String;II)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;->UNKNOWN:Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 10
    .line 11
    new-instance v1, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 12
    .line 13
    const-string v2, "SUCCESS"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v1, v2, v3, v3}, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;-><init>(Ljava/lang/String;II)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;->SUCCESS:Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 20
    .line 21
    new-instance v2, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 22
    .line 23
    const-string v3, "TIMEOUT"

    .line 24
    .line 25
    const/4 v4, 0x2

    .line 26
    invoke-direct {v2, v3, v4, v4}, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;-><init>(Ljava/lang/String;II)V

    .line 27
    .line 28
    .line 29
    sput-object v2, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;->TIMEOUT:Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 30
    .line 31
    new-instance v3, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 32
    .line 33
    const-string v4, "ERROR"

    .line 34
    .line 35
    const/4 v5, 0x3

    .line 36
    invoke-direct {v3, v4, v5, v5}, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;-><init>(Ljava/lang/String;II)V

    .line 37
    .line 38
    .line 39
    sput-object v3, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;->ERROR:Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 40
    .line 41
    filled-new-array {v0, v1, v2, v3}, [Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    sput-object v0, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;->$VALUES:[Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 46
    .line 47
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;->value:I

    .line 5
    .line 6
    return-void
.end method

.method public static forNumber(I)Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;
    .registers 2

    .line 1
    if-eqz p0, :cond_16

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-eq p0, v0, :cond_13

    .line 5
    .line 6
    const/4 v0, 0x2

    .line 7
    if-eq p0, v0, :cond_10

    .line 8
    .line 9
    const/4 v0, 0x3

    .line 10
    if-eq p0, v0, :cond_d

    .line 11
    .line 12
    const/4 p0, 0x0

    .line 13
    return-object p0

    .line 14
    :cond_d
    sget-object p0, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;->ERROR:Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 15
    .line 16
    return-object p0

    .line 17
    :cond_10
    sget-object p0, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;->TIMEOUT:Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 18
    .line 19
    return-object p0

    .line 20
    :cond_13
    sget-object p0, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;->SUCCESS:Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 21
    .line 22
    return-object p0

    .line 23
    :cond_16
    sget-object p0, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;->UNKNOWN:Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 24
    .line 25
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;
    .registers 2

    .line 1
    const-class v0, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;->$VALUES:[Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;->value:I

    .line 2
    .line 3
    return p0
.end method
