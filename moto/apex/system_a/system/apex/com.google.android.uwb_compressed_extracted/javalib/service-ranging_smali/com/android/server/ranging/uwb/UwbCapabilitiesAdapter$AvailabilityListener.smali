.class Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter$AvailabilityListener;
.super Ljava/lang/Object;
.source "UwbCapabilitiesAdapter.java"

# interfaces
.implements Lcom/android/ranging/uwb/backend/internal/UwbAvailabilityCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;)V
    .registers 2

    .line 126
    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter$AvailabilityListener;->this$0:Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter$AvailabilityListener;-><init>(Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;)V

    return-void
.end method

.method public static convertReason(I)I
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_8

    const/4 v1, 0x2

    if-eq p0, v1, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    return v0
.end method


# virtual methods
.method public onUwbAvailabilityChanged(ZI)V
    .registers 4

    .line 145
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter$AvailabilityListener;->this$0:Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter;

    invoke-virtual {p0}, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;->getAvailabilityListener()Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;

    move-result-object p0

    if-nez p0, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x2

    if-ne p2, v0, :cond_16

    if-nez p1, :cond_16

    .line 151
    invoke-static {p2}, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter$AvailabilityListener;->convertReason(I)I

    move-result p1

    .line 149
    invoke-virtual {p0, v0, p1}, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->onAvailabilityChange(II)V

    return-void

    :cond_16
    if-eqz p1, :cond_1a

    const/4 p1, 0x3

    goto :goto_1b

    :cond_1a
    const/4 p1, 0x1

    .line 157
    :goto_1b
    invoke-static {p2}, Lcom/android/server/ranging/uwb/UwbCapabilitiesAdapter$AvailabilityListener;->convertReason(I)I

    move-result p2

    .line 153
    invoke-virtual {p0, p1, p2}, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->onAvailabilityChange(II)V

    return-void
.end method
