Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137852;
	b=zFA0xnlffWP8INwXNMtsJeGQJyGrIF+dk/slyoWCPzdsqsTSP/TG6gm6dqTF0RpYGG+C
	 Jv7CEMhwgRaIlXt27rBouSfj/3EKAG/WS4+s5lnLUZxF7Yu4Bx3RByksEJQhUxUeoM0gU
	 Ifz6rOGhYbiSfty+tS7nOLuOTqi1FXnAdvJ9Z+F6BWl16PFR09O2IGgrJQKnkkNvg+75g
	 jWZpC1b3KAPcZzIXVe1IN4cE6/mI+wGTMnG2vGpELibxAFNp3ywbY7UPVCK31Stt2Y2TP
	 l64eX8aGcAH5UfbvtzaprfvVQ4P4X/OQdCiUcXFb+omlrNxJoorCYuibNXDdM7AI9MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=a28Z/lvXYUKWgM63u+5T1CrWj4iotzdAGJkGOYXlGWA=;
	b=f7DsnrVVSOmdLANem3F/RY6gxy0b0aNG5MMS4gJOK9I4t3bKs22Y2zFxbcXf4P26bXjb
	 242EYT6hu0Gvuxm9vqmg8cVoljsl5pIHZB6+ljJGzWe7vzZHe+I3p7ke2FcrJ8r42vHP6
	 gHvw5R3fgnwk31kN5BMQ5d7jq82Dn726m6B+DoCMAKpqPPCWGZjGNfIWyqlLJUSC1e8Kq
	 WladylekmCo2h+q27wNyzOiOUcyrkMT7lzOqdxGDKP7WIJRUFPztIx0VTYkzJoeepPRK+
	 xDF4PM1PbJykHESZftcGNXdwDaxY0OIkHHr/JIJ3b5vKf3XXYJO6rO12lom5eSO+3ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--changyuanl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HcddOlQT;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B06E606A31A
	for <vhost-user@lists.linux.dev>; Tue,  1 Dec 2026 15:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B06E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--changyuanl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HcddOlQT
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b587ffea77so3471958c88.1
        for <vhost-user@lists.linux.dev>; Tue, 01 Dec 2026 07:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137851; x=1796742651; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a28Z/lvXYUKWgM63u+5T1CrWj4iotzdAGJkGOYXlGWA=;
        b=HcddOlQT395/h7wV6Yi+oRrlflZBxQvoO1aOIK3kBMvS33SKgk/41cFWGGH6HlTBqm
         goaEMfNCffNhjjSQbKqR6mQF/0pxtdWqVNXDnkM9k7vEp9phKGj3BY38rnWfsJIgDOgM
         lyWo+KamuqixNio6M+tE2z5slIYl3hBEDMzREDmw0F6ItpBLwXRWDQoP93XTUMgQEZRv
         Z2fi4qr7BDTUW26tyobtxhBqcgIBx3XPQwaiGYRJhxV8cC+I0M3dnGR/g18rA9peERdK
         sD47Uf6vCBMPwH+YqrPc7ElwmelYYz3YrRXxVvn3ehZ76HjsP/KgU8f4t8vS2kPduw0m
         L9bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137851; x=1796742651;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a28Z/lvXYUKWgM63u+5T1CrWj4iotzdAGJkGOYXlGWA=;
        b=YE/bNF1x3g5J0hCHj270iy78ULW0G4lm27q5CsLIRFIU9/3+IVsdptZQ5FC29ReSQa
         RCp8erdYMMXK3g0bZDLsVthZ/AqV6hovpUXXF8DzCs7ogDuANDitRA+AYCGQS19tRU5p
         WelJrpvOB3DJm9keG6izF/J66Q1ptybv5qGXXAriNYgTM5VYnpYHwY8x1/EkprjH5GuQ
         z2X/a0CNLlCCeYnDNZR7lZ6imoiXBmTFTAbT3oY9eztK7pewFe7P5k1p7fWzdFnCyspa
         bOFHGRjchrm1AjYRGkg/Ann4UAih9vsSL68yjeUnI84k/gA3hQqxtC9ic8YpadXLG7B/
         K+Dw==
X-Forwarded-Encrypted: i=1; AL+hErHIr6R/xSW1RMsKcIEMhjud4AjfGmCsiZ6mRDsVKXHy4ftuUwlDrddjSCj/IptW9qfe35uORyC1ii4e@lists.linux.dev
X-Gm-Message-State: APuU4Z+IBiG6YDXcwjRXvQ8KWbievWORf6cCJJ5MkvI1LVaabqX9TX5V
	CwotRNzMTq7RxK3scChe5uvg3uR0L1yIiZvSy30px5XTQmDD53Y0OQV5JqYrGiie8M1KWR7geXw
	gVv3H8snls+P3qZ/utHqQcg==
X-Received: from dlgx13-n2.prod.google.com ([2002:a05:701a:cccd:20b0:1b5:26be:e863])
 (user=changyuanl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:1585:b0:147:8a40:cdf3 with SMTP id a92af1059eb24-1b5568f00a6mr34649433c88.24.1796137850616;
 Tue, 01 Dec 2026 07:10:50 -0800 (PST)
Date: Tue,  1 Dec 2026 07:10:24 -0800
In-Reply-To: <aw6rCnYaXneeFjaX@sgarzare-redhat>
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <aw6rCnYaXneeFjaX@sgarzare-redhat>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261201151024.544854-1-changyuanl@google.com>
Subject: [PATCH v2] libvhost-user: honor the offset of VHOST_USER_GET_CONFIG
From: Changyuan Lyu <changyuanl@google.com>
To: sgarzare@redhat.com
Cc: changyuanl@google.com, mst@redhat.com, qemu-devel@nongnu.org, 
	vhost-user@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

In the vhost-user specification, the payload of VHOST_USER_GET_CONFIG
carries an offset into the config space of the virtio device, an access
size in bytes, and a byte array of that size with the contents of the
config space (see "Virtio device config space" in
docs/interop/vhost-user.rst). So a front-end may read any part of the
config space.

vu_get_config() hands the payload buffer and the size of the request to
the get_config() callback of the device, and ignores the offset. The
callback takes no offset and fills in the config space from its start,
so the reply always carries the first bytes of the config space,
whatever offset the front-end asked for.

QEMU does not notice, because it always reads the whole config space
from offset 0. A front-end that forwards each config space access of
the guest driver gets wrong data for every access at a non-zero offset.
For example, with a vhost-user-blk export of qemu-storage-daemon, a
Linux guest gets the low bytes of the capacity in place of num_queues
and fails to probe the device:

  virtio_blk virtio0: MQ advertised but zero queues reported
  virtio_blk virtio0: probe with driver virtio_blk failed with error -22

Ask the callback for the config space up to the end of the requested
range, and move the range to the start of the reply. This keeps the
callback as it is, so no device has to change. Reply with an error, a
zero-length payload as the specification says, if the range does not
fit in VHOST_USER_MAX_CONFIG_SIZE. The callbacks already reject a
length beyond the end of their config space.

Fixes: 0bc24d831e49 ("contrib/libvhost-user: enable virtio config space messages")
Signed-off-by: Changyuan Lyu <changyuanl@google.com>
---
Changes in v2:
- Separate the get_config callback check from the offset/size bounds check
  and unify the error path with goto err (Stefano).
---
 subprojects/libvhost-user/libvhost-user.c | 33 ++++++++++++++++++-----
 subprojects/libvhost-user/libvhost-user.h |  2 +-
 2 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/subprojects/libvhost-user/libvhost-user.c b/subprojects/libvhost-user/libvhost-user.c
index 52817cc733..e42bfa6c2d 100644
--- a/subprojects/libvhost-user/libvhost-user.c
+++ b/subprojects/libvhost-user/libvhost-user.c
@@ -1902,19 +1902,40 @@ vu_set_backend_req_fd(VuDev *dev, VhostUserMsg *vmsg)
 static bool
 vu_get_config(VuDev *dev, VhostUserMsg *vmsg)
 {
-    int ret = -1;
+    uint32_t offset = vmsg->payload.config.offset;
+    uint32_t size = vmsg->payload.config.size;
+    uint8_t *region = vmsg->payload.config.region;
+    int ret;
+
+    if (!dev->iface->get_config) {
+        goto err;
+    }
 
-    if (dev->iface->get_config) {
-        ret = dev->iface->get_config(dev, vmsg->payload.config.region,
-                                     vmsg->payload.config.size);
+    if (offset > VHOST_USER_MAX_CONFIG_SIZE ||
+        size > VHOST_USER_MAX_CONFIG_SIZE - offset) {
+        goto err;
     }
 
+    /*
+     * The get_config() callback takes no offset and fills in the config
+     * space from its start. So get everything up to the end of the
+     * requested range, and move the range to the start of the reply.
+     */
+    ret = dev->iface->get_config(dev, region, offset + size);
     if (ret) {
-        /* resize to zero to indicate an error to frontend */
-        vmsg->size = 0;
+        goto err;
+    }
+
+    if (offset > 0) {
+        memmove(region, region + offset, size);
     }
 
     return true;
+
+err:
+    /* resize to zero to indicate an error to frontend */
+    vmsg->size = 0;
+    return true;
 }
 
 static bool
diff --git a/subprojects/libvhost-user/libvhost-user.h b/subprojects/libvhost-user/libvhost-user.h
index a534d70771..163adad719 100644
--- a/subprojects/libvhost-user/libvhost-user.h
+++ b/subprojects/libvhost-user/libvhost-user.h
@@ -290,7 +290,7 @@ typedef struct VuDevIface {
      * on unmanaged exit/crash.
      */
     vu_queue_is_processed_in_order_cb queue_is_processed_in_order;
-    /* get the config space of the device */
+    /* get the first len bytes of the config space of the device */
     vu_get_config_cb get_config;
     /* set the config space of the device */
     vu_set_config_cb set_config;
-- 
2.56.1.911.g883d8bcb20-goog

