.class public final enum Lcom/motorola/data/event/api/IEvent$Serialization;
.super Ljava/lang/Enum;
.source "IEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/data/event/api/IEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Serialization"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/motorola/data/event/api/IEvent$Serialization;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/motorola/data/event/api/IEvent$Serialization;

.field public static final enum blacklist NAME_VALUE_BASED:Lcom/motorola/data/event/api/IEvent$Serialization;

.field public static final enum blacklist NOT_INTIALIZED:Lcom/motorola/data/event/api/IEvent$Serialization;

.field public static final enum blacklist POSITION_BASED:Lcom/motorola/data/event/api/IEvent$Serialization;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 29
    new-instance v0, Lcom/motorola/data/event/api/IEvent$Serialization;

    const-string v1, "NOT_INTIALIZED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/motorola/data/event/api/IEvent$Serialization;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/data/event/api/IEvent$Serialization;->NOT_INTIALIZED:Lcom/motorola/data/event/api/IEvent$Serialization;

    new-instance v0, Lcom/motorola/data/event/api/IEvent$Serialization;

    const-string v1, "POSITION_BASED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/motorola/data/event/api/IEvent$Serialization;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/data/event/api/IEvent$Serialization;->POSITION_BASED:Lcom/motorola/data/event/api/IEvent$Serialization;

    new-instance v0, Lcom/motorola/data/event/api/IEvent$Serialization;

    const-string v1, "NAME_VALUE_BASED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/motorola/data/event/api/IEvent$Serialization;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/data/event/api/IEvent$Serialization;->NAME_VALUE_BASED:Lcom/motorola/data/event/api/IEvent$Serialization;

    .line 28
    sget-object v0, Lcom/motorola/data/event/api/IEvent$Serialization;->NOT_INTIALIZED:Lcom/motorola/data/event/api/IEvent$Serialization;

    sget-object v1, Lcom/motorola/data/event/api/IEvent$Serialization;->POSITION_BASED:Lcom/motorola/data/event/api/IEvent$Serialization;

    sget-object v2, Lcom/motorola/data/event/api/IEvent$Serialization;->NAME_VALUE_BASED:Lcom/motorola/data/event/api/IEvent$Serialization;

    filled-new-array {v0, v1, v2}, [Lcom/motorola/data/event/api/IEvent$Serialization;

    move-result-object v0

    sput-object v0, Lcom/motorola/data/event/api/IEvent$Serialization;->$VALUES:[Lcom/motorola/data/event/api/IEvent$Serialization;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/motorola/data/event/api/IEvent$Serialization;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 28
    const-class v0, Lcom/motorola/data/event/api/IEvent$Serialization;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/motorola/data/event/api/IEvent$Serialization;

    return-object v0
.end method

.method public static blacklist values()[Lcom/motorola/data/event/api/IEvent$Serialization;
    .registers 1

    .line 28
    sget-object v0, Lcom/motorola/data/event/api/IEvent$Serialization;->$VALUES:[Lcom/motorola/data/event/api/IEvent$Serialization;

    invoke-virtual {v0}, [Lcom/motorola/data/event/api/IEvent$Serialization;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/motorola/data/event/api/IEvent$Serialization;

    return-object v0
.end method
