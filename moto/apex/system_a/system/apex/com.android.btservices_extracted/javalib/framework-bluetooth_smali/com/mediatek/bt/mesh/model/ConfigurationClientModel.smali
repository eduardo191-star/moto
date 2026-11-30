.class public Lcom/mediatek/bt/mesh/model/ConfigurationClientModel;
.super Lcom/mediatek/bt/mesh/MeshModel;
.source "ConfigurationClientModel.java"


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist TAG:Ljava/lang/String; = "ConfigurationClientModel"


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/bt/mesh/BluetoothMesh;)V
    .registers 3
    .param p1, "meshInst"    # Lcom/mediatek/bt/mesh/BluetoothMesh;

    .line 39
    const/4 v0, 0x4

    invoke-direct {p0, p1, v0}, Lcom/mediatek/bt/mesh/MeshModel;-><init>(Lcom/mediatek/bt/mesh/BluetoothMesh;I)V

    .line 40
    return-void
.end method


# virtual methods
.method public blacklist configAppkeyAdd(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 161
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configAppkeyAdd"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 163
    return-void
.end method

.method public blacklist configAppkeyDel(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 171
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configAppkeyDel"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 173
    return-void
.end method

.method public blacklist configAppkeyGet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 176
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configAppkeyGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 178
    return-void
.end method

.method public blacklist configAppkeyUpdate(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 166
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configAppkeyUpdate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 168
    return-void
.end method

.method public blacklist configBeaconGet()V
    .registers 3

    .line 49
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configBeaconGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage()V

    .line 51
    return-void
.end method

.method public blacklist configBeaconSet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 2
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 53
    return-void
.end method

.method public blacklist configCompositionDataGet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 56
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configCompositionDataGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 58
    return-void
.end method

.method public blacklist configDefaultTtlGet()V
    .registers 3

    .line 61
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configDefaultTtlGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage()V

    .line 63
    return-void
.end method

.method public blacklist configDefaultTtlSet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 66
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configDefaultTTLSet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 68
    return-void
.end method

.method public blacklist configFriendGet()V
    .registers 3

    .line 81
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configFriendGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage()V

    .line 83
    return-void
.end method

.method public blacklist configFriendSet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 86
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configFriendSet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 88
    return-void
.end method

.method public blacklist configGattProxyGet()V
    .registers 3

    .line 71
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configGattProxyGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage()V

    .line 73
    return-void
.end method

.method public blacklist configGattProxySet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 76
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configGattProxySet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 78
    return-void
.end method

.method public blacklist configHbPubGet()V
    .registers 3

    .line 226
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configHbPubGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage()V

    .line 228
    return-void
.end method

.method public blacklist configHbPubSet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 231
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configHbPubSet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 233
    return-void
.end method

.method public blacklist configHbSubGet()V
    .registers 3

    .line 236
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configHbSubGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage()V

    .line 238
    return-void
.end method

.method public blacklist configHbSubSet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 241
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configHbSubSet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 243
    return-void
.end method

.method public blacklist configKeyRefreshPhaseGet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 216
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configKeyRefreshPhaseGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 218
    return-void
.end method

.method public blacklist configKeyRefreshPhaseSet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 221
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configKeyRefreshPhaseSet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 223
    return-void
.end method

.method public blacklist configModelAppBind(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 181
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configModelAppBind"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 183
    return-void
.end method

.method public blacklist configModelAppUnbind(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 186
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configModelAppUnbind"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 188
    return-void
.end method

.method public blacklist configModelPubGet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 101
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configModelPubGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 103
    return-void
.end method

.method public blacklist configModelPubSet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 106
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configModelPubSet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 108
    return-void
.end method

.method public blacklist configModelSubAdd(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 111
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configModelSubAdd"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 113
    return-void
.end method

.method public blacklist configModelSubDel(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 116
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configModelSubDel"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 118
    return-void
.end method

.method public blacklist configModelSubDelAll(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 126
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configModelSubDelAll"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 128
    return-void
.end method

.method public blacklist configModelSubOw(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 121
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configModelSubOw"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 123
    return-void
.end method

.method public blacklist configNetkeyAdd(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 141
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configNetkeyAdd"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 143
    return-void
.end method

.method public blacklist configNetkeyDel(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 151
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configNetkeyDel"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 153
    return-void
.end method

.method public blacklist configNetkeyGet()V
    .registers 3

    .line 156
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configNetkeyGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage()V

    .line 158
    return-void
.end method

.method public blacklist configNetkeyUpdate(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 146
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configNetkeyUpdate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 148
    return-void
.end method

.method public blacklist configNetworkTransmitGet()V
    .registers 3

    .line 246
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configNetworkTransmitGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage()V

    .line 248
    return-void
.end method

.method public blacklist configNetworkTransmitSet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 251
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configNetworkTransmitSet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 253
    return-void
.end method

.method public blacklist configNodeIdentityGet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 201
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configNodeIdentityGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 203
    return-void
.end method

.method public blacklist configNodeIdentitySet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 206
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configNodeIdentitySet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 208
    return-void
.end method

.method public blacklist configNodeReset()V
    .registers 3

    .line 211
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configNodeReset"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage()V

    .line 213
    return-void
.end method

.method public blacklist configRelayGet()V
    .registers 3

    .line 91
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configRelayGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    invoke-super {p0}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage()V

    .line 93
    return-void
.end method

.method public blacklist configRelaySet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 96
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configRelaySet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 98
    return-void
.end method

.method public blacklist configSigModelAppGet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 191
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configSigModelAppGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 193
    return-void
.end method

.method public blacklist configSigModelSubGet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 131
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configSigModelSubGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 133
    return-void
.end method

.method public blacklist configVendorModelAppGet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 196
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configVendorModelAppGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 198
    return-void
.end method

.method public blacklist configVendorModelSubGet(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V
    .registers 4
    .param p1, "param"    # Lcom/mediatek/bt/mesh/ConfigMessageParams;

    .line 136
    const-string v0, "ConfigurationClientModel"

    const-string v1, "configVendorModelSubGet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    invoke-super {p0, p1}, Lcom/mediatek/bt/mesh/MeshModel;->modelSendConfigMessage(Lcom/mediatek/bt/mesh/ConfigMessageParams;)V

    .line 138
    return-void
.end method

.method public blacklist setConfigMessageHeader(IIIII)V
    .registers 8
    .param p1, "src"    # I
    .param p2, "dst"    # I
    .param p3, "ttl"    # I
    .param p4, "netKeyIndex"    # I
    .param p5, "msgOpCode"    # I

    .line 43
    const-string v0, "ConfigurationClientModel"

    const-string v1, "setConfigMessageHeader"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    invoke-super/range {p0 .. p5}, Lcom/mediatek/bt/mesh/MeshModel;->setConfigMessageHeader(IIIII)V

    .line 45
    return-void
.end method
