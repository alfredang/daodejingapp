#!/usr/bin/env python3
"""Set the App Store listing copy that set-metadata does NOT cover:
description + keywords + promotionalText (version localization),
subtitle (appInfo localization), and primary/secondary category (appInfo).
Env: ASC_KEY_ID, ASC_ISSUER_ID, ASC_PRIVATE_KEY_PATH, ASC_APP_ID
"""
import json, os, sys, time, urllib.error, urllib.request
import jwt

BASE = "https://api.appstoreconnect.apple.com"
KEY_ID, ISSUER = os.environ["ASC_KEY_ID"], os.environ["ASC_ISSUER_ID"]
KEY_PATH = os.path.expanduser(os.environ["ASC_PRIVATE_KEY_PATH"])
AID = os.environ["ASC_APP_ID"]

SUBTITLE = "老子智慧 · 诵读与白话讲解"
KEYWORDS = "道德经,老子,道德經,道家,国学,经典,诵读,朗读,有声书,文言文,哲学,Tao Te Ching,Laozi"
PROMO = "原文 + 白话讲解 + 普通话离线朗读，随时品读老子《道德经》的处世智慧。"
DESCRIPTION = """《道德经》是道家学派的经典著作，相传为春秋末期老子（李耳）所著，五千余字，分为《道经》与《德经》两篇，被誉为“万经之王”。

本应用收录《道德经》通行本的核心章节，按六大主题编排：核心总纲、道之特性、修身境界、德之根基、治国用兵、处世智慧。每一章都包含：

• 原文 —— 经典文言原文，排版清晰，便于诵读
• 讲解 —— 通俗易懂的白话解读，帮助理解经文要义
• 朗读 —— 内置普通话语音朗读（基于 Apple 离线语音合成），可调节语速，随时聆听经典

此外还提供《道德经》导读，概览全书的核心思想与当代价值。

应用完全离线运行，不收集任何个人信息，无需注册或登录，让您安静专注地品读经典。

愿您在老子的智慧中，体会“上善若水”“无为而治”“知足不辱”的处世之道。"""

PRIMARY_CATEGORY = "BOOKS"
SECONDARY_CATEGORY = "EDUCATION"


def token():
    with open(KEY_PATH) as f:
        key = f.read()
    now = int(time.time())
    payload = {"iss": ISSUER, "iat": now, "exp": now + 1200, "aud": "appstoreconnect-v1"}
    return jwt.encode(payload, key, algorithm="ES256", headers={"kid": KEY_ID, "typ": "JWT"})


TOK = token()


def call(method, path, body=None):
    url = path if path.startswith("http") else BASE + path
    req = urllib.request.Request(url, data=(json.dumps(body).encode() if body else None),
                                 method=method,
                                 headers={"Authorization": f"Bearer {TOK}", "Content-Type": "application/json"})
    try:
        r = urllib.request.urlopen(req)
        b = r.read().decode()
        return r.status, (json.loads(b) if b.strip().startswith(("{", "[")) else b)
    except urllib.error.HTTPError as e:
        b = e.read().decode()
        return e.code, (json.loads(b) if b.strip().startswith(("{", "[")) else b)


# version + localization ids
s, vers = call("GET", f"/v1/apps/{AID}/appStoreVersions?limit=1")
vid = vers["data"][0]["id"]
s, vlocs = call("GET", f"/v1/appStoreVersions/{vid}/appStoreVersionLocalizations")
vlid = vlocs["data"][0]["id"]
print("version loc:", vlocs["data"][0]["attributes"]["locale"], vlid)

s, _ = call("PATCH", f"/v1/appStoreVersionLocalizations/{vlid}",
            {"data": {"type": "appStoreVersionLocalizations", "id": vlid,
                      "attributes": {"description": DESCRIPTION, "keywords": KEYWORDS,
                                     "promotionalText": PROMO}}})
print("description/keywords/promo:", s)

# subtitle on appInfo localization
s, infos = call("GET", f"/v1/apps/{AID}/appInfos")
info_id = infos["data"][0]["id"]
s, ilocs = call("GET", f"/v1/appInfos/{info_id}/appInfoLocalizations")
ilid = ilocs["data"][0]["id"]
s, _ = call("PATCH", f"/v1/appInfoLocalizations/{ilid}",
            {"data": {"type": "appInfoLocalizations", "id": ilid,
                      "attributes": {"subtitle": SUBTITLE}}})
print("subtitle:", s)

# categories on appInfo
s, _ = call("PATCH", f"/v1/appInfos/{info_id}",
            {"data": {"type": "appInfos", "id": info_id,
                      "relationships": {
                          "primaryCategory": {"data": {"type": "appCategories", "id": PRIMARY_CATEGORY}},
                          "secondaryCategory": {"data": {"type": "appCategories", "id": SECONDARY_CATEGORY}}}}})
print("categories:", s)
