.class Lcom/android/server/uwb/pm/ProfileManager$ServiceProfileStoreData;
.super Ljava/lang/Object;
.source "ProfileManager.java"

# interfaces
.implements Lcom/android/server/uwb/data/ServiceProfileData$DataSource;


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/pm/ProfileManager;


# direct methods
.method private constructor <init>(Lcom/android/server/uwb/pm/ProfileManager;)V
    .registers 2

    .line 86
    iput-object p1, p0, Lcom/android/server/uwb/pm/ProfileManager$ServiceProfileStoreData;->this$0:Lcom/android/server/uwb/pm/ProfileManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/uwb/pm/ProfileManager;Lcom/android/server/uwb/pm/ProfileManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/pm/ProfileManager$ServiceProfileStoreData;-><init>(Lcom/android/server/uwb/pm/ProfileManager;)V

    return-void
.end method


# virtual methods
.method public fromDeserialized(Ljava/util/Map;)V
    .registers 2

    .line 97
    iget-object p0, p0, Lcom/android/server/uwb/pm/ProfileManager$ServiceProfileStoreData;->this$0:Lcom/android/server/uwb/pm/ProfileManager;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/pm/ProfileManager;->loadServiceProfile(Ljava/util/Map;)V

    return-void
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 108
    iget-object p0, p0, Lcom/android/server/uwb/pm/ProfileManager$ServiceProfileStoreData;->this$0:Lcom/android/server/uwb/pm/ProfileManager;

    invoke-static {p0}, Lcom/android/server/uwb/pm/ProfileManager;->-$$Nest$fgetmHasNewDataToSerialize(Lcom/android/server/uwb/pm/ProfileManager;)Z

    move-result p0

    return p0
.end method

.method public reset()V
    .registers 2

    .line 102
    iget-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager$ServiceProfileStoreData;->this$0:Lcom/android/server/uwb/pm/ProfileManager;

    iget-object v0, v0, Lcom/android/server/uwb/pm/ProfileManager;->mServiceProfileMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 103
    iget-object p0, p0, Lcom/android/server/uwb/pm/ProfileManager$ServiceProfileStoreData;->this$0:Lcom/android/server/uwb/pm/ProfileManager;

    iget-object p0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mAppServiceProfileMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public toSerialize()Ljava/util/Map;
    .registers 3

    .line 91
    iget-object v0, p0, Lcom/android/server/uwb/pm/ProfileManager$ServiceProfileStoreData;->this$0:Lcom/android/server/uwb/pm/ProfileManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/uwb/pm/ProfileManager;->-$$Nest$fputmHasNewDataToSerialize(Lcom/android/server/uwb/pm/ProfileManager;Z)V

    .line 92
    iget-object p0, p0, Lcom/android/server/uwb/pm/ProfileManager$ServiceProfileStoreData;->this$0:Lcom/android/server/uwb/pm/ProfileManager;

    iget-object p0, p0, Lcom/android/server/uwb/pm/ProfileManager;->mServiceProfileMap:Ljava/util/Map;

    return-object p0
.end method
