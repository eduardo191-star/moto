.class final Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_state$flag_stateVerifier;
.super Ljava/lang/Object;
.source "Aconfig.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_state;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "flag_stateVerifier"
.end annotation


# static fields
.field static final INSTANCE:Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 80
    new-instance v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_state$flag_stateVerifier;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_state$flag_stateVerifier;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_state$flag_stateVerifier;->INSTANCE:Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isInRange(I)Z
    .registers 2

    .line 83
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_state;->forNumber(I)Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$flag_state;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
