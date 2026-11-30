.class public final synthetic Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .registers 2

    .line 0
    check-cast p1, Lcom/android/server/ranging/oob/packets/Capabilities;

    invoke-static {p1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->$r8$lambda$TChOQkBI97o9DLv6i5DmjLYxatg(Lcom/android/server/ranging/oob/packets/Capabilities;)I

    move-result p0

    return p0
.end method
