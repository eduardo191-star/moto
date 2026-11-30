.class public Lcom/android/server/uwb/UciLogModeStore;
.super Ljava/lang/Object;
.source "UciLogModeStore.java"


# instance fields
.field private mLogMode:Lcom/android/server/uwb/UciLogModeStore$Mode;

.field private final mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/UwbSettingsStore;)V
    .registers 2

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p1, p0, Lcom/android/server/uwb/UciLogModeStore;->mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;

    .line 71
    sget-object p1, Lcom/android/server/uwb/UciLogModeStore$Mode;->FILTERED:Lcom/android/server/uwb/UciLogModeStore$Mode;

    iput-object p1, p0, Lcom/android/server/uwb/UciLogModeStore;->mLogMode:Lcom/android/server/uwb/UciLogModeStore$Mode;

    return-void
.end method

.method public static isValid(Ljava/lang/String;)Z
    .registers 1

    .line 92
    invoke-static {p0}, Lcom/android/server/uwb/UciLogModeStore$Mode;->fromName(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Optional;->isPresent()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public getMode()Ljava/lang/String;
    .registers 1

    .line 119
    iget-object p0, p0, Lcom/android/server/uwb/UciLogModeStore;->mLogMode:Lcom/android/server/uwb/UciLogModeStore$Mode;

    invoke-virtual {p0}, Lcom/android/server/uwb/UciLogModeStore$Mode;->getMode()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public initialize()V
    .registers 3

    .line 78
    iget-object v0, p0, Lcom/android/server/uwb/UciLogModeStore;->mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;

    sget-object v1, Lcom/android/server/uwb/UwbSettingsStore;->SETTINGS_LOG_MODE:Lcom/android/server/uwb/UwbSettingsStore$Key;

    .line 79
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/UwbSettingsStore;->get(Lcom/android/server/uwb/UwbSettingsStore$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 78
    invoke-static {v0}, Lcom/android/server/uwb/UciLogModeStore$Mode;->fromName(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    .line 80
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 81
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/UciLogModeStore$Mode;

    iput-object v0, p0, Lcom/android/server/uwb/UciLogModeStore;->mLogMode:Lcom/android/server/uwb/UciLogModeStore$Mode;

    :cond_1c
    return-void
.end method

.method public storeMode(Ljava/lang/String;)Z
    .registers 4

    .line 102
    invoke-static {p1}, Lcom/android/server/uwb/UciLogModeStore$Mode;->fromName(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    .line 103
    invoke-virtual {p1}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_38

    .line 104
    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/UciLogModeStore$Mode;

    iput-object p1, p0, Lcom/android/server/uwb/UciLogModeStore;->mLogMode:Lcom/android/server/uwb/UciLogModeStore$Mode;

    .line 105
    iget-object v0, p0, Lcom/android/server/uwb/UciLogModeStore;->mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;

    sget-object v1, Lcom/android/server/uwb/UwbSettingsStore;->SETTINGS_LOG_MODE:Lcom/android/server/uwb/UwbSettingsStore$Key;

    invoke-virtual {p1}, Lcom/android/server/uwb/UciLogModeStore$Mode;->getMode()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/android/server/uwb/UwbSettingsStore;->put(Lcom/android/server/uwb/UwbSettingsStore$Key;Ljava/lang/Object;)V

    .line 106
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, " set UCI log mode to "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/uwb/UciLogModeStore;->mLogMode:Lcom/android/server/uwb/UciLogModeStore$Mode;

    invoke-virtual {p0}, Lcom/android/server/uwb/UciLogModeStore$Mode;->getMode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UciLogModeStore"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_38
    const/4 p0, 0x0

    return p0
.end method
