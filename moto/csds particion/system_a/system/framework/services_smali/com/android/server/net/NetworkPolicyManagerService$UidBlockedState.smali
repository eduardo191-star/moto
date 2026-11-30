.class final Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;
.super Ljava/lang/Object;
.source "NetworkPolicyManagerService.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/net/NetworkPolicyManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "UidBlockedState"
.end annotation


# static fields
.field private static final ALLOWED_REASONS:[I

.field private static final BLOCKED_REASONS:[I


# instance fields
.field public allowedReasons:I

.field public blockedReasons:I

.field public effectiveBlockedReasons:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 6969
    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_14

    sput-object v0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->BLOCKED_REASONS:[I

    .line 6981
    const/16 v0, 0xb

    new-array v0, v0, [I

    fill-array-data v0, :array_2a

    sput-object v0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->ALLOWED_REASONS:[I

    return-void

    nop

    :array_14
    .array-data 4
        0x1
        0x2
        0x4
        0x8
        0x20
        0x40
        0x10000
        0x20000
        0x40000
    .end array-data

    :array_2a
    .array-data 4
        0x1
        0x2
        0x20
        0x4
        0x8
        0x10
        0x40
        0x80
        0x10000
        0x20000
        0x40000
    .end array-data
.end method

.method constructor <init>()V
    .registers 2

    .line 6873
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0, v0}, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;-><init>(III)V

    .line 6874
    return-void
.end method

.method private constructor <init>(III)V
    .registers 4
    .param p1, "blockedReasons"    # I
    .param p2, "allowedReasons"    # I
    .param p3, "effectiveBlockedReasons"    # I

    .line 6866
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6867
    iput p1, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->blockedReasons:I

    .line 6868
    iput p2, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->allowedReasons:I

    .line 6869
    iput p3, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->effectiveBlockedReasons:I

    .line 6870
    return-void
.end method

.method private static allowedReasonToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "allowedReason"    # I

    .line 7024
    sparse-switch p0, :sswitch_data_42

    .line 7050
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown allowedReason: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NetworkPolicy"

    invoke-static {v1, v0}, Landroid/util/Slog;->wtfStack(Ljava/lang/String;Ljava/lang/String;)I

    .line 7051
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 7048
    :sswitch_1e
    const-string v0, "METERED_FOREGROUND"

    return-object v0

    .line 7046
    :sswitch_21
    const-string v0, "METERED_SYSTEM"

    return-object v0

    .line 7044
    :sswitch_24
    const-string v0, "METERED_USER_EXEMPTED"

    return-object v0

    .line 7042
    :sswitch_27
    const-string v0, "NOT_IN_BACKGROUND"

    return-object v0

    .line 7040
    :sswitch_2a
    const-string v0, "LOW_POWER_STANDBY_ALLOWLIST"

    return-object v0

    .line 7032
    :sswitch_2d
    const-string v0, "TOP"

    return-object v0

    .line 7038
    :sswitch_30
    const-string v0, "RESTRICTED_MODE_PERMISSIONS"

    return-object v0

    .line 7036
    :sswitch_33
    const-string v0, "POWER_SAVE_EXCEPT_IDLE_ALLOWLIST"

    return-object v0

    .line 7034
    :sswitch_36
    const-string v0, "POWER_SAVE_ALLOWLIST"

    return-object v0

    .line 7030
    :sswitch_39
    const-string v0, "FOREGROUND"

    return-object v0

    .line 7028
    :sswitch_3c
    const-string v0, "SYSTEM"

    return-object v0

    .line 7026
    :sswitch_3f
    const-string v0, "NONE"

    return-object v0

    :sswitch_data_42
    .sparse-switch
        0x0 -> :sswitch_3f
        0x1 -> :sswitch_3c
        0x2 -> :sswitch_39
        0x4 -> :sswitch_36
        0x8 -> :sswitch_33
        0x10 -> :sswitch_30
        0x20 -> :sswitch_2d
        0x40 -> :sswitch_2a
        0x80 -> :sswitch_27
        0x10000 -> :sswitch_24
        0x20000 -> :sswitch_21
        0x40000 -> :sswitch_1e
    .end sparse-switch
.end method

.method public static allowedReasonsToString(I)Ljava/lang/String;
    .registers 9
    .param p0, "allowedReasons"    # I

    .line 7076
    const/4 v0, 0x0

    if-nez p0, :cond_8

    .line 7077
    invoke-static {v0}, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->allowedReasonToString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 7079
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 7080
    .local v1, "sb":Ljava/lang/StringBuilder;
    sget-object v2, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->ALLOWED_REASONS:[I

    array-length v3, v2

    :goto_10
    const-string/jumbo v4, "|"

    const-string v5, ""

    if-ge v0, v3, :cond_33

    aget v6, v2, v0

    .line 7081
    .local v6, "reason":I
    and-int v7, p0, v6

    if-eqz v7, :cond_30

    .line 7082
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-nez v7, :cond_24

    move-object v4, v5

    :cond_24
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7083
    invoke-static {v6}, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->allowedReasonToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7084
    not-int v4, v6

    and-int/2addr p0, v4

    .line 7080
    .end local v6    # "reason":I
    :cond_30
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 7087
    :cond_33
    if-eqz p0, :cond_5c

    .line 7088
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_3c

    move-object v4, v5

    :cond_3c
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7089
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7090
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown allowedReasons: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "NetworkPolicy"

    invoke-static {v2, v0}, Landroid/util/Slog;->wtfStack(Ljava/lang/String;Ljava/lang/String;)I

    .line 7092
    :cond_5c
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static blockedReasonToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "blockedReason"    # I

    .line 6996
    sparse-switch p0, :sswitch_data_3c

    .line 7018
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown blockedReason: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NetworkPolicy"

    invoke-static {v1, v0}, Landroid/util/Slog;->wtfStack(Ljava/lang/String;Ljava/lang/String;)I

    .line 7019
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 7016
    :sswitch_1e
    const-string v0, "METERED_ADMIN_DISABLED"

    return-object v0

    .line 7014
    :sswitch_21
    const-string v0, "METERED_USER_RESTRICTED"

    return-object v0

    .line 7012
    :sswitch_24
    const-string v0, "DATA_SAVER"

    return-object v0

    .line 7010
    :sswitch_27
    const-string v0, "APP_BACKGROUND"

    return-object v0

    .line 7008
    :sswitch_2a
    const-string v0, "LOW_POWER_STANDBY"

    return-object v0

    .line 7006
    :sswitch_2d
    const-string v0, "RESTRICTED_MODE"

    return-object v0

    .line 7004
    :sswitch_30
    const-string v0, "APP_STANDBY"

    return-object v0

    .line 7002
    :sswitch_33
    const-string v0, "DOZE"

    return-object v0

    .line 7000
    :sswitch_36
    const-string v0, "BATTERY_SAVER"

    return-object v0

    .line 6998
    :sswitch_39
    const-string v0, "NONE"

    return-object v0

    :sswitch_data_3c
    .sparse-switch
        0x0 -> :sswitch_39
        0x1 -> :sswitch_36
        0x2 -> :sswitch_33
        0x4 -> :sswitch_30
        0x8 -> :sswitch_2d
        0x20 -> :sswitch_2a
        0x40 -> :sswitch_27
        0x10000 -> :sswitch_24
        0x20000 -> :sswitch_21
        0x40000 -> :sswitch_1e
    .end sparse-switch
.end method

.method public static blockedReasonsToString(I)Ljava/lang/String;
    .registers 9
    .param p0, "blockedReasons"    # I

    .line 7056
    const/4 v0, 0x0

    if-nez p0, :cond_8

    .line 7057
    invoke-static {v0}, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->blockedReasonToString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 7059
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 7060
    .local v1, "sb":Ljava/lang/StringBuilder;
    sget-object v2, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->BLOCKED_REASONS:[I

    array-length v3, v2

    :goto_10
    const-string/jumbo v4, "|"

    const-string v5, ""

    if-ge v0, v3, :cond_33

    aget v6, v2, v0

    .line 7061
    .local v6, "reason":I
    and-int v7, p0, v6

    if-eqz v7, :cond_30

    .line 7062
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-nez v7, :cond_24

    move-object v4, v5

    :cond_24
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7063
    invoke-static {v6}, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->blockedReasonToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7064
    not-int v4, v6

    and-int/2addr p0, v4

    .line 7060
    .end local v6    # "reason":I
    :cond_30
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 7067
    :cond_33
    if-eqz p0, :cond_5c

    .line 7068
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_3c

    move-object v4, v5

    :cond_3c
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7069
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7070
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown blockedReasons: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "NetworkPolicy"

    invoke-static {v2, v0}, Landroid/util/Slog;->wtfStack(Ljava/lang/String;Ljava/lang/String;)I

    .line 7072
    :cond_5c
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static getAllowedReasonsForProcState(I)I
    .registers 2
    .param p0, "procState"    # I

    .line 6941
    const/4 v0, 0x3

    if-gt p0, v0, :cond_7

    .line 6942
    const v0, 0x400a2

    return v0

    .line 6944
    :cond_7
    const/4 v0, 0x5

    if-gt p0, v0, :cond_e

    .line 6945
    const v0, 0x40082

    return v0

    .line 6947
    :cond_e
    const/16 v0, 0xc

    if-ge p0, v0, :cond_15

    .line 6948
    const/16 v0, 0x80

    return v0

    .line 6950
    :cond_15
    const/4 v0, 0x0

    return v0
.end method

.method static getEffectiveBlockedReasons(II)I
    .registers 5
    .param p0, "blockedReasons"    # I
    .param p1, "allowedReasons"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 6890
    move v0, p0

    .line 6892
    .local v0, "effectiveBlockedReasons":I
    if-nez p0, :cond_4

    .line 6893
    return v0

    .line 6895
    :cond_4
    and-int/lit8 v1, p1, 0x1

    if-eqz v1, :cond_b

    .line 6896
    const/high16 v1, -0x10000

    and-int/2addr v0, v1

    .line 6898
    :cond_b
    const/high16 v1, 0x20000

    and-int/2addr v1, p1

    if-eqz v1, :cond_14

    .line 6899
    const v1, 0xffff

    and-int/2addr v0, v1

    .line 6901
    :cond_14
    and-int/lit8 v1, p1, 0x2

    if-eqz v1, :cond_1e

    .line 6902
    and-int/lit8 v0, v0, -0x2

    .line 6903
    and-int/lit8 v0, v0, -0x3

    .line 6904
    and-int/lit8 v0, v0, -0x5

    .line 6906
    :cond_1e
    const/high16 v1, 0x40000

    and-int/2addr v1, p1

    const v2, -0x10001

    if-eqz v1, :cond_2b

    .line 6907
    and-int/2addr v0, v2

    .line 6908
    const v1, -0x20001

    and-int/2addr v0, v1

    .line 6910
    :cond_2b
    and-int/lit8 v1, p1, 0x20

    if-eqz v1, :cond_31

    .line 6911
    and-int/lit8 v0, v0, -0x21

    .line 6913
    :cond_31
    and-int/lit8 v1, p1, 0x4

    if-eqz v1, :cond_3d

    .line 6914
    and-int/lit8 v0, v0, -0x2

    .line 6915
    and-int/lit8 v0, v0, -0x3

    .line 6916
    and-int/lit8 v0, v0, -0x5

    .line 6917
    and-int/lit8 v0, v0, -0x41

    .line 6919
    :cond_3d
    and-int/lit8 v1, p1, 0x8

    if-eqz v1, :cond_47

    .line 6920
    and-int/lit8 v0, v0, -0x2

    .line 6921
    and-int/lit8 v0, v0, -0x5

    .line 6922
    and-int/lit8 v0, v0, -0x41

    .line 6924
    :cond_47
    and-int/lit8 v1, p1, 0x10

    if-eqz v1, :cond_4d

    .line 6925
    and-int/lit8 v0, v0, -0x9

    .line 6927
    :cond_4d
    const/high16 v1, 0x10000

    and-int/2addr v1, p1

    if-eqz v1, :cond_53

    .line 6928
    and-int/2addr v0, v2

    .line 6930
    :cond_53
    and-int/lit8 v1, p1, 0x40

    if-eqz v1, :cond_59

    .line 6931
    and-int/lit8 v0, v0, -0x21

    .line 6933
    :cond_59
    and-int/lit16 v1, p1, 0x80

    if-eqz v1, :cond_5f

    .line 6934
    and-int/lit8 v0, v0, -0x41

    .line 6937
    :cond_5f
    return v0
.end method

.method public static toString(III)Ljava/lang/String;
    .registers 6
    .param p0, "blockedReasons"    # I
    .param p1, "allowedReasons"    # I
    .param p2, "effectiveBlockedReasons"    # I

    .line 6960
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 6961
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string/jumbo v1, "{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6962
    const-string v1, "blocked="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->blockedReasonsToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6963
    const-string v2, "allowed="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->allowedReasonsToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6964
    const-string v1, "effective="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->blockedReasonsToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6965
    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6966
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public copyFrom(Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;)V
    .registers 3
    .param p1, "uidBlockedState"    # Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;

    .line 7096
    iget v0, p1, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->blockedReasons:I

    iput v0, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->blockedReasons:I

    .line 7097
    iget v0, p1, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->allowedReasons:I

    iput v0, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->allowedReasons:I

    .line 7098
    iget v0, p1, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->effectiveBlockedReasons:I

    iput v0, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->effectiveBlockedReasons:I

    .line 7099
    return-void
.end method

.method public deriveUidRules()I
    .registers 7

    .line 7102
    const/4 v0, 0x0

    .line 7103
    .local v0, "uidRule":I
    iget v1, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->effectiveBlockedReasons:I

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_9

    .line 7104
    or-int/lit16 v0, v0, 0x400

    .line 7107
    :cond_9
    const/16 v1, 0x67

    .line 7112
    .local v1, "powerBlockedReasons":I
    iget v2, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->effectiveBlockedReasons:I

    and-int/2addr v2, v1

    if-eqz v2, :cond_13

    .line 7113
    or-int/lit8 v0, v0, 0x40

    goto :goto_1a

    .line 7114
    :cond_13
    iget v2, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->blockedReasons:I

    and-int/2addr v2, v1

    if-eqz v2, :cond_1a

    .line 7115
    or-int/lit8 v0, v0, 0x20

    .line 7120
    :cond_1a
    :goto_1a
    const/high16 v2, 0x60000

    .line 7122
    .local v2, "meteredBlockedReasons":I
    iget v3, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->effectiveBlockedReasons:I

    and-int/2addr v3, v2

    if-eqz v3, :cond_24

    .line 7123
    or-int/lit8 v0, v0, 0x4

    goto :goto_4b

    .line 7124
    :cond_24
    iget v3, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->blockedReasons:I

    const/high16 v4, 0x20000

    and-int/2addr v3, v4

    const/high16 v4, 0x40000

    if-eqz v3, :cond_35

    iget v3, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->allowedReasons:I

    and-int/2addr v3, v4

    if-eqz v3, :cond_35

    .line 7126
    or-int/lit8 v0, v0, 0x2

    goto :goto_4b

    .line 7127
    :cond_35
    iget v3, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->blockedReasons:I

    const/high16 v5, 0x10000

    and-int/2addr v3, v5

    if-eqz v3, :cond_4b

    .line 7128
    iget v3, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->allowedReasons:I

    and-int/2addr v3, v5

    if-eqz v3, :cond_44

    .line 7129
    or-int/lit8 v0, v0, 0x20

    goto :goto_4b

    .line 7130
    :cond_44
    iget v3, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->allowedReasons:I

    and-int/2addr v3, v4

    if-eqz v3, :cond_4b

    .line 7131
    or-int/lit8 v0, v0, 0x2

    .line 7134
    :cond_4b
    :goto_4b
    invoke-static {}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$sfgetLOGV()Z

    move-result v3

    if-eqz v3, :cond_74

    .line 7135
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "uidBlockedState="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " -> uidRule="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7136
    invoke-static {v0}, Landroid/net/NetworkPolicyManager;->uidRulesToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 7135
    const-string v4, "NetworkPolicy"

    invoke-static {v4, v3}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 7138
    :cond_74
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 6955
    iget v0, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->blockedReasons:I

    iget v1, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->allowedReasons:I

    iget v2, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->effectiveBlockedReasons:I

    invoke-static {v0, v1, v2}, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->toString(III)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method updateEffectiveBlockedReasons()V
    .registers 4

    .line 6877
    invoke-static {}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$sfgetLOGV()Z

    move-result v0

    const-string v1, "NetworkPolicy"

    if-eqz v0, :cond_12

    iget v0, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->blockedReasons:I

    if-nez v0, :cond_12

    .line 6878
    const-string/jumbo v0, "updateEffectiveBlockedReasons(): no blocked reasons"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6880
    :cond_12
    iget v0, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->blockedReasons:I

    iget v2, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->allowedReasons:I

    invoke-static {v0, v2}, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->getEffectiveBlockedReasons(II)I

    move-result v0

    iput v0, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->effectiveBlockedReasons:I

    .line 6881
    invoke-static {}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$sfgetLOGV()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 6882
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateEffectiveBlockedReasons(): blockedReasons="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->blockedReasons:I

    .line 6883
    invoke-static {v2}, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", effectiveReasons="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/net/NetworkPolicyManagerService$UidBlockedState;->effectiveBlockedReasons:I

    .line 6884
    invoke-static {v2}, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6882
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6886
    :cond_4b
    return-void
.end method
