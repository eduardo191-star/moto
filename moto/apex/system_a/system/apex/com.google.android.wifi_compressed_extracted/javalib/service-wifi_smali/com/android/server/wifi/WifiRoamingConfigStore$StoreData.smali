.class Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;
.super Ljava/lang/Object;
.source "WifiRoamingConfigStore.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigStore$StoreData;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiRoamingConfigStore;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiRoamingConfigStore;)V
    .registers 2

    .line 161
    iput-object p1, p0, Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;->this$0:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiRoamingConfigStore;Lcom/android/server/wifi/WifiRoamingConfigStore-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;-><init>(Lcom/android/server/wifi/WifiRoamingConfigStore;)V

    return-void
.end method


# virtual methods
.method public deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 10

    if-nez p1, :cond_15

    .line 181
    iget-object p1, p0, Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;->this$0:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-static {p1}, Lcom/android/server/wifi/WifiRoamingConfigStore;->-$$Nest$fgetmDeviceAdminRoamingPolicies(Lcom/android/server/wifi/WifiRoamingConfigStore;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 182
    iget-object p0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;->this$0:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-static {p0}, Lcom/android/server/wifi/WifiRoamingConfigStore;->-$$Nest$fgetmNonAdminRoamingPolicies(Lcom/android/server/wifi/WifiRoamingConfigStore;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void

    :cond_15
    const/4 p3, 0x0

    move-object p4, p3

    .line 186
    :goto_17
    invoke-static {p1, p2}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v0

    if-nez v0, :cond_66

    const/4 v0, 0x1

    .line 187
    new-array v0, v0, [Ljava/lang/String;

    .line 188
    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    .line 189
    aget-object v3, v0, v2

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_60

    .line 192
    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    const-string v4, "NonAdminPolicies"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5c

    const-string v4, "DeviceAdminPolicies"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_58

    .line 200
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Ignoring unknown tag under RoamingPolicies: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiRoamingConfigStore"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_17

    .line 194
    :cond_58
    check-cast v1, Ljava/util/HashMap;

    move-object p3, v1

    goto :goto_17

    .line 197
    :cond_5c
    check-cast v1, Ljava/util/HashMap;

    move-object p4, v1

    goto :goto_17

    .line 190
    :cond_60
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-void

    :cond_66
    if-eqz p3, :cond_71

    .line 206
    iget-object p1, p0, Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;->this$0:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-static {p1}, Lcom/android/server/wifi/WifiRoamingConfigStore;->-$$Nest$fgetmDeviceAdminRoamingPolicies(Lcom/android/server/wifi/WifiRoamingConfigStore;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_71
    if-eqz p4, :cond_7c

    .line 209
    iget-object p0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;->this$0:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-static {p0}, Lcom/android/server/wifi/WifiRoamingConfigStore;->-$$Nest$fgetmNonAdminRoamingPolicies(Lcom/android/server/wifi/WifiRoamingConfigStore;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p4}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_7c
    return-void
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 226
    const-string p0, "RoamingPolicies"

    return-object p0
.end method

.method public getStoreFileId()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 221
    iget-object p0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;->this$0:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-static {p0}, Lcom/android/server/wifi/WifiRoamingConfigStore;->-$$Nest$fgetmHasNewDataToSerialize(Lcom/android/server/wifi/WifiRoamingConfigStore;)Z

    move-result p0

    return p0
.end method

.method public resetData()V
    .registers 2

    .line 215
    iget-object v0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;->this$0:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-static {v0}, Lcom/android/server/wifi/WifiRoamingConfigStore;->-$$Nest$fgetmDeviceAdminRoamingPolicies(Lcom/android/server/wifi/WifiRoamingConfigStore;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 216
    iget-object p0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;->this$0:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-static {p0}, Lcom/android/server/wifi/WifiRoamingConfigStore;->-$$Nest$fgetmNonAdminRoamingPolicies(Lcom/android/server/wifi/WifiRoamingConfigStore;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 4

    .line 170
    iget-object p2, p0, Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;->this$0:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-static {p2}, Lcom/android/server/wifi/WifiRoamingConfigStore;->-$$Nest$fgetmDeviceAdminRoamingPolicies(Lcom/android/server/wifi/WifiRoamingConfigStore;)Ljava/util/Map;

    move-result-object p2

    const-string v0, "DeviceAdminPolicies"

    invoke-static {p1, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 171
    iget-object p2, p0, Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;->this$0:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-static {p2}, Lcom/android/server/wifi/WifiRoamingConfigStore;->-$$Nest$fgetmNonAdminRoamingPolicies(Lcom/android/server/wifi/WifiRoamingConfigStore;)Ljava/util/Map;

    move-result-object p2

    const-string v0, "NonAdminPolicies"

    invoke-static {p1, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 172
    iget-object p0, p0, Lcom/android/server/wifi/WifiRoamingConfigStore$StoreData;->this$0:Lcom/android/server/wifi/WifiRoamingConfigStore;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiRoamingConfigStore;->-$$Nest$fputmHasNewDataToSerialize(Lcom/android/server/wifi/WifiRoamingConfigStore;Z)V

    return-void
.end method
