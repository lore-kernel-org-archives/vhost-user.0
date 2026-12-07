Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666990;
	b=egSUfmrNhMTaFvotOVoyf+27fmkDg57Ndsid6BLhqufGdWhkpSojcAKRRNLYlmDT4A73
	 L0R5hJcCoUGW233+N/d5d/2E4DLA7Lws8TAjdhAU0SorY3kpOyRwvgoo/FFJjVmGfKHWA
	 n7sdG9rNzBmLAO0ZKS9Msm/bRczakkJbA+2oUgvhoiLEzR8Sut1r2/GyVMWlkrOhcbmMF
	 uyiSaznXe6FZzyHy22+oIb+psNDL6IrOcc2xCaFOvwNuCntXFR0NCHluD3e8hVjIL0e8d
	 m5QSmpiw3413yUVpqHLNqVu8s7iV/OHhAoRC0kzY1Y5yS3I3q9t4IU4crm+gvhlbXWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=r89MfV1qp3lfQPG/1COL/O/zM472QOhYAIMgk4ghEAo=;
	b=Vze51I/f8teaNVorZFN8n4qd4fbrzXoR3Se/NQtXLOWBJ0VF8A4ASGHk00lxiAoHDyUw
	 kqFkLrg6yCDYzX5k38WlKDLTf7Htq6GXcgMuE1h2PEnXa9b27UpKUvwb7t3xtKHpZ3kQQ
	 9z/Szi28R2/myNX6N+IQavroFGqIWTHt9GyNuncAcvAeBh5zTCXhhqqbW3FSNsH/ul9d1
	 c2A+Ycez2heuav7broODkSignHWCpQ8YVjIhBA0wxwR8/VCcqQXI0VcLZwl+jioGDouMw
	 NLqFSsYjuHWfulo+mZshRBu59yz9KwBZzwDFcYQvAsZyvzYoEJqXCPaEJF/vO0a4tuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qu+7d3CI;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F36606A333
	for <vhost-user@lists.linux.dev>; Mon,  7 Dec 2026 18:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F36606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qu+7d3CI
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-4af81963f35so2412648b6e.0
        for <vhost-user@lists.linux.dev>; Mon, 07 Dec 2026 10:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666989; x=1797271789; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r89MfV1qp3lfQPG/1COL/O/zM472QOhYAIMgk4ghEAo=;
        b=qu+7d3CI+KaonczXwRyiDFCe6WaDKM4zU43Op6AeSEen6xNc1E/eSKHoXFjZydTBLh
         d8Wl8NPBmB2Q0I1+wAccXCyPZIMCd9ZyHgjnC3qXR7GT3Ncg5yIM6T5Jlo6pfn015dXl
         eg213uQp+YCufNzLPfBryKi5ROJqQ3fm+5nX9ZFW9HGcSGWAwRVgJVigA9qjhcQd2hm6
         Fvc8/nZ81lFaf5iyvt6hqumzW8L0cyc7MlRRuGSGtB+aYYxcdfXOkPEqnI0MFg2Ql2eL
         4kn1La6/Gr8F315f+7IA/KJbd5RhYc6Ie6gsDeCUpywrv911Zb2SWC10+e3/4vMAKpIu
         ADlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666989; x=1797271789;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r89MfV1qp3lfQPG/1COL/O/zM472QOhYAIMgk4ghEAo=;
        b=0MpyD0U7wrxAf39ueqV9BfQtJ2g/QK9JQruZpyQequ1nsf+CtBZgY8uffLXH0uCUX8
         dhvGTEPwUIVZc7A/p7fNsCpTQG0VPdiUqW2CfBDEiWBAVJQD0SimKvX9BlEBN/QaBCkc
         uWai8KJFSwATuZeV6jvOKsTQ8yGelwO2CDQT/gh/quCpRd7artNrXTiFAFb0kWh4l4x4
         Iu7eBlVA6AfDg8/QoEvpSbJcC+b0qoUhC+Y8w3dWqi5WdYRzmpZzN11LnY2LzF+X949N
         crNnsfKmkhj1Nz1jOVmkTLqpOJcsIHDzhdg0TWkWErUpJE/j+PTVM9ZkMj9Zd2g4vc7h
         M8og==
X-Forwarded-Encrypted: i=1; AL+hErFnuq6btWrZKQWxsZw56hlZzNSdsgwvfzcj20mMdKNX4Ce7bsiIrbhZOZft13rxXqz40Qp6OXg9gb7J@lists.linux.dev
X-Gm-Message-State: APuU4Z9u5+colMGvC4ZkAiOFj3NDYKsdbETQgPcnBDoWeeDFfu0QdUq9
	QwT4RiRmrS3hdX9fz/HcS69QWy2SsGpxvtcAvFG8XRa9yZRtuLCGXwPu
X-Gm-Gg: AZFdTZdDcZiRGF3DKL9rwogHc1E6fffaGn7cCk5cvPUxTMzLSTr02FvBgitfY/d20jh
	a4Wcy9hLabH+hQoHxq6ZsZOqE48f/ocLVUr1N/539LVDCb1DBx2Fnr9mu/eVkUq/odck1TBmj3c
	paJo5Cnz2shDGTBtVZNqgd5tgQiW25SOglMcItBerf6ct3TCURKDyaoOizZXLJno+qZRXWB/nBo
	c65xrS2VFrSQuo08y5peNsg4CYUR3xQKbstgvhCmKLzwAjxBDf04ZP8ILPA0Gxey8Gu5PonnFY1
	lHJaQmtiFrZUeLJ//ey3kDKEL1hwOBwDk7uU6oqKvdfo5DykxiCfCPaLVyQnADfSt7TRBFSDpov
	sJh5WWqZ6YY5asPwWx5ihFFIjXLjoXz66Py/JZNlJVt5n6E1uX/pyalUnmV8pUeVaR8pyfyETlz
	WKYzClSCeQn0XUbpcE4XMPBTVORCAzEMUW8AH7i+RSgaeJ8Z3x29DJ6xjGHwx7B/x0OT6ZbfcEh
	9VSF1bw1EvJMRaicvI+Hf6L/BLbJt5BVW9k/k4rYqsx1hXvKyLYPzi/BoRuY9xBpCeZplPHNwrI
	qJvKOIlOcRWBr8eh19XOZHIkCgiTqvDj8Jb7TwUBqKeE5XLUJ3WKAe6Z2PISFu8/xg==
X-Received: by 2002:a05:6808:6710:b0:572:75e6:1cf3 with SMTP id 5614622812f47-57f2071c154mr10088635b6e.35.1796666989238;
        Mon, 07 Dec 2026 10:09:49 -0800 (PST)
Received: from [127.0.1.1] (ip-198-214-81-55.utguest.org. [198.214.81.55])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm7624219b6e.14.2026.12.07.10.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:09:48 -0800 (PST)
From: Kevin Seminario <seminariokevin4@gmail.com>
Date: Mon, 07 Dec 2026 12:09:40 -0600
Subject: [PATCH] hw/virtio/vhost-user: fix notifier remapping before RCU
 unmaps address
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-vhost-user-notifier-fix-v1-1-5c9eaa7c7076@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAMAwEv1JyNqCtCPoV8aA11VxaaaoI4t8N3
 nYWZh4QykwCg3kg08XCKSo0lQG/z3Ej5FUZbG27xtYdXnuSgqdqGFPhwDoC3+hp6Z2n2bk2gNp
 HJr3/8ji97we+J0rHaQAAAA==
X-Change-ID: 20261206-vhost-user-notifier-fix-ceb93cea334f
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, vhost-user@lists.linux.dev, 
 Xueming Li <xuemingl@nvidia.com>, 
 Kevin Seminario <seminariokevin4@gmail.com>
X-Mailer: b4 0.14.3

Replacing a notifier before the RCU callback unmaps the previous
address causes QEMU to abort upon hitting assert(!n->unmap_addr) in
vhost_user_host_notifier_remove(). This is due to a notifier having
one rcu_head for unmapping its address using the RCU callback. The
callback is then run after a grace period. In replacing the notifier
during this period, the rcu_head is already queued to unmap the
pending address in unmap_addr. The code then hits the assertion since
the address in unmap_addr is still pending.

vhost_user_host_notifier_remove() allocates a VhostUserRemoveAddr
record and appends the record's RCU head to the RCU queue so that the
RCU callback unmaps the record's address and frees the record. The
RCU head of the notifier is enqueued only when the destroy parameter
is true in vhost_user_host_notifier_remove(). unmap_addr and destroy
in VhostUserHostNotifier are removed.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4858
Fixes: 0b0af4d62f70 ("vhost-user: fix VirtQ notifier cleanup")
Signed-off-by: Kevin Seminario <seminariokevin4@gmail.com>
---
Testing:
- Before the fix, the baseline had an assertion hit in 3 of 3 runs.
- The patch passed back-to-back runs, and with a 500 ms delay
between the messages the backend sent. Both tests had four success
replies (three mappings, one removal) followed by "ok 1".
- LeakSanitizer reported no leaks.
- The vhost-user-blk qtests (both basic and indirect) pass.
- Passed a stress test with 45 runs and a varying number of
notifier messages sent by the backend (3, 10, and 50) and delay
between them (0, 1, 5, 20, and 100 ms). Every run passed,
acknowledged all messages and the removal, and no assertion/abort
appeared.
- checkpatch --strict on patch reported no style issues.

Reviewed by reading:
Each object is freed once and each mapping is unmapped once. Since
ram-device regions are RAM_PREALLOC, QEMU's own teardown never
unmaps the page, so the record callback is the only unmapper.
Neither callback touches the other's object, and n->rcu is queued
only once.

Not covered:
- Only vhost-user-blk, under an ASan build, was tested.
- Destroying with a live mapping wasn't tested as the qtest ends
by killing QEMU, so vhost_user_cleanup() doesn't run for the
real notifier.

The notifier keeps no additional pending unmap-state, and a record
tracks the address that will be unmapped after the RCU grace
period. Changes are restricted to two files. I'd be happy to
adjust this design or implement a different approach given your
feedback.
---
 hw/virtio/vhost-user.c         | 45 ++++++++++++++++++++++++++----------------
 include/hw/virtio/vhost-user.h | 15 ++++++--------
 2 files changed, 34 insertions(+), 26 deletions(-)

diff --git a/hw/virtio/vhost-user.c b/hw/virtio/vhost-user.c
index 402d9603c0..aa9f59c77d 100644
--- a/hw/virtio/vhost-user.c
+++ b/hw/virtio/vhost-user.c
@@ -314,6 +314,11 @@ typedef struct VhostUserMsg {
     VhostUserPayload payload;
 } QEMU_PACKED VhostUserMsg;
 
+typedef struct VhostUserRemoveAddr {
+    struct rcu_head rcu;
+    void *addr;
+} VhostUserRemoveAddr;
+
 static VhostUserMsg m __attribute__ ((unused));
 #define VHOST_USER_HDR_SIZE (sizeof(VhostUserHeader))
 
@@ -1298,23 +1303,26 @@ static int vhost_user_set_vring_num(struct vhost_dev *dev,
     return vhost_set_vring(dev, VHOST_USER_SET_VRING_NUM, ring, false);
 }
 
-static void vhost_user_host_notifier_free(VhostUserHostNotifier *n)
+static void vhost_user_remove_addr_free(VhostUserRemoveAddr *nra)
 {
-    if (n->unmap_addr) {
-        munmap(n->unmap_addr, qemu_real_host_page_size());
-        n->unmap_addr = NULL;
-    }
-    if (n->destroy) {
-        memory_region_transaction_begin();
-        object_unparent(OBJECT(&n->mr));
-        memory_region_transaction_commit();
-        g_free(n);
-    }
+    munmap(nra->addr, qemu_real_host_page_size());
+    g_free(nra);
+}
+
+static void vhost_user_host_notifier_destroy(VhostUserHostNotifier *n)
+{
+    memory_region_transaction_begin();
+    object_unparent(OBJECT(&n->mr));
+    memory_region_transaction_commit();
+    g_free(n);
 }
 
 /*
- * clean-up function for notifier, will finally free the structure
- * under rcu.
+ * Clean-up function for a notifier. A live mapping is removed and
+ * the address is stored in a record to be unmapped by RCU. An RCU
+ * callback destroys and frees the notifier struct and its memory
+ * region after the RCU grace period and when the destroy parameter
+ * is true.
  */
 static void vhost_user_host_notifier_remove(VhostUserHostNotifier *n,
                                             VirtIODevice *vdev, bool destroy)
@@ -1328,17 +1336,20 @@ static void vhost_user_host_notifier_remove(VhostUserHostNotifier *n,
     }
 
     if (n->addr) {
+        VhostUserRemoveAddr *n_rem_addr = g_new0(VhostUserRemoveAddr, 1);
         if (vdev) {
             memory_region_transaction_begin();
             virtio_queue_set_host_notifier_mr(vdev, n->idx, &n->mr, false);
             memory_region_transaction_commit();
         }
-        assert(!n->unmap_addr);
-        n->unmap_addr = n->addr;
+        n_rem_addr->addr = n->addr;
         n->addr = NULL;
+        call_rcu(n_rem_addr, vhost_user_remove_addr_free, rcu);
+    }
+
+    if (destroy) {
+        call_rcu(n, vhost_user_host_notifier_destroy, rcu);
     }
-    n->destroy = destroy;
-    call_rcu(n, vhost_user_host_notifier_free, rcu);
 }
 
 static int vhost_user_set_vring_base(struct vhost_dev *dev,
diff --git a/include/hw/virtio/vhost-user.h b/include/hw/virtio/vhost-user.h
index 78b4fba27f..b202e60544 100644
--- a/include/hw/virtio/vhost-user.h
+++ b/include/hw/virtio/vhost-user.h
@@ -42,24 +42,21 @@ enum VhostUserProtocolFeature {
 
 /**
  * VhostUserHostNotifier - notifier information for one queue
- * @rcu: rcu_head for cleanup
+ * @rcu: rcu_head for freeing the notifier only on destroy
  * @mr: memory region of notifier
  * @addr: current mapped address
- * @unmap_addr: address to be un-mapped
- * @idx: virtioqueue index
+ * @idx: virtqueue index
  *
- * The VhostUserHostNotifier entries are re-used. When an old mapping
- * is to be released it is moved to @unmap_addr and @addr is replaced.
- * Once the RCU process has completed the unmap @unmap_addr is
- * cleared.
+ * VhostUserHostNotifier entries are reused when a notifier's
+ * mapping is retired without waiting for the RCU grace period.
+ * A record is created to store the old address that is waiting
+ * for the RCU callback to run after the RCU grace period.
  */
 typedef struct VhostUserHostNotifier {
     struct rcu_head rcu;
     MemoryRegion mr;
     void *addr;
-    void *unmap_addr;
     int idx;
-    bool destroy;
 } VhostUserHostNotifier;
 
 /**

---
base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
change-id: 20261206-vhost-user-notifier-fix-ceb93cea334f

Best regards,
-- 
Kevin Seminario <seminariokevin4@gmail.com>

