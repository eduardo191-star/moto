.class public final enum Lcom/android/server/uwb/UciLogModeStore$Mode;
.super Ljava/lang/Enum;
.source "UciLogModeStore.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/uwb/UciLogModeStore$Mode;

.field public static final enum DISABLED:Lcom/android/server/uwb/UciLogModeStore$Mode;

.field public static final enum FILTERED:Lcom/android/server/uwb/UciLogModeStore$Mode;

.field public static final enum UNFILTERED:Lcom/android/server/uwb/UciLogModeStore$Mode;


# instance fields
.field private final mMode:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$I5hFH1U9d6sqxCJ4qYws6bOolX4(Ljava/lang/String;Lcom/android/server/uwb/UciLogModeStore$Mode;)Z
    .registers 3

    .line 60
    invoke-virtual {p1}, Lcom/android/server/uwb/UciLogModeStore$Mode;->getMode()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 61
    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 60
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static synthetic $values()[Lcom/android/server/uwb/UciLogModeStore$Mode;
    .registers 3

    .line 38
    sget-object v0, Lcom/android/server/uwb/UciLogModeStore$Mode;->DISABLED:Lcom/android/server/uwb/UciLogModeStore$Mode;

    sget-object v1, Lcom/android/server/uwb/UciLogModeStore$Mode;->FILTERED:Lcom/android/server/uwb/UciLogModeStore$Mode;

    sget-object v2, Lcom/android/server/uwb/UciLogModeStore$Mode;->UNFILTERED:Lcom/android/server/uwb/UciLogModeStore$Mode;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/uwb/UciLogModeStore$Mode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 39
    new-instance v0, Lcom/android/server/uwb/UciLogModeStore$Mode;

    const/4 v1, 0x0

    const-string v2, "disabled"

    const-string v3, "DISABLED"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/uwb/UciLogModeStore$Mode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/uwb/UciLogModeStore$Mode;->DISABLED:Lcom/android/server/uwb/UciLogModeStore$Mode;

    .line 40
    new-instance v0, Lcom/android/server/uwb/UciLogModeStore$Mode;

    const/4 v1, 0x1

    const-string v2, "filtered"

    const-string v3, "FILTERED"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/uwb/UciLogModeStore$Mode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/uwb/UciLogModeStore$Mode;->FILTERED:Lcom/android/server/uwb/UciLogModeStore$Mode;

    .line 41
    new-instance v0, Lcom/android/server/uwb/UciLogModeStore$Mode;

    const/4 v1, 0x2

    const-string v2, "unfiltered"

    const-string v3, "UNFILTERED"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/uwb/UciLogModeStore$Mode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/android/server/uwb/UciLogModeStore$Mode;->UNFILTERED:Lcom/android/server/uwb/UciLogModeStore$Mode;

    .line 38
    invoke-static {}, Lcom/android/server/uwb/UciLogModeStore$Mode;->$values()[Lcom/android/server/uwb/UciLogModeStore$Mode;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/UciLogModeStore$Mode;->$VALUES:[Lcom/android/server/uwb/UciLogModeStore$Mode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 45
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 46
    iput-object p3, p0, Lcom/android/server/uwb/UciLogModeStore$Mode;->mMode:Ljava/lang/String;

    return-void
.end method

.method public static fromName(Ljava/lang/String;)Ljava/util/Optional;
    .registers 3

    .line 59
    invoke-static {}, Lcom/android/server/uwb/UciLogModeStore$Mode;->values()[Lcom/android/server/uwb/UciLogModeStore$Mode;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/uwb/UciLogModeStore$Mode$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/UciLogModeStore$Mode$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    .line 60
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 62
    invoke-interface {p0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/uwb/UciLogModeStore$Mode;
    .registers 2

    .line 38
    const-class v0, Lcom/android/server/uwb/UciLogModeStore$Mode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/UciLogModeStore$Mode;

    return-object p0
.end method

.method public static values()[Lcom/android/server/uwb/UciLogModeStore$Mode;
    .registers 1

    .line 38
    sget-object v0, Lcom/android/server/uwb/UciLogModeStore$Mode;->$VALUES:[Lcom/android/server/uwb/UciLogModeStore$Mode;

    invoke-virtual {v0}, [Lcom/android/server/uwb/UciLogModeStore$Mode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/uwb/UciLogModeStore$Mode;

    return-object v0
.end method


# virtual methods
.method public getMode()Ljava/lang/String;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/android/server/uwb/UciLogModeStore$Mode;->mMode:Ljava/lang/String;

    return-object p0
.end method
