Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796517318;
	b=OF/htqKevXY7XTOe5ZGbNDCNy6WFZwK7QDS8ZyBDtV1iz6ejcVSxj0L5j/mS0Nkj1Ksk
	 jBOy4btPZlgt0IWjDEi5VRmogDn2qU6OR63q4qApE1C3++yQ+aRJS4+V/MFlfCCoucosl
	 jEsTVd9jdwy9rClMFzlm8WypUOUl1bMxH/ROtPEY4Ox1WTdhpctF2sgIQy28u4dEyLnNE
	 0U+8x5l6YnH7jjAlZx1luMGT2bQ9pspvrPFoJupYXUBtU+a5WyK1j9K6lop7xqe2UbJ3i
	 vaJUuKn4R7zYdTaCSEUXh8pa8jQrcXq59sdmHkxfd/xK7JtP2hS3CSTPsIjf0XMqnKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517318;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DRZG3kvJOTKINwLg5Mc76XkGhWMZf4PWPp919Bx7Buc=;
	b=D3UHrXptVK1Xix4lOHXUf5+vaMSKlrq25BZBIgjJ1F9sHOtdUlFGepbI7riPpgeMwKef
	 x/guKZl1xVzHiSNc23bd0KWhxdLB/+ZNxQcJxSyNXKInwTWWvpGqwdpy8Un7KGSbkIxNw
	 A5sM69NKyu3B2Kf2v/CGdTX+dJBXBElw/SiBv6lS7IERNyiAwE9YbJmEUfMYA+plAB0R9
	 75Z0LKoswtT20afU9X997sey2SKCufGnRlqZrJLfa0OK3jnnwvNPvdMJ7tQaSTkAD2wBt
	 WsRUKwF6v+DH4X6rZvcCpXR9LSwH/KqPNCJ95vA5Ia2rru6TWA9aZW8ZIGU0vhyQnSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mebeqddf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA9B606A31F
	for <vhost-user@lists.linux.dev>; Sun,  6 Dec 2026 00:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mebeqddf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796517317;
	b=XyS/4s3N50FL94VSLPvF/01oxyUrqN6R/9OV+WroqPZk+IoyG9Ru8K6LHEAqtqMsSveS
	 1+EOD0+lzmyWchcapTco078PbwbKjUqg4hcI+1/6F5Dwh7FwjS4e9hh/+pKqlDApfmYOu
	 pPFnaPYtyqY7DE5t4YYNnugasKgPgwgf50ZZSOmf97Jq2F/VFu6IkWJaXwQd0p/wZavBL
	 k89cgggtWRhW0PJ7JLa5+myHmP+hCYrembIK+Y8fMEexGSBYC0ObeH9vCj3zpAWaksWOA
	 m5pEAp0lLISSL1ZAlwii0ZvOzxJ9Eq7UJMoM3NdawevXyQg1SGle/i06bj3w5YJyZWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796517317;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DRZG3kvJOTKINwLg5Mc76XkGhWMZf4PWPp919Bx7Buc=;
	b=NkmpmY7vcu7YwmY3+NcZqpw6jkDtP2yR7D1dz0lJi68PUOr06t3i4+WovhkKiHS67X/Y
	 AY7daFnI859Og57A8nJXPOYCnCmPIIFJHv9Ehjwn4eNeDX9ZCyA7JTaPjaNn/25yxqUjG
	 2wt1MAE26sqRZV8ng1kAGJKjYMfd277/aY2VhJ+CMn4C6Oz97t7YPdSAAQoZx8Hq/Mg/8
	 vldPh7MRbQKh55Vfuox5R9eP0u+XEC1UCsXImZbEdgVyjDti4ApPYtrkWqp3GrR01ckx/
	 wSCVzhYRrDWgNAz9rFc9Tgbh605cK7PFgQjWyfbDoYD8dmLac1ml+e/b1KUF5Q3CTdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 49D561F0093B;
	Sun,  6 Dec 2026 00:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796517317;
	bh=DRZG3kvJOTKINwLg5Mc76XkGhWMZf4PWPp919Bx7Buc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mebeqddfcjdFk+Hq+jVJuk5m8QEgkZTH35XGBIL/wd3cJ+CBxi95UpkqOhv6il3ag
	 xG9R5L0keolBhTHemweOr4HMktPZLoG5sZgopc2ZjrjXEUDtGHQv1XIQ8l2R/2a70H
	 hzpRs1fce1CBUk6nKihsBlW5JWqafuLV+WTq3dDuySY8hLnzXBsPnsCp2PHxzt9UZe
	 0km9TpMXVwDTljOGDyDDDKIlRq/EdptkRLp92pKsPxFeZ8u+5HGpyByrJcjcnlbw0D
	 5UflRMqTu0uPoHU+L2xFDbrIhaqS9jhUJOh3LwmDAvBzRPiaM9j4i3OaIiWzFCnDlw
	 Bbve8+ptk+AhQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A054050522;
	Sun,  6 Dec 2026 00:35:16 +0000 (UTC)
From: Kevin Nguyen via B4 Relay <devnull+kevinnguyen4221.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 18:35:10 -0600
Subject: [PATCH v2] libvhost-user: fail SET_LOG_BASE if mmap() of the log
 fails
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
Message-Id: <20261205-libvhost-user-log-mmap-v2-1-fbac761bf1f4@gmail.com>
X-B4-Tracking: v=1; b=H4sIAL2tFGsC/3WNQQ6CMBBFr0K6dgwzIiSuvIdhUUoLYyglLTQaw
 t0tGJcuX/L/e6sI2rMO4patwuvIgd2YgE6ZUL0cOw3cJhaUU4lICAM3sXdhhiU9YXAdWCsnKA0
 V5moUStmIdJ68Nvw6xI/6y2FpnlrNu21f9Bxm599HOeK++0XoXyQiIBRKmbyqLgWV7b2zkoezc
 lbU27Z9AIXlVezOAAAA
X-Change-ID: 20261121-libvhost-user-log-mmap-6f24f5fc1aab
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, vhost-user@lists.linux.dev, 
 qemu-stable@nongnu.org, Kevin Nguyen <kevinnguyen4221@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796517316; l=2235;
 i=kevinnguyen4221@gmail.com; s=20261122; h=from:subject:message-id;
 bh=zJMwjsVXwsptav4RlLlKIZnMW66oGWYu5L+hREpchmM=;
 b=r2GaxXoKRUHVfee5fNqr2cxwnvD4sr3yEKZe/0aqnBW0oO2X2AjhP7r7J8KNJ7yQBbWtT0Ew+
 lawi1vPlV29DPGOGI0tpd3jSIKFYvSWdqkv56O1CWGrNlPRbiIK3Mb1
X-Developer-Key: i=kevinnguyen4221@gmail.com; a=ed25519;
 pk=cBY2wqCM3aigaylJj7NwKyb/YiW+LT6+Ane7Mxc7p0s=
X-Endpoint-Received: by B4 Relay for kevinnguyen4221@gmail.com/20261122
 with auth_id=1599
X-Original-From: Kevin Nguyen <kevinnguyen4221@gmail.com>
Reply-To: kevinnguyen4221@gmail.com
Content-Transfer-Encoding: 7bit

From: Kevin Nguyen <kevinnguyen4221@gmail.com>

If mmap() of the dirty log fd fails, vu_set_log_base_exec() only
prints an error, then unmaps the previous log, stores MAP_FAILED in
dev->log_table and replies as if the request succeeded. The next
request completed with VHOST_F_LOG_ALL set writes through
(uint8_t *)-1 and the backend crashes with SIGSEGV.

Leave the existing log untouched and call vu_panic() instead, without
sending a reply. Setting log_table to NULL would avoid the crash but
silently stop dirty logging, so a migration could complete with
missing pages. The SET_LOG_BASE reply has no status field, so dropping
the connection is the only way to tell the frontend that logging
failed.

Fixes: 7b2e5c65f42f ("contrib: add libvhost-user")
Reported-by: Yuho Choi <oss.patchbox@gmail.com>A
Cc: qemu-stable@nongnu.org
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4793
Signed-off-by: Kevin Nguyen <kevinnguyen4221@gmail.com>
---
Changes in v2:
- Add Fixes to tag and Cc qemu-stable (Stefano)
- Drop err variable, close fd after the MAP_FAILED check instead
  (Stefano)

To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>
Cc: vhost-user@lists.linux.dev
---
 subprojects/libvhost-user/libvhost-user.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/subprojects/libvhost-user/libvhost-user.c b/subprojects/libvhost-user/libvhost-user.c
index df21581033..8a5ac2ff44 100644
--- a/subprojects/libvhost-user/libvhost-user.c
+++ b/subprojects/libvhost-user/libvhost-user.c
@@ -1174,10 +1174,12 @@ vu_set_log_base_exec(VuDev *dev, VhostUserMsg *vmsg)
 
     rc = mmap(0, log_mmap_size, PROT_READ | PROT_WRITE, MAP_SHARED, fd,
               log_mmap_offset);
-    close(fd);
     if (rc == MAP_FAILED) {
-        perror("log mmap error");
+        vu_panic(dev, "log mmap error: %s", strerror(errno));
+        close(fd);
+        return false;
     }
+    close(fd);
 
     if (dev->log_table) {
         munmap(dev->log_table, dev->log_size);

---
base-commit: 8f66cb79044c370e3813c56ceb7a75a5ca2d0a0e
change-id: 20261121-libvhost-user-log-mmap-6f24f5fc1aab

Best regards,
--  
Kevin Nguyen <kevinnguyen4221@gmail.com>


