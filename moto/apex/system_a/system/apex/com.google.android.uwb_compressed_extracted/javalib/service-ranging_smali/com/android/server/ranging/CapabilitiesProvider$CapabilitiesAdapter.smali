.class public abstract Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;
.super Ljava/lang/Object;
.source "CapabilitiesProvider.java"


# instance fields
.field private mListener:Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;


# direct methods
.method protected constructor <init>(Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V
    .registers 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;->mListener:Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;

    return-void
.end method


# virtual methods
.method public abstract getAvailability()I
.end method

.method public getAvailabilityListener()Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;
    .registers 1

    .line 51
    iget-object p0, p0, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;->mListener:Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;

    return-object p0
.end method

.method public abstract getCapabilities()Landroid/ranging/RangingCapabilities$TechnologyCapabilities;
.end method
