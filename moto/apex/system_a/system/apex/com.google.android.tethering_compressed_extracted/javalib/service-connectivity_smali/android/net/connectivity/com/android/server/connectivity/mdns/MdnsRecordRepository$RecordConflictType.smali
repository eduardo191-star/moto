.class final enum Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;
.super Ljava/lang/Enum;
.source "MdnsRecordRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "RecordConflictType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

.field public static final enum CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

.field public static final enum IDENTICAL:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

.field public static final enum NO_CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;


# direct methods
.method private static synthetic $values()[Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;
    .registers 3

    .line 91
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->NO_CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->IDENTICAL:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    filled-new-array {v0, v1, v2}, [Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 92
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    const-string v1, "NO_CONFLICT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->NO_CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    .line 93
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    const-string v1, "CONFLICT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->CONFLICT:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    .line 94
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    const-string v1, "IDENTICAL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->IDENTICAL:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    .line 91
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->$values()[Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->$VALUES:[Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 91
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;
    .registers 2

    .line 91
    const-class v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object p0
.end method

.method public static values()[Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;
    .registers 1

    .line 91
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->$VALUES:[Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    invoke-virtual {v0}, [Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordConflictType;

    return-object v0
.end method
