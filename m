Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625386;
	b=sQskkrVZok16+wVPRfYIXMEb7y3QEooJeIwQolGGiac47sgOasLedRqv8YAsI60SAxbM
	 MnKusgvPr5h1lX9FSjE0fbf9NrSnQHxaukWlKyzeXhby4yH3GBZdQylMQ6js3ysarS4m6
	 8yY71hUmXusMHsR8eHqowWD6him1Pcnod3SSHs8xpMwZzrM4f9Rog9QFSBKbRLRKcXl8X
	 bPWQ1wvDMb0Kuj6Wu8jznzxvsna07vRWH4gDqx5sGQ9swMWGDV63mBjqjdMkPGWnYAtkE
	 43Oc/2pCXis9y78lyXU7pjSLo+u/WQe8f9sjabOSRXxRat1AqAUrxwRzm9SyTbCqhwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625386;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=fokGZhdx8odfw8VVe21KXWT9Y5fYFBtWJaDXXMuYMdY=;
	b=yXcRIabYOKCJ8KGcg1r0hd4sFnoljKuyaSsKyYtLyO4lop3OHu7VjpkVuXg2fyZdLEhN
	 +uM/P2tEWmvEAz0XFyqCmmV6a5cOyydom3YeHkEM5oCdCoi6ZjEe0BndtHlSl0/hFkMcs
	 3NRg6U7MJg/47caxAIC3aajbuGhbHrWJCng9Ph/5XhoOicNoHVvN2utP1BzK7lBfZPZa2
	 gS0J8av0RqytMTiG5v3eTQZre54kTzHe3O0Cpb+b7camIANxFaUinxd6vhA46gSkoXRrQ
	 C3fL6Rk2+911uGUpkGX5PiyxV+fg326rawsG2MI4AU0BYGcdHeHBsEhfJ0tBF5dQgRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fVYFjtjX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAFC606A31F
	for <vhost-user@lists.linux.dev>; Wed, 30 Dec 2026 10:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DAFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fVYFjtjX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798625385;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fokGZhdx8odfw8VVe21KXWT9Y5fYFBtWJaDXXMuYMdY=;
	b=fVYFjtjXQiGxIINFstWmi/aXAuFE2yWLhh5UwsKK4K2xcCiwbRqNQissHjZZlpPuBKckkn
	al3P/QkfM1WP91Go1WI1McNvPWKE0HChYLq8Qk4/a44DCVqIJUiKataIDBiNyWDuszZfGN
	X/E6iJAD4z5qlygCOBr7cEHVDX60I90=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-443-ua0arG-TORq0QTF7kRcC_g-1; Wed,
 30 Dec 2026 10:09:43 +0000
X-MC-Unique: ua0arG-TORq0QTF7kRcC_g-1
X-Mimecast-MFC-AGG-ID: ua0arG-TORq0QTF7kRcC_g_1798625381
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id BB4E31956096;
	Wed, 30 Dec 2026 10:09:41 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 88BF03001D9D;
	Wed, 30 Dec 2026 10:09:40 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 30 Dec 2026 14:08:54 +0400
Subject: [PATCH v9 11/25] docs/interop/vhost-user-gpu: fix DMABUF scanout
 description
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261230-issue-4848-v9-11-9f9056a52521@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
In-Reply-To: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 vhost-user@lists.linux.dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1416;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=h3CEs8pN/FPWW/AxYHyRzaxvU5gfUAxl1YscrEz6cwU=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrNNg7YPtwwgkRXXTGvZL6Xma6VMmZEizxWFSSs
 Chk0KkYfWSJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazTYOwAKCRDa6OEJdZac
 5RklD/0bDbKpMGIqJ2QpUIEsyas0Se1ahRbJNEeI95oOAuzKQMY+hiGXJitZE1Hqk5hrM7uUlxt
 Bri6R6gZw0pS++Z06ecgqHOSeYKC8KH8z9Pm5PtY7EDHkS5d+UjVjBdDacUAf8V6gSUYM+IYRDH
 ioQKhVGhE/uUnbly8/GJMzjxkZAUVzFMlmR7ROG2Hv848l/U3xGiWAULMJdbpk7PFPMVdrD24ku
 MSUZN+subFnokPy2+UvmrG5hh1NJEe9qEJD4wBnYAL7zcyfpACajdOlKQZ2d2/KfUDRBe0JLnNv
 at1Ew7zCDxqgDOPCeSMqH0RsSgEQsXfGF3sQKpIFehG5gs9ED1fNuWcPS5VddZTnOFN99Z6VkBB
 YJ0STkZc2bcqyssak1p+iijlrfcHO+LI82ccQQ57byZ/BZ/c3F0KQknp0+IiFkw/YpuofQuC/1E
 fXEcfVdV4rxg+gwwpa0VLX3xCNy6PTeEfYATEvAEKn9IZ2G6trfLxT99qL/UJZNpwaduunUZrIm
 j2a7mD4UB/1QwZxRqVnn7CpaX/KeKcrWbD04ACVX5fY1XJq2i0GpyLhhhsZT/oM9UIYrJbLWjCo
 XBfiveZBv2Lxu5sYfPz7qi3Oho8njcO5mIEH14XfY1gZAzPUGxyCZ+yqXkFsMu7r43G7oTJCR6e
 yWSJ2zlscloIBXw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: ro9MnHkpkhSmP-JJWXCxiz9dJhUv4r1wtkDQ78ghQew_1798625381
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Fix the fdh field name in the VhostUserGpuDMABUFScanout table. Add the
dmabuf_scanout2 member that was missing from the VhostUserGpuMsg
structure.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/interop/vhost-user-gpu.rst | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
index 3035822d05c5..6e65a1b78741 100644
--- a/docs/interop/vhost-user-gpu.rst
+++ b/docs/interop/vhost-user-gpu.rst
@@ -110,7 +110,7 @@ VhostUserGpuDMABUFScanout
 ^^^^^^^^^^^^^^^^^^^^^^^^^
 
 +------------+---+---+---+---+-----+-----+--------+-------+--------+
-| scanout-id | x | y | w | h | fdw | fwh | stride | flags | fourcc |
+| scanout-id | x | y | w | h | fdw | fdh | stride | flags | fourcc |
 +------------+---+---+---+---+-----+-----+--------+-------+--------+
 
 :scanout-id: ``u32``, the scanout configuration to set
@@ -164,6 +164,7 @@ In QEMU the vhost-user-gpu message is implemented with the following struct:
           VhostUserGpuScanout scanout;
           VhostUserGpuUpdate update;
           VhostUserGpuDMABUFScanout dmabuf_scanout;
+          VhostUserGpuDMABUFScanout2 dmabuf_scanout2;
           VhostUserGpuEdidRequest edid_req;
           struct virtio_gpu_resp_edid resp_edid;
           struct virtio_gpu_resp_display_info display_info;

-- 
2.56.1.663.g77904e546de3

