.class public final enum Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;
.super Ljava/lang/Enum;
.source "NetworkDetail.java"


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum ChargeablePublic:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum EmergencyOnly:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum FreePublic:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum Personal:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum Private:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum PrivateWithGuest:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum Resvd10:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum Resvd11:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum Resvd12:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum Resvd13:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum Resvd6:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum Resvd7:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum Resvd8:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum Resvd9:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum TestOrExperimental:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

.field public static final enum Wildcard:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;


# direct methods
.method private static synthetic $values()[Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;
    .registers 17

    .line 32
    sget-object v1, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Private:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v2, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->PrivateWithGuest:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v3, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->ChargeablePublic:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v4, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->FreePublic:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v5, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Personal:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v6, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->EmergencyOnly:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v7, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd6:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v8, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd7:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v9, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd8:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v10, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd9:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v11, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd10:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v12, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd11:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v13, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd12:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v14, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd13:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v15, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->TestOrExperimental:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    sget-object v16, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Wildcard:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    filled-new-array/range {v1 .. v16}, [Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 33
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "Private"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Private:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 34
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "PrivateWithGuest"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->PrivateWithGuest:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 35
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "ChargeablePublic"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->ChargeablePublic:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 36
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "FreePublic"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->FreePublic:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 37
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "Personal"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Personal:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 38
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "EmergencyOnly"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->EmergencyOnly:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 39
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "Resvd6"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd6:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 40
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "Resvd7"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd7:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 41
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "Resvd8"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd8:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 42
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "Resvd9"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd9:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 43
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "Resvd10"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd10:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 44
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "Resvd11"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd11:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 45
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "Resvd12"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd12:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 46
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "Resvd13"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Resvd13:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 47
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "TestOrExperimental"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->TestOrExperimental:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 48
    new-instance v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    const-string v1, "Wildcard"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->Wildcard:Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    .line 32
    invoke-static {}, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->$values()[Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->$VALUES:[Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 32
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;
    .registers 2

    .line 32
    const-class v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    return-object p0
.end method

.method public static values()[Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;
    .registers 1

    .line 32
    sget-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->$VALUES:[Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    invoke-virtual {v0}, [Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/wifi/hotspot2/NetworkDetail$Ant;

    return-object v0
.end method
