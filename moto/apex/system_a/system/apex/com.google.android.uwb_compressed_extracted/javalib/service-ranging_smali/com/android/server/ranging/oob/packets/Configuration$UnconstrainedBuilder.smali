.class public abstract Lcom/android/server/ranging/oob/packets/Configuration$UnconstrainedBuilder;
.super Lcom/android/server/ranging/oob/packets/Configuration$Builder;
.source "Configuration.java"


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 118
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Configuration$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setTechnology(Lcom/android/server/ranging/oob/packets/Technology;)Lcom/android/server/ranging/oob/packets/Configuration$Builder;
    .registers 2

    .line 120
    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/Configuration$Builder;->technology:Lcom/android/server/ranging/oob/packets/Technology;

    .line 121
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/Configuration$Builder;->self()Lcom/android/server/ranging/oob/packets/Configuration$Builder;

    move-result-object p0

    return-object p0
.end method
